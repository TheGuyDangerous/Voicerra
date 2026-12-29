import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_player.dart';
import '../helpers/fake_voice.dart';
import '../helpers/installed_model.dart';

void main() {
  testWidgets('asks before it throws the audio away', (tester) async {
    mockSupportFolder();
    FakePlayer(canPlay: true);
    final sound = Completer<void>();
    final screen = VoiceScreen(
      source: const SourceText('Letter', 'Dear Nani.'),
      engine: FakeVoice()..onRead = () => sound.future,
      speech: FakeEngine(),
      downloads: fakeModels(isReady: true),
    );
    await pumpScreen(tester, const Scaffold());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => screen))
        .ignore();
    await tester.pumpAndSettle();
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Read it aloud').first);
    await pumpFiles(tester);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('No'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(VoiceScreen), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Yes'));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byType(VoiceScreen), findsNothing);
    sound.complete();
    await pumpFiles(tester);
  });
}
