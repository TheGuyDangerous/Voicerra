import 'package:background_downloader/background_downloader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/download_task.dart';
import 'package:voicerra/services/models/download_updates.dart';
import 'package:voicerra/services/models/download_wifi.dart';
import 'package:voicerra/services/models/model_downloads.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeDownloader downloader;
  late ModelDownloads downloads;

  Future<void> report(TaskStatus status) =>
      downloads.onStatus(TaskStatusUpdate(modelTask(tinyModel), status));

  setUp(() async {
    mockSupportFolder();
    downloader = FakeDownloader();
    downloads = ModelDownloads(
      models: [tinyModel],
      downloader: downloader,
      storage: FakeStorage(),
    );
    await downloads.start(tinyModel, requiresWifi: true);
  });

  test('a waiting download goes on with mobile data', () async {
    final change = downloads.setRequiresWifi(tinyModel, false);
    expect(downloads.stateOf(tinyModel)?.requiresWifi, isFalse);
    await report(TaskStatus.canceled);
    await change;

    expect(downloader.calls, ['enqueue on Wi-Fi', 'cancel', 'enqueue']);
    expect(downloads.stateOf(tinyModel)?.requiresWifi, isFalse);
  });

  test('a paused download stays paused and then uses the choice', () async {
    await report(TaskStatus.paused);
    final change = downloads.setRequiresWifi(tinyModel, false);
    await report(TaskStatus.canceled);
    await change;
    expect(downloader.calls, ['enqueue on Wi-Fi', 'cancel']);
    expect(downloads.stateOf(tinyModel)?.isPaused, isTrue);

    await downloads.resume(tinyModel);
    expect(downloader.calls.last, 'enqueue');
  });

  test('a cancelled download does not come back', () async {
    final change = downloads.setRequiresWifi(tinyModel, false);
    await downloads.delete(tinyModel);
    await report(TaskStatus.canceled);
    await change;

    expect(downloads.stateOf(tinyModel), isNull);
    expect(downloader.calls, ['enqueue on Wi-Fi', 'cancel', 'cancel']);
  });
}
