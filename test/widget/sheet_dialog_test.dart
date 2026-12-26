import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/widget/sheet_dialog.dart';

void main() {
  testWidgets('shows body and footer and closes with a result', (tester) async {
    String? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showSheetDialog<String>(
                context,
                builder: (_) => const TextField(
                  decoration: InputDecoration(labelText: 'Name the recording'),
                ),
                footerBuilder: (sheetContext) => ElevatedButton(
                  onPressed: () => Navigator.pop(sheetContext, 'saved'),
                  child: const Text('Save'),
                ),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Name the recording'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Save'), findsNothing);
    expect(result, 'saved');
  });
}
