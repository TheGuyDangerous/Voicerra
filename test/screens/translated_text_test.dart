import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';
import '../helpers/real_texts.dart';

void main() {
  for (final look in Look.values) {
    Future<HomeDriver> openText(WidgetTester tester) async {
      final home = HomeDriver(texts: FakeTexts());
      await saveText(home.library, ['Good morning.', 'The train is late.']);
      await pumpScreen(tester, home.screen, look: look);
      await tester.pumpAndSettle();
      final text = find.textContaining('Good morning').last;
      await tester.ensureVisible(text);
      await tester.tap(text);
      await tester.pumpAndSettle();
      return home;
    }

    Future<void> chooseHindi(WidgetTester tester) async {
      final isCalm = look == Look.calm;
      await tester.tap(find.text(isCalm ? 'Translate' : 'You read').last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'hindi');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hindi').last);
      await tester.pumpAndSettle();
    }

    testWidgets('${look.label} turns a text into a language and back', (
      tester,
    ) async {
      final copied = <String>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add('${call.arguments}');
        }
        return null;
      });
      mockChannel('PonnamKarthik/fluttertoast', (_) => true);
      Future<void> copy() => tester.tap(
        look == Look.calm ? find.text('Copy') : find.byTooltip('Copy text'),
      );
      await openText(tester);
      await chooseHindi(tester);
      expect(find.text('Hindi: Good morning.'), findsOneWidget);
      await copy();
      expect(copied.single, contains('Hindi: Good morning. Hindi: The'));

      await tester.tap(find.text('English').last);
      await tester.pumpAndSettle();
      expect(find.text('Good morning.'), findsOneWidget);
      expect(find.textContaining('Hindi:'), findsNothing);
      final isStudio = look == Look.studio;
      expect(find.text('As spoken'), isStudio ? findsOneWidget : findsNothing);
      await copy();
      expect(copied.last, contains('{text: Good morning. The'));
      await tester.pump(const Duration(seconds: 11));
    });

    testWidgets('${look.label} can stop and go on', (tester) async {
      final home = await openText(tester);
      home.translator.quickAnswers = 1;
      await chooseHindi(tester);
      expect(find.text('50%'), findsOneWidget);
      expect(find.text('The train is late.'), findsOneWidget);
      await tester.tap(find.text('Stop'));
      await tester.pumpAndSettle();
      expect(find.text('Not finished'), findsOneWidget);

      home.translator.quickAnswers = 9;
      await tester.tap(find.text('Go on'));
      await tester.pumpAndSettle();
      expect(find.text('Hindi: The train is late.'), findsOneWidget);
      expect(find.text('Not finished'), findsNothing);
      await tester.pump(const Duration(seconds: 11));
    });
  }
}
