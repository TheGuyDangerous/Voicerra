import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} goes on in a newly chosen language', (
      tester,
    ) async {
      final home = HomeDriver();
      final tab = TabNavigator(
        navigatorKey: GlobalKey(),
        isSelected: true,
        page: home.screen,
      );
      await pumpScreen(tester, tab, look: look);
      await home.tapMic(tester);
      await tester.tap(find.text('Any language'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arabic'));
      await tester.pumpAndSettle();

      expect(find.text('Arabic'), findsOneWidget);
      expect(home.engine.languages, ['', 'ar-AR']);
      expect(home.engine.sent, contains((1, SpeechAction.finish)));
      expect(home.microphone.isOpen, isTrue);
    });
  }
}
