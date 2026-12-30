import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_pieces.dart';
import '../helpers/fake_voice.dart';
import '../helpers/installed_model.dart';

void main() {
  Future<int> linesAfterWriting(WidgetTester tester, bool isReady) async {
    mockSupportFolder();
    FakePieces();
    final engine = FakeVoice(isLoaded: false);
    final screen = VoiceScreen(
      engine: engine,
      speech: FakeEngine(),
      downloads: fakeModels(isReady: isReady),
    );
    await pumpScreen(tester, screen);
    await pumpFiles(tester);
    expect(engine.lines, isEmpty);

    engine.onRead = () async => engine.isLoaded = true;
    await tester.enterText(find.byType(TextField), 'My train');
    await pumpFiles(tester);
    await tester.enterText(find.byType(TextField), 'My train is late');
    await pumpFiles(tester);
    return engine.lines.length;
  }

  testWidgets('writing a text loads the voice once', (tester) async {
    expect(await linesAfterWriting(tester, true), 1);
  });

  testWidgets('a missing model is not loaded', (tester) async {
    expect(await linesAfterWriting(tester, false), 0);
  });
}
