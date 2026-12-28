import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

import '../helpers/app_driver.dart';

void main() {
  late List<String?> results;

  Future<void> openSheet(WidgetTester tester, {String initial = ''}) async {
    results = [];
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => results.add(
            await showTitleSheet(
              context,
              heading: 'Rename',
              label: 'New Name',
              initial: initial,
            ),
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('saves the title without the characters a file cannot have', (
    tester,
  ) async {
    await openSheet(tester);

    await tester.enterText(find.byType(TextField), 'Physics/1: lecture');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(results, ['Physics1 lecture']);
  });

  testWidgets('a long automatic name can be corrected', (tester) async {
    const name = 'Recording_3_05 PM - Mon, 29 Dec, 2026';
    await openSheet(tester, initial: name);
    expect(find.text(name), findsOneWidget);

    await tester.enterText(find.byType(TextField), name.replaceAll('29', '28'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(results, ['Recording_3_05 PM - Mon, 28 Dec, 2026']);
  });

  testWidgets('keeps the vowel signs of Hindi', (tester) async {
    await openSheet(tester);

    await tester.enterText(find.byType(TextField), 'हिंदी नोट');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(results, ['हिंदी नोट']);
  });

  testWidgets('can be cancelled, dragged down or tapped away', (tester) async {
    await openSheet(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(results, [null]);

    await openSheet(tester);
    await tester.fling(find.text('Rename'), const Offset(0, 400), 2000);
    await tester.pumpAndSettle();
    expect(results, [null]);

    await openSheet(tester);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(results, [null]);
  });
}
