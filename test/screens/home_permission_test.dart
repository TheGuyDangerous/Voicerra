import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_speech.dart';

void main() {
  testWidgets('does not listen without the microphone', (tester) async {
    final calls = mockSpeech(isAllowed: true);
    mockMicrophone(isAllowed: false);
    await pumpScreen(tester, const HomeScreen());

    await startListening(tester);

    expect(find.textContaining('Voicerra cannot hear you'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
    expect(calls, isEmpty);
  });

  testWidgets('says what to do when speech is denied', (tester) async {
    mockSpeech(isAllowed: false);
    await pumpScreen(tester, const HomeScreen());

    await startListening(tester);
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('Voicerra cannot listen'), findsOneWidget);
    expect(find.widgetWithText(SnackBarAction, 'Settings'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
  });

  testWidgets('says that the device has no speech recognition', (tester) async {
    mockMicrophone(isAllowed: true);
    mockChannel('plugin.csdcorp.com/speech_to_text', (_) {
      throw PlatformException(code: 'recognizerNotAvailable');
    });
    await pumpScreen(tester, const HomeScreen());

    await startListening(tester);
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('no speech recognition'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
  });
}
