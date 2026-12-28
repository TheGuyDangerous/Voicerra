import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons;
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_task.dart';
import 'package:voicerra/services/models/model_downloader.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/phone_storage.dart';

import 'app_driver.dart';

final List<int> modelBytes = [for (int i = 0; i < 2000; i++) i % 200];

final PhoneModel tinyModel = PhoneModel(
  id: 'tiny',
  name: 'Tiny',
  icon: Icons.mic,
  use: 'Tests',
  about: 'Small',
  purpose: 'For tests.',
  files: [
    for (final name in ['words.onnx', 'voice.onnx'])
      ModelFile(
        name: name,
        url: 'https://example.com/$name',
        bytes: modelBytes.length,
        sha256: '${sha256.convert(modelBytes)}',
      ),
  ],
);

Directory mockSupportFolder() {
  final folder = Directory.systemTemp.createTempSync('voicerra');
  addTearDown(() => folder.deleteSync(recursive: true));
  mockChannel('plugins.flutter.io/path_provider', (_) => folder.path);
  return folder;
}

class FakeDownloader extends ModelDownloader {
  final List<String> calls = [];
  TaskRecord? record;

  void remember(TaskStatus status, double progress) =>
      record = TaskRecord(modelTask(tinyModel), status, progress, 0);

  @override
  Future<void> start({
    required TaskStatusCallback onStatus,
    required TaskProgressCallback onProgress,
  }) async {}

  @override
  Future<TaskRecord?> activeRecord(PhoneModel model) async => record;

  @override
  Future<bool> enqueue(PhoneModel model, {required bool requiresWifi}) async {
    calls.add(requiresWifi ? 'enqueue on Wi-Fi' : 'enqueue');
    return true;
  }

  @override
  Future<void> pause(PhoneModel model) async => calls.add('pause');

  @override
  Future<bool> resume(PhoneModel model, {required bool requiresWifi}) async {
    calls.add('resume');
    return record != null;
  }

  @override
  Future<void> cancel(PhoneModel model) async => calls.add('cancel');

  @override
  Future<void> askForNotifications() async {}
}

class FakeStorage extends PhoneStorage {
  int free = 1 << 40;
  bool isLost = false;

  @override
  Future<int?> freeBytes() async => free;

  @override
  Future<bool> hasLostDownloads() async => isLost;
}

Future<void> writeParts(ModelDownloads downloads, [List<int>? bytes]) async {
  for (final parts in await downloads.store.partsOf(tinyModel)) {
    parts.file(0)
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes ?? modelBytes);
  }
}
