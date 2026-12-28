import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_handler.dart';
import 'package:voicerra/services/models/download_task.dart';

class ModelDownloader {
  late final FileDownloader _files = FileDownloader();

  Future<void> start({
    required TaskStatusCallback onStatus,
    required TaskProgressCallback onProgress,
  }) async {
    await _files.configure(
      androidConfig: (Config.runInForeground, Config.always),
      iOSConfig: (Config.resourceTimeout, const Duration(days: 7)),
    );
    await _files.registerLogicalTaskHandler(
      protocol: modelGroup,
      factory: downloadHandler,
    );
    _files.registerCallbacks(
      group: modelGroup,
      taskStatusCallback: onStatus,
      taskProgressCallback: onProgress,
    );
    _showNotifications();
    await _files.trackTasksInGroup(modelGroup, markDownloadedComplete: false);
    await _files.start(doTrackTasks: false, doRescheduleKilledTasks: false);
  }

  Future<TaskRecord?> activeRecord(PhoneModel model) async {
    if (await _files.taskForId(model.id) == null) return null;
    return _files.database.recordForId(model.id);
  }

  Future<bool> enqueue(PhoneModel model, {required bool requiresWifi}) =>
      _files.enqueue(modelTask(model, requiresWifi: requiresWifi));

  Future<void> pause(PhoneModel model) => _files.pause(modelTask(model));

  Future<bool> resume(PhoneModel model, {required bool requiresWifi}) =>
      _files.resume(modelTask(model, requiresWifi: requiresWifi));

  Future<void> cancel(PhoneModel model) => _files.cancelTaskWithId(model.id);

  Future<void> askForNotifications() async {
    final permissions = _files.permissions;
    const notifications = PermissionType.notifications;
    final status = await permissions.status(notifications);
    if (status == PermissionStatus.granted) return;
    await permissions.request(notifications);
  }

  void _showNotifications() {
    const name = '{displayName}';
    final isAndroid = defaultTargetPlatform == TargetPlatform.android;
    _files.configureNotificationForGroup(
      modelGroup,
      running: isAndroid ? const TaskNotification(name, '{progress}') : null,
      paused: isAndroid ? const TaskNotification(name, 'Paused') : null,
      complete: const TaskNotification(name, 'Downloaded'),
      error: const TaskNotification(name, 'The download failed'),
      progressBar: isAndroid,
    );
  }
}
