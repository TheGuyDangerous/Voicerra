import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/app_tabs.dart';
import 'package:voicerra/widgets/main/bottom_bar.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('every tab fits and can be tapped on a 320 px phone', (
    tester,
  ) async {
    final selected = <int>[];
    await pumpScreen(
      tester,
      Scaffold(
        bottomNavigationBar: BottomBar(
          tabs: appTabs,
          selectedIndex: 0,
          onSelected: selected.add,
        ),
      ),
      size: const Size(320, 568),
    );

    for (final icon in find.byType(Icon).evaluate()) {
      final box = tester.getRect(find.byWidget(icon.widget));
      expect(box.left, greaterThanOrEqualTo(20));
      expect(box.right, lessThanOrEqualTo(300));
      await tester.tapAt(box.center);
    }

    expect(selected, [0, 1, 2, 3, 4, 5]);
    expect(tester.takeException(), isNull);
  });
}
