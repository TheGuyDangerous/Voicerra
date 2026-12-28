import 'package:background_downloader/background_downloader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/download_task.dart';
import 'package:voicerra/services/models/download_updates.dart';
import 'package:voicerra/services/models/model_downloads.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeDownloader downloader;
  late FakeStorage storage;
  late ModelDownloads downloads;

  setUp(() {
    mockSupportFolder();
    downloader = FakeDownloader();
    storage = FakeStorage();
    downloads = ModelDownloads(
      models: [tinyModel],
      downloader: downloader,
      storage: storage,
    );
  });

  Future<void> report(TaskStatus status) =>
      downloads.onStatus(TaskStatusUpdate(modelTask(tinyModel), status));

  test('stores a finished model after checking every file', () async {
    await downloads.start(tinyModel, requiresWifi: true);
    expect(downloader.calls, ['enqueue on Wi-Fi']);
    await writeParts(downloads);

    await Future.wait([
      report(TaskStatus.complete),
      report(TaskStatus.complete),
    ]);

    expect(downloads.errorOf(tinyModel), isNull);
    expect(await downloads.store.isInstalled(tinyModel), isTrue);
  });

  test('refuses and deletes files with other bytes', () async {
    await writeParts(downloads, List.filled(2000, 7));

    await report(TaskStatus.complete);

    expect(downloads.errorOf(tinyModel), contains('damaged'));
    final parts = await downloads.store.partsOf(tinyModel);
    expect(parts.first.receivedBytes, 0);
  });

  test('goes on with what is there after a failure', () async {
    await writeParts(downloads);
    (await downloads.store.partsOf(tinyModel)).last.file(0).deleteSync();

    await report(TaskStatus.failed);
    expect(downloads.errorOf(tinyModel), contains('interrupted'));
    await downloads.start(tinyModel, requiresWifi: false);

    expect(downloads.stateOf(tinyModel)?.receivedBytes, 2000);
    expect(downloads.errorOf(tinyModel), isNull);
  });

  test('says before the start that the storage is too small', () async {
    storage.free = 1000;
    await downloads.start(tinyModel, requiresWifi: true);

    expect(downloader.calls, isEmpty);
    expect(downloads.errorOf(tinyModel), startsWith('Not enough storage'));
  });

  test('shows a download that went on without the app', () async {
    downloader.remember(TaskStatus.paused, 0.5);
    await downloads.restore();

    expect(downloads.stateOf(tinyModel)?.receivedBytes, 2000);
    expect(downloads.stateOf(tinyModel)?.isPaused, isTrue);
    expect(downloader.calls, isEmpty);
  });

  test('starts again what a restart of the phone stopped', () async {
    downloader.remember(TaskStatus.running, 0.5);
    storage.isLost = true;
    await downloads.restore();

    expect(downloader.calls, ['enqueue']);
  });

  test('delete removes the files', () async {
    await writeParts(downloads);
    await report(TaskStatus.complete);
    await downloads.delete(tinyModel);

    expect(await downloads.store.isInstalled(tinyModel), isFalse);
  });
}
