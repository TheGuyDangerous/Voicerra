import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/page_list.dart';

import '../../helpers/split_driver.dart';

void main() {
  const turns = [phone, sideways, upright, sideways, phone];

  double scrolled(WidgetTester tester, Finder page) => tester
      .state<ScrollableState>(
        find
            .descendant(
              of: page,
              matching: find.byType(Scrollable, skipOffstage: false),
              skipOffstage: false,
            )
            .first,
      )
      .position
      .pixels;

  for (final start in [phone, sideways]) {
    testWidgets('an open entry survives every turn from $start', (
      tester,
    ) async {
      await pumpSplit(tester, start);
      final lists = find.byType(PageList, skipOffstage: false);
      await tester.drag(lists, const Offset(0, -300));
      await tester.pumpAndSettle();
      final listScroll = scrolled(tester, lists);
      expect(listScroll, greaterThan(200));

      await tester.tap(find.text('Row 8'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('entry 8')), 'Typed');
      await tester.drag(lists.last, const Offset(0, -30));
      await tester.pumpAndSettle();
      final entryScroll = scrolled(tester, lists.last);
      final entry = tester.state(
        find.byKey(const ValueKey('entry 8'), skipOffstage: false),
      );

      for (final size in turns) {
        await resize(tester, size);
        expect(tester.takeException(), isNull);
        expect(find.text('Entry 8'), findsOneWidget);
        expect(find.text('Typed'), findsOneWidget);
        expect(find.text('Row 9').evaluate().isNotEmpty, size == sideways);
        expect(tester.state(find.byKey(const ValueKey('entry 8'))), entry);
        expect(scrolled(tester, lists.last), entryScroll);
        expect(scrolled(tester, lists.first), listScroll);
      }

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Row 9'), findsOneWidget);
      expect(tester.getTopLeft(find.byType(PageList)).dx, 0);
    });
  }
}
