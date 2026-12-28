import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/wave.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_speech.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} shows the words and the loudness', (
      tester,
    ) async {
      mockSpeech(isAllowed: true);
      await pumpScreen(tester, const HomeScreen(), look: look);
      await startListening(tester);

      await hear(tester, 'Today we meet at ten.');

      expect(find.text('Today we meet at ten.'), findsOneWidget);
      expect(find.byTooltip('Copy text'), findsOneWidget);
      expect(tester.widget<Wave>(find.byType(Wave)).levels, contains(1));

      await tester.tap(find.byTooltip('Stop listening'));
      await tester.pump(const Duration(seconds: 5));
      expect(find.text('Today we meet at ten.'), findsOneWidget);
    });
  }
}
