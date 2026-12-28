import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_command.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('listens until it is tapped again', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);
    home.microphone.onAudio(Uint8List(2));
    home.engine.finishPiece('Good morning.');
    await tester.pump(const Duration(minutes: 30));
    home.engine.write('And now');
    await tester.pump();

    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('And now'), findsNWidgets(2));
    expect(home.microphone.isOpen, isTrue);

    await tester.tap(find.byTooltip('Stop listening'));
    await tester.pump();
    expect(home.microphone.isOpen, isFalse);
    expect(find.text('Writing the last words'), findsOneWidget);
    home.engine.finishPiece('And now the end.');
    home.engine.end();
    await tester.pump();
    await tester.pump();

    expect(find.text('Good morning. And now the end.'), findsOneWidget);
    expect(home.engine.actions, [
      SpeechAction.listen,
      SpeechAction.hear,
      SpeechAction.finish,
    ]);
  });

  testWidgets('goes on below the text, also after a restart', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    for (final text in ['One.', 'Two.']) {
      await home.tapMic(tester);
      home.engine.finishPiece(text);
      await tester.tap(find.byTooltip('Stop listening'));
      home.engine.end();
      await tester.pump();
      await tester.pump();
    }
    expect(find.text('One. Two.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await pumpScreen(tester, home.screen);
    await tester.pump();
    expect(find.text('One. Two.'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear text'));
    await tester.pump();
    expect(find.text('Press the mic icon to start'), findsOneWidget);

    await tester.pumpAndSettle();
    await tester.tap(find.text('Undo'));
    await tester.pump();
    expect(find.text('One. Two.'), findsOneWidget);
  });

  testWidgets('releases the microphone when another tab opens', (tester) async {
    final home = HomeDriver();
    Widget tabs(int index) =>
        IndexedStack(index: index, children: [home.screen, const Scaffold()]);
    await pumpScreen(tester, tabs(0));
    await home.tapMic(tester);
    expect(home.microphone.isOpen, isTrue);

    await pumpScreen(tester, tabs(1));

    expect(home.microphone.isOpen, isFalse);
  });

  testWidgets('releases the microphone in the background', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    sendToBackground(tester);

    expect(home.microphone.isOpen, isFalse);
  });
}
