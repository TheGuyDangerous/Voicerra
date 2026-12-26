import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

import '../helpers/app_driver.dart';

void main() {
  List<MethodCall> mockSpeech({required bool isAllowed}) {
    return mockChannel(
      'plugin.csdcorp.com/speech_to_text',
      (call) => call.method == 'stop' ? null : isAllowed,
    );
  }

  Future<void> startListening(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Start listening'));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('says what to do when the permission is denied', (tester) async {
    mockSpeech(isAllowed: false);
    await pumpScreen(tester, const HomeScreen());

    await startListening(tester);
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('Voicerra cannot listen'), findsOneWidget);
    expect(find.widgetWithText(SnackBarAction, 'Settings'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
  });

  testWidgets('releases the microphone when another tab opens', (tester) async {
    final calls = mockSpeech(isAllowed: true);
    Widget tabs(int index) =>
        IndexedStack(index: index, children: const [HomeScreen(), Scaffold()]);
    await pumpScreen(tester, tabs(0));
    await startListening(tester);
    expect(find.byType(ListeningWave), findsOneWidget);

    await pumpScreen(tester, tabs(1));
    await pumpScreen(tester, tabs(0));

    expect(calls.map((call) => call.method), contains('stop'));
    expect(find.byType(ListeningWave), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('releases the microphone when another page opens', (
    tester,
  ) async {
    final calls = mockSpeech(isAllowed: true);
    await pumpScreen(tester, const HomeScreen());
    await startListening(tester);

    await tester.tap(find.text('Nonstop Mode'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(calls.map((call) => call.method), contains('stop'));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
