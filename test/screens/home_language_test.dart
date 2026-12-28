import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} goes on in a newly chosen language', (
      tester,
    ) async {
      final home = HomeDriver();
      await pumpScreen(tester, home.screen, look: look);
      await home.tapMic(tester);
      await tester.tap(find.text('28 languages'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arabic'));
      await tester.pumpAndSettle();

      expect(find.text('Arabic'), findsOneWidget);
      expect(home.engine.languages, ['', 'ar-AR']);
      expect(home.engine.sent, contains((1, SpeechAction.finish)));
      expect(home.microphone.isOpen, isTrue);
    });

    testWidgets('${look.label} names the language it heard', (tester) async {
      final home = HomeDriver();
      await pumpScreen(tester, home.screen, look: look);
      await home.tapMic(tester);
      expect(find.textContaining('when you open another tab'), findsOneWidget);

      home.engine.write('नमस्ते', language: 'hi-IN');
      await tester.pumpAndSettle();

      expect(find.text('Hindi'), findsOneWidget);
      expect(find.text('Found by itself'), findsOneWidget);
    });
  }
}
