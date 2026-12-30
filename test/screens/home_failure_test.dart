import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('does not listen without the microphone', (tester) async {
    final home = HomeDriver(isAllowed: false);
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    expect(find.textContaining('Voicerra cannot hear you'), findsOneWidget);
    expect(home.engine.actions, isEmpty);
  });

  testWidgets('offers the model when it is missing', (tester) async {
    final home = HomeDriver(hasModel: false);
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'English');
    await tester.pump();
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();
    expect(find.text('Get English'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(home.microphone.isOpen, isFalse);
  });

  testWidgets('says that listening failed and keeps the text', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);
    home.engine.finishPiece('Good morning.');
    home.engine.write('How are');

    home.engine.fail('no memory');
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('stopped listening'), findsWidgets);
    await tester.pumpAndSettle();
    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('How are'), findsOneWidget);
    expect(home.microphone.isOpen, isFalse);
  });

  testWidgets('says that a call paused it and goes on', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    home.microphone.onStep(ListeningStep.paused);
    await tester.pump();
    expect(find.text('Paused by the device'), findsOneWidget);

    home.microphone.onStep(ListeningStep.listening);
    await tester.pump();
    expect(find.text('Paused by the device'), findsNothing);
    expect(home.microphone.isOpen, isTrue);
  });
}
