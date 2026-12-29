import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_error.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloader.dart';
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/phone_models.dart';
import 'package:voicerra/services/models/phone_storage.dart';
import 'package:voicerra/utils/format.dart';

class ModelDownloads with ChangeNotifier {
  static final ModelDownloads instance = ModelDownloads();

  final List<PhoneModel> models;
  final ModelStore store;
  final ModelDownloader downloader;
  final PhoneStorage storage;
  final Map<String, Completer<void>> stopping = {};
  bool requiresWifi = true;
  final Map<String, DownloadState> _states = {};
  final Map<String, String> _errors = {};

  ModelDownloads({
    List<PhoneModel>? models,
    ModelDownloader? downloader,
    this.store = const ModelStore(),
    this.storage = const PhoneStorage(),
  }) : models = models ?? phoneModels,
       downloader = downloader ?? ModelDownloader();

  DownloadState? stateOf(PhoneModel model) => _states[model.id];
  String? errorOf(PhoneModel model) => _errors[model.id];

  void show(PhoneModel model, DownloadState state) {
    _errors.remove(model.id);
    _states[model.id] = state;
    notifyListeners();
  }

  void end(PhoneModel model, {String? error}) {
    _states.remove(model.id);
    _errors.remove(model.id);
    if (error != null) _errors[model.id] = error;
    notifyListeners();
  }

  Future<void> start(PhoneModel model, {required bool requiresWifi}) async {
    this.requiresWifi = requiresWifi;
    final parts = await store.partsOf(model);
    final received = await receivedOf(model);
    final needed = model.bytes - received + parts.first.partBytes;
    if (!await storage.hasRoomFor(needed)) {
      final size = formatFileSize(needed);
      return end(model, error: 'Not enough storage. $size must be free.');
    }
    show(
      model,
      DownloadState(receivedBytes: received, requiresWifi: requiresWifi),
    );
    if (!await downloader.enqueue(model, requiresWifi: requiresWifi)) {
      return end(model, error: downloadError(null));
    }
    await downloader.askForNotifications();
  }

  Future<int> receivedOf(PhoneModel model) async {
    final parts = await store.partsOf(model);
    return parts.fold<int>(0, (sum, file) => sum + file.receivedBytes);
  }

  Future<void> pause(PhoneModel model) => downloader.pause(model);

  Future<void> resume(PhoneModel model) async {
    final requiresWifi = stateOf(model)?.requiresWifi ?? true;
    if (await downloader.resume(model, requiresWifi: requiresWifi)) return;
    await start(model, requiresWifi: requiresWifi);
  }

  Future<void> delete(PhoneModel model) async {
    await downloader.cancel(model);
    await store.delete(model);
    end(model);
  }
}
