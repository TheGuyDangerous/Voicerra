import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/split_driver.dart';

void main() {
  Finder chosen(String row) => find.ancestor(
    of: find.text(row),
    matching: find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.selected == true,
    ),
  );

  testWidgets('a wide window shows the entry beside the list', (tester) async {
    await pumpSplit(tester, sideways);
    expect(find.text('Nothing chosen'), findsOneWidget);

    await tester.tap(find.text('Row 1'));
    await tester.pump();
    expect(find.text('Entry 1'), findsOneWidget);
    expect(find.text('Nothing chosen'), findsNothing);
    expect(chosen('Row 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Back'), findsNothing);
    expect(tester.getTopLeft(find.text('Entry 1')).dx, greaterThan(387));

    await tester.tap(find.text('Row 2'));
    await tester.pumpAndSettle();
    expect(find.text('Entry 1', skipOffstage: false), findsNothing);
    expect(chosen('Row 1'), findsNothing);
    expect(chosen('Row 2'), findsOneWidget);
  });

  testWidgets('deleting and going back close the entry', (tester) async {
    await pumpSplit(tester, sideways);
    await tester.tap(find.text('Row 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Entry 1'), findsNothing);
    expect(find.text('Nothing chosen'), findsOneWidget);
    expect(chosen('Row 1'), findsNothing);

    await tester.tap(find.text('Row 2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(chosen('Row 2'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Entry 2'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Nothing chosen'), findsOneWidget);
    expect(find.text('Row 2'), findsOneWidget);
  });

  testWidgets('the search beside an open entry takes words', (tester) async {
    await pumpSplit(tester, sideways);
    await tester.tap(find.text('Row 1'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('search')));
    await tester.pump();
    tester.testTextInput.enterText('whale');
    await tester.pump();

    expect(find.text('whale'), findsOneWidget);
    expect(find.text('Entry 1'), findsOneWidget);
  });

  testWidgets('a phone covers the list with the entry', (tester) async {
    await pumpSplit(tester, phone);
    expect(find.text('Nothing chosen', skipOffstage: false), findsNothing);

    await tester.tap(find.text('Row 1'));
    await tester.pumpAndSettle();
    expect(find.text('Row 1'), findsNothing);
    expect(tester.getTopLeft(find.byType(Scaffold).last).dx, 0);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Row 1'), findsOneWidget);
  });
}
