import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('the sheet stays above the keyboard', (tester) async {
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showAppSheet<void>(
            context,
            const AppSheet(title: 'Name', children: [TextField()]),
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await tester.pumpAndSettle();

    final field = tester.getRect(find.byType(TextField));
    expect(field.bottom, lessThanOrEqualTo(852 - 336));
    expect(field.bottom, greaterThan(852 - 336 - 60));
  });
}
