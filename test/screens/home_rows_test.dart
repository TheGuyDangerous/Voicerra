import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';

void main() {
  Future<HomeDriver> openHome(WidgetTester tester, Look look) async {
    final texts = FakeTexts();
    for (int id = 1; id < 6; id++) {
      texts.put(SavedText(id: id, title: 'Talk $id', opening: 'Hello $id'));
    }
    final home = HomeDriver(texts: texts);
    await home.library.load();
    await pumpScreen(tester, home.screen, look: look);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Talk 3'));
    await tester.pumpAndSettle();
    return home;
  }

  for (final look in Look.values) {
    testWidgets('${look.label} pins from the menu of a long press', (
      tester,
    ) async {
      final home = await openHome(tester, look);
      await tester.longPress(find.text('Talk 4'));
      await tester.pumpAndSettle();
      for (final row in ['Share', 'Save as note', 'Archive', 'Delete']) {
        expect(find.text(row), findsOneWidget);
      }
      await tester.tap(find.text('Pin'));
      await tester.pumpAndSettle();

      expect(home.library.shown.first.title, 'Talk 4');
      expect(find.textContaining('Pinned'), findsOneWidget);
    });

    testWidgets('${look.label} archives with a swipe and undoes it', (
      tester,
    ) async {
      final home = await openHome(tester, look);
      await tester.drag(find.text('Talk 3'), const Offset(-330, 0));
      await tester.pumpAndSettle();
      expect(home.library.inPlace(TextPlace.archived).single.title, 'Talk 3');
      expect(find.text('Talk 3'), findsNothing);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('Talk 3'), findsOneWidget);
    });

    testWidgets('${look.label} deletes from the menu', (tester) async {
      final home = await openHome(tester, look);
      await tester.longPress(find.text('Talk 5'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Delete'));
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(home.library.texts, hasLength(4));
      expect(find.byType(TextField), findsOneWidget);
      await tester.pump(const Duration(seconds: 7));
      await tester.pumpAndSettle();
    });
  }
}
