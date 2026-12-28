import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/wave.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  Finder words(String text) => find.textContaining(text, findRichText: true);

  for (final look in Look.values) {
    testWidgets('${look.label} shows words, loudness and time', (tester) async {
      final home = HomeDriver();
      await pumpScreen(tester, home.screen, look: look);
      await home.tapMic(tester);

      final second = Uint8List(32000)..fillRange(0, 32000, 90);
      home.microphone.send(second);
      home.engine.finishPiece('Today we meet at ten.');
      home.engine.write('And then');
      await tester.pump();
      await tester.pump();

      expect(words('Today we meet at ten.'), findsWidgets);
      expect(words('And then'), findsWidgets);
      expect(find.text('0:01'), findsOneWidget);
      expect(tester.widget<Wave>(find.byType(Wave)).levels, contains(1));

      await tester.tap(find.byTooltip('Stop listening'));
      home.engine.end();
      await tester.pumpAndSettle();
      expect(find.text('Transcript'), findsOneWidget);
      expect(find.text('Today we meet at ten.'), findsOneWidget);
      expect(find.text('And then'), findsOneWidget);
    });
  }

  testWidgets('a long talk stays at its newest words', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);
    for (int number = 0; number < 30; number++) {
      home.engine.finishPiece('$number ${'many words ' * 40}');
      await tester.pumpAndSettle();
    }
    home.engine.write('The newest');
    await tester.pumpAndSettle();

    expect(find.text('The newest').hitTestable(), findsOneWidget);
  });
}
