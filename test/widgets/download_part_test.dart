import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/widgets/models/download_label.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';

void main() {
  late ModelDownloads downloads;
  late FakeDownloader downloader;

  Future<void> open(WidgetTester tester) async {
    mockSupportFolder();
    downloader = FakeDownloader();
    downloads = ModelDownloads(downloader: downloader, storage: FakeStorage());
    await tester.runAsync(() async {
      final parts = await downloads.store.partsOf(tinyModel);
      parts.first.file(0)
        ..createSync(recursive: true)
        ..writeAsBytesSync(modelBytes);
    });
    final sheet = ModelSheet(
      model: tinyModel,
      downloads: downloads,
      isInstalled: false,
    );
    await pumpScreen(tester, Scaffold(body: sheet));
    await pumpFiles(tester);
  }

  Future<void> answer(WidgetTester tester, String text) async {
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await pumpFiles(tester);
  }

  testWidgets('a loaded part can go on or be deleted', (tester) async {
    await open(tester);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.textContaining('is already here.'), findsOneWidget);

    await tester.tap(find.text('Delete it'));
    await answer(tester, 'Yes');
    expect(find.textContaining('is already here.'), findsNothing);
    expect(find.textContaining('Download '), findsOneWidget);
  });

  testWidgets('a running download is not cancelled by one tap', (tester) async {
    await open(tester);
    downloads.show(tinyModel, const DownloadState(receivedBytes: 1000));
    await tester.pump();
    await tester.tap(find.text('Cancel'));
    await answer(tester, 'No');
    expect(downloader.calls, isEmpty);

    await tester.tap(find.text('Cancel'));
    await answer(tester, 'Yes');
    expect(downloader.calls, ['cancel']);
  });

  testWidgets('says when nothing comes in', (tester) async {
    await open(tester);
    downloads.show(tinyModel, const DownloadState());
    await tester.pump();
    expect(find.text('Starting'), findsOneWidget);
    await tester.pump(DownloadLabel.patience);
    expect(find.textContaining('Waiting for the internet'), findsOneWidget);

    downloads.show(tinyModel, const DownloadState(receivedBytes: 1000));
    await tester.pump();
    expect(find.textContaining('Waiting for'), findsNothing);
  });
}
