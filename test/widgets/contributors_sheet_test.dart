import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/settings/contributors_sheet.dart';
import 'package:voicerra/widgets/settings/person_row.dart';

import '../helpers/app_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} names everyone who helped', (tester) async {
      const sheet = Scaffold(body: ContributorsSheet());
      await pumpScreen(tester, sheet, look: look);
      final rows = tester.widgetList<PersonRow>(find.byType(PersonRow));
      expect(rows.map((row) => row.name), [
        'Sannidhya Dubey',
        'Bishal Roy',
        'Chandan Gowda',
        'Mufeeda Patel',
      ]);
      expect(find.text('Honorary mentions'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
