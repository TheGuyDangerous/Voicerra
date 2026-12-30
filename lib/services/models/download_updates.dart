import 'dart:math';

import 'package:background_downloader/background_downloader.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_error.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';

extension DownloadUpdates on ModelDownloads {
  Future<void> restore() async {
    await downloader.start(onStatus: onStatus, onProgress: onProgress);
    final isLost = await storage.hasLostDownloads();
    for (final model in models) {
      await _restoreModel(model, isLost: isLost);
    }
  }

  void onProgress(TaskProgressUpdate update) {
    final model = _modelOf(update.task);
    final state = model == null ? null : stateOf(model);
    if (model == null || state == null || state.isChecking) return;
    if (update.progress < 0 || update.progress >= 1) return;
    final received = (update.progress * model.bytes).round();
    show(model, state.copyWith(receivedBytes: received));
  }

  Future<void> onStatus(TaskStatusUpdate update) async {
    final model = _modelOf(update.task);
    if (model == null) return;
    final state =
        stateOf(model) ?? DownloadState(requiresWifi: update.task.requiresWiFi);
    switch (update.status) {
      case TaskStatus.enqueued || TaskStatus.running:
        show(model, state.copyWith(step: DownloadStep.running));
      case TaskStatus.paused:
        show(model, state.copyWith(step: DownloadStep.paused));
      case TaskStatus.complete:
        await finish(model);
      case TaskStatus.canceled:
        final stopped = stopping[model.id];
        if (stopped == null) return end(model);
        if (!stopped.isCompleted) stopped.complete();
      case TaskStatus.failed || TaskStatus.notFound:
        end(model, error: downloadError(update.exception));
      case TaskStatus.waitingToRetry:
        break;
    }
  }

  Future<void> finish(PhoneModel model) async {
    if (stateOf(model)?.isChecking ?? false) return;
    show(
      model,
      DownloadState(receivedBytes: model.bytes, step: DownloadStep.checking),
    );
    try {
      await store.install(model);
      end(model);
    } catch (error) {
      end(model, error: downloadError(error));
    }
  }

  Future<void> _restoreModel(PhoneModel model, {required bool isLost}) async {
    if (await store.isInstalled(model)) return;
    final record = await downloader.activeRecord(model);
    if (record == null && !await store.hasFolder(model)) return;
    final parts = await store.partsOf(model);
    final isComplete = parts.every((file) => file.isComplete);
    if (record == null) return isComplete ? finish(model) : null;
    if (stateOf(model) != null) return;
    final received = parts.fold(0, (sum, file) => sum + file.receivedBytes);
    final lastSeen = (record.progress * model.bytes).round();
    final isPaused = record.status == TaskStatus.paused;
    final requiresWifi = record.task.requiresWiFi;
    show(
      model,
      DownloadState(
        receivedBytes: max(received, lastSeen),
        step: isPaused ? DownloadStep.paused : DownloadStep.running,
        requiresWifi: requiresWifi,
      ),
    );
    if (isPaused || !(isComplete || isLost)) return;
    await downloader.enqueue(model, requiresWifi: requiresWifi);
  }

  PhoneModel? _modelOf(Task task) =>
      models.where((model) => model.id == task.taskId).firstOrNull;
}
