import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  for (final look in Look.values) {
    final isCalm = look == Look.calm;

    Future<RecordingPage> openInHindi(
      WidgetTester tester, {
      int quickAnswers = 9,
    }) async {
      final page = RecordingPage();
      page.recordings.translator.quickAnswers = quickAnswers;
      await page.open(tester, look: look, size: const Size(360, 640));
      final choice = find.text(isCalm ? 'Translate' : 'You read').last;
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'hindi');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hindi').last);
      await tester.pumpAndSettle();
      return page;
    }

    Future<void> tapText(WidgetTester tester, String text) async {
      await tester.ensureVisible(find.text(text).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(text).last);
      await pumpFiles(tester);
    }

    testWidgets('${look.label}: reads a recording in Hindi', (tester) async {
      final page = await openInHindi(tester);
      await tapText(tester, 'Hindi: Whales sing.');
      expect(page.player.jumps.last, inInclusiveRange(4000000, 9900000));
      expect(find.text('Hindi: Hello there.'), findsOneWidget);

      await page.choose(tester, 'Rename');
      await tester.enterText(find.byType(EditableText), 'Sea');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      expect(find.text('Hindi: Hello there.'), findsOneWidget);

      await tapText(tester, 'As spoken');
      expect(find.text('Hello there.'), findsOneWidget);
      expect(find.textContaining('Hindi:'), findsNothing);
      await tester.pump(const Duration(seconds: 11));
    });

    testWidgets('${look.label}: a new name does not stop it', (tester) async {
      final page = await openInHindi(tester, quickAnswers: 1);
      expect(find.text('50%'), findsOneWidget);
      await page.choose(tester, 'Rename');
      await tester.enterText(find.byType(EditableText), 'Sea');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      expect(page.name, 'Sea');
      expect(find.text('Translating'), findsOneWidget);
      await tapText(tester, 'Stop');
      expect(find.text('Not finished'), findsOneWidget);
      await tester.pump(const Duration(seconds: 11));
    });
  }
}
