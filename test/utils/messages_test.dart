import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/message/message_pill.dart';

import '../helpers/app_driver.dart';

void main() {
  late BuildContext page;

  Future<void> pumpPage(WidgetTester tester) => pumpScreen(
    tester,
    Builder(
      builder: (context) {
        page = context;
        return const Scaffold();
      },
    ),
  );

  testWidgets('a message is a pill at the top that leaves by itself', (
    tester,
  ) async {
    await pumpPage(tester);
    showMessage(page, 'First');
    showMessage(page, 'No words were heard.');
    await tester.pumpAndSettle();
    expect(find.text('First'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.getRect(find.byType(MessagePill)).top, 84);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(MessagePill), findsNothing);
  });

  testWidgets('a button under a message still works', (tester) async {
    int taps = 0;
    await pumpScreen(
      tester,
      Builder(
        builder: (context) {
          page = context;
          return Scaffold(body: InkWell(onTap: () => taps++));
        },
      ),
    );
    showMessage(page, 'Saved');
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(find.text('Saved')));
    await tester.pumpAndSettle();
    expect(taps, 1);
    expect(find.byType(MessagePill), findsNothing);
  });

  testWidgets('a swipe up closes a message with a button', (tester) async {
    await pumpPage(tester);
    showDeleted(page, 'Deleted', onUndo: () {});
    await tester.pumpAndSettle();
    await tester.fling(find.text('Deleted'), const Offset(0, -60), 800);
    await tester.pumpAndSettle();
    expect(find.byType(MessagePill), findsNothing);
  });

  testWidgets('undo works and closes it', (tester) async {
    int undone = 0;
    await pumpPage(tester);
    showDeleted(page, 'Deleted', onUndo: () => undone++);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(undone, 1);
    expect(find.byType(MessagePill), findsNothing);
  });
}
