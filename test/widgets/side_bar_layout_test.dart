import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/main/side_bar_layout.dart';

void main() {
  Future<(Rect, Rect)> layOut(
    WidgetTester tester, {
    required double height,
    required double pill,
  }) async {
    const tabsKey = ValueKey('tabs');
    const pillKey = ValueKey('pill');
    await tester.pumpWidget(
      Center(
        child: SizedBox(
          width: 70,
          height: height,
          child: CustomMultiChildLayout(
            delegate: SideBarLayout(),
            children: [
              LayoutId(
                id: SideBarPart.tabs,
                child: const SizedBox(key: tabsKey, width: 70, height: 318),
              ),
              LayoutId(
                id: SideBarPart.pill,
                child: SizedBox(key: pillKey, width: 70, height: pill),
              ),
            ],
          ),
        ),
      ),
    );
    return (
      tester.getRect(find.byKey(tabsKey)),
      tester.getRect(find.byKey(pillKey)),
    );
  }

  testWidgets('the tabs stay in the middle when there is room', (tester) async {
    final (alone, _) = await layOut(tester, height: 528, pill: 0);
    expect(alone.center.dy, 300);
    final (tall, _) = await layOut(tester, height: 600, pill: 107);
    expect(tall.center.dy, 300);
  });

  testWidgets('the tabs make room for the pill in a low window', (
    tester,
  ) async {
    for (final height in [528.0, 496.0]) {
      final (tabs, pill) = await layOut(tester, height: height, pill: 114);
      expect(pill.top - tabs.bottom, 12);
      expect(pill.bottom, 300 + height / 2);
      expect(tabs.top, greaterThanOrEqualTo(300 - height / 2));
    }
  });
}
