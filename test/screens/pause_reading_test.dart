import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_pieces.dart';
import '../helpers/fake_voice.dart';
import '../helpers/installed_model.dart';

void main() {
  testWidgets('does not play into a running recording', (tester) async {
    mockSupportFolder();
    final pieces = FakePieces();
    final second = Completer<void>();
    final engine = FakeVoice();
    engine.onRead = () async {
      if (engine.lines.length == 2) await second.future;
    };
    final screen = VoiceScreen(
      engine: engine,
      speech: FakeEngine(),
      downloads: fakeModels(isReady: true),
    );
    await pumpScreen(tester, screen, look: Look.studio);
    await pumpFiles(tester);
    const text = 'My train reaches Lucknow at nine in the evening. ';
    await tester.enterText(find.byType(TextField), '$text$text');
    await tester.pump();
    await tester.tap(find.text('Make the audio'));
    await pumpFiles(tester);
    await tester.pump(const Duration(milliseconds: 600));
    await pumpFiles(tester);
    expect(pieces.calls, contains('play'));
    await tester.tap(find.byTooltip('Pause'));
    await tester.pump();

    MicrophoneTurn.instance.isRecording = true;
    addTearDown(() => MicrophoneTurn.instance.isRecording = false);
    pieces.calls.clear();
    await tester.tap(find.byTooltip('Play'));
    await pumpFiles(tester);
    expect(pieces.calls, isNot(contains('play')));
    expect(find.text(MicrophoneTaken.message), findsOneWidget);

    second.complete();
    await pumpFiles(tester);
  });
}
