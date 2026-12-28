import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('listens until it is tapped again', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);
    home.microphone.send(Uint8List(2));
    home.engine.finishPiece('Good morning.');
    await tester.pump(const Duration(minutes: 30));
    home.engine.write('And now');
    await tester.pumpAndSettle();

    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('And now'), findsOneWidget);
    expect(home.microphone.isOpen, isTrue);

    await tester.tap(find.byTooltip('Stop listening'));
    await tester.pumpAndSettle();
    expect(home.microphone.isOpen, isFalse);
    expect(find.text('Writing the last words'), findsOneWidget);
    home.engine.finishPiece('And now the end.');
    home.engine.end();
    await tester.pumpAndSettle();

    expect(find.text('Transcript'), findsOneWidget);
    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('And now the end.'), findsOneWidget);
    expect(home.engine.actions, [
      SpeechAction.listen,
      SpeechAction.hear,
      SpeechAction.finish,
    ]);
  });

  for (final look in Look.values) {
    testWidgets('${look.label} keeps every text, also after a restart', (
      tester,
    ) async {
      final texts = FakeTexts();
      final home = HomeDriver(texts: texts);
      await pumpScreen(tester, home.screen, look: look);
      for (final text in ['One.', 'Two.', 'Three.', 'Four.']) {
        await home.tapMic(tester);
        home.engine.finishPiece(text);
        await tester.tap(find.byTooltip('Stop listening'));
        home.engine.end();
        await tester.pumpAndSettle();
        await tester.tap(find.bySemanticsLabel('Back'));
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(const SizedBox());
      await pumpScreen(
        tester,
        HomeDriver(texts: texts).screen,
        size: const Size(393, 1400),
        look: look,
      );
      await tester.pumpAndSettle();
      expect(find.text('Four.'), findsOneWidget);
      expect(find.text('One.'), findsNothing);

      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();
      expect(find.text('One.'), findsOneWidget);
    });
  }
}
