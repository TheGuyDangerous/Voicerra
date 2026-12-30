import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_pieces.dart';
import '../helpers/fake_voice.dart';
import '../helpers/installed_model.dart';

void main() {
  late FakePieces pieces;
  late Completer<void> second;

  Future<void> start(WidgetTester tester, Look look) async {
    mockSupportFolder();
    pieces = FakePieces();
    second = Completer();
    final engine = FakeVoice();
    engine.onRead = () async {
      if (engine.lines.length == 2) await second.future;
    };
    final screen = VoiceScreen(
      engine: engine,
      speech: FakeEngine(),
      downloads: fakeModels(isReady: true),
    );
    await pumpScreen(tester, screen, look: look);
    await pumpFiles(tester);
    await tester.enterText(
      find.byType(TextField),
      'My train reaches Lucknow at nine in the evening. '
      'Please do not wait for me with dinner, I bring the mangoes.',
    );
    await tester.pump();
    final action = look == Look.calm
        ? find.byTooltip('Read it aloud').first
        : find.text('Make the audio');
    await tester.tap(action);
    await pumpFiles(tester);
    await tester.pump(const Duration(milliseconds: 600));
    await pumpFiles(tester);
  }

  for (final look in Look.values) {
    testWidgets('${look.label} plays while the rest is made', (tester) async {
      await start(tester, look);
      expect(pieces.calls, contains('play'));
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
      expect(find.byType(AudioScreen), findsNothing);

      second.complete();
      await pumpFiles(tester);
      expect(find.text('Reading it to you'), findsOneWidget);
      await tester.runAsync(pieces.end);
      await pumpFiles(tester);
      final page = tester.widget<AudioScreen>(find.byType(AudioScreen));
      expect(page.start, const Duration(milliseconds: 1250));
      expect(page.startsPlaying, isTrue);
    });
  }

  testWidgets('leaving the app pauses and does not play on', (tester) async {
    await start(tester, Look.calm);
    sendToBackground(tester);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);

    second.complete();
    await pumpFiles(tester);
    expect(pieces.calls, contains('pause'));
    final page = tester.widget<AudioScreen>(find.byType(AudioScreen));
    expect(page.startsPlaying, isFalse);
  });

  testWidgets('a stop ends the sound and the making', (tester) async {
    await start(tester, Look.studio);
    await tester.tap(find.byTooltip('Stop'));
    second.complete();
    await pumpFiles(tester);

    expect(find.byType(AudioScreen), findsNothing);
    expect(find.text('Make the audio'), findsOneWidget);
    expect(find.text('Made audio'), findsNothing);
  });
}
