import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_player.dart';
import '../helpers/fake_voice.dart';
import '../helpers/installed_model.dart';

void main() {
  late FakeVoice engine;

  Future<void> pump(WidgetTester tester, Look look) async {
    mockSupportFolder();
    FakePlayer(canPlay: true);
    engine = FakeVoice();
    final screen = VoiceScreen(
      engine: engine,
      speech: FakeEngine(),
      downloads: fakeModels(isReady: true),
    );
    await pumpScreen(tester, screen, look: look);
    await pumpFiles(tester);
  }

  for (final (look, action) in [
    (Look.calm, find.byTooltip('Read it aloud')),
    (Look.studio, find.text('Make the audio')),
  ]) {
    testWidgets('${look.label} reads a text and opens it', (tester) async {
      await pump(tester, look);
      await tester.tap(action.first);
      await tester.pump();
      expect(find.text('Write or paste a text first.'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'नमस्ते नानी');
      await tester.pump();
      expect(find.textContaining('Hindi, 2 words'), findsOneWidget);
      await tester.tap(action.first);
      await pumpFiles(tester);
      await tester.pumpAndSettle();

      final (kind, line) = engine.lines.single;
      expect(kind, VoiceKind.ready);
      expect(line.language, 'hi');
      expect(find.byType(AudioScreen), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      expect(find.text('Made audio'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('says when there is no voice for a language', (tester) async {
    await pump(tester, Look.calm);
    await tester.enterText(find.byType(TextField), '明天下雨');
    await tester.tap(find.byTooltip('Read it aloud').first);
    await tester.pump();

    expect(find.textContaining('no voice for this language'), findsOneWidget);
    expect(engine.lines, isEmpty);
  });
}
