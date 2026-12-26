import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/widget/customappbar.dart';

void main() {
  testWidgets('shows the title and calls back when the icon is tapped', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MyAppBar(
            title: 'Notes',
            iconName: Icons.add,
            onIconTap: () => taps++,
          ),
        ),
      ),
    );

    expect(find.text('Notes'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    expect(taps, 1);
  });
}
