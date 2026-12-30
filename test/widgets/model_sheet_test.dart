import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';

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
    final model = SpeechSettings.instance.modelFor('en-US');
    final size = formatFileSize(model.bytes);
    bool? isReady;
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => isReady = await askForSpeechModel(
            context,
            downloads,
            language: 'en-US',
          ),
          child: const Text('listen'),
        ),
      ),
    );
    await tester.tap(find.text('listen'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Download $size'));
    await pumpFiles(tester);
    expect(downloader.calls, ['enqueue on Wi-Fi']);
    expect(find.text('Waiting for Wi-Fi'), findsOneWidget);
    expect(find.textContaining('go on with mobile data'), findsOneWidget);
    expect(find.text('Close, the download stays'), findsOneWidget);

    downloads.show(model, const DownloadState(receivedBytes: 1048576));
    await tester.pump();
    expect(find.text('1.0 MB of $size'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    expect(downloader.calls.last, 'pause');

    downloads.end(model, error: 'The download was interrupted.');
    await tester.pumpAndSettle();
    expect(find.text('The download was interrupted.'), findsOneWidget);

    store.isReady = true;
    downloads.end(model);
    await tester.pumpAndSettle();

    expect(find.text('Get English'), findsNothing);
    expect(isReady, isTrue);
  });
}
