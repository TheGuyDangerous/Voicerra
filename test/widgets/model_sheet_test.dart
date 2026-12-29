import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/installed_model.dart';

void main() {
  testWidgets('downloads a missing model and then goes on', (tester) async {
    final store = FakeStore(isReady: false);
    final downloader = FakeDownloader();
    final downloads = ModelDownloads(
      downloader: downloader,
      store: store,
      storage: FakeStorage(),
    );
    mockSupportFolder();
    bool? isReady;
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async =>
              isReady = await askForSpeechModel(context, downloads),
          child: const Text('listen'),
        ),
      ),
    );
    await tester.tap(find.text('listen'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Download 652.3 MB'));
    await pumpFiles(tester);
    expect(downloader.calls, ['enqueue on Wi-Fi']);
    expect(find.text('Waiting for Wi-Fi'), findsOneWidget);
    expect(find.textContaining('go on with mobile data'), findsOneWidget);
    expect(find.text('Close, the download stays'), findsOneWidget);

    downloads.show(speechModel, const DownloadState(receivedBytes: 341107733));
    await tester.pump();
    expect(find.text('325.3 MB of 652.3 MB'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    expect(downloader.calls.last, 'pause');

    downloads.end(speechModel, error: 'The download was interrupted.');
    await tester.pumpAndSettle();
    expect(find.text('The download was interrupted.'), findsOneWidget);

    store.isReady = true;
    downloads.end(speechModel);
    await tester.pumpAndSettle();

    expect(find.text('One download first'), findsNothing);
    expect(isReady, isTrue);
  });
}
