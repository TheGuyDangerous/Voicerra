import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} searches and opens the archive', (tester) async {
      final texts = FakeTexts();
      texts.put(const SavedText(id: 1, title: 'Physics'));
      texts.put(const SavedText(id: 2, title: 'Music'));
      texts.put(
        const SavedText(id: 3, title: 'Taxes', place: TextPlace.archived),
      );
      final home = HomeDriver(texts: texts);
      await home.library.load();
      await pumpScreen(tester, home.screen, look: look);
      await tester.pumpAndSettle();
      expect(find.text('Taxes'), findsNothing);

      await tester.ensureVisible(find.byType(TextField));
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'tax');
      await tester.pumpAndSettle();
      expect(find.text('Taxes'), findsOneWidget);
      expect(find.text('Music'), findsNothing);
      await tester.enterText(find.byType(TextField), 'zebra');
      await tester.pumpAndSettle();
      expect(find.text('No text has these words.'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();
      await tester.drag(find.text('Taxes'), const Offset(330, 0));
      await tester.pumpAndSettle();
      expect(find.text('Nothing is in the archive.'), findsOneWidget);
      expect(home.library.shown, hasLength(3));
    });
  }
}
