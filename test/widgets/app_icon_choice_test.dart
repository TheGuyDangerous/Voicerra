import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';
import 'package:voicerra/widgets/look/icons/app_icon_choice.dart';
import 'package:voicerra/widgets/look/icons/app_icon_tile.dart';

import '../helpers/app_driver.dart';

void main() {
  const failure = 'The icon did not change. Try again.';

  AppIcon chosen(WidgetTester tester) => tester
      .widgetList<AppIconTile>(find.byType(AppIconTile))
      .singleWhere((tile) => tile.isSelected)
      .icon;

  Future<void> pumpChoice(WidgetTester tester) async {
    await pumpScreen(tester, const Scaffold(body: AppIconChoice()));
    await tester.pumpAndSettle();
  }

  testWidgets('a tap changes the icon, and back to the main one', (
    tester,
  ) async {
    String? current;
    mockChannel('com.voicerra/device', (call) {
      if (call.method == 'setAppIcon') current = call.arguments as String?;
      return call.method == 'appIcon' ? current : null;
    });
    await pumpChoice(tester);
    expect(find.byType(AppIconTile), findsNWidgets(10));
    expect(chosen(tester), AppIcon.main);

    await tester.tap(find.text('Whale'));
    await tester.pumpAndSettle();
    expect(current, 'whale');
    expect(chosen(tester), AppIcon.whale);

    await tester.tap(find.text('Ring'));
    await tester.pumpAndSettle();
    expect(current, null);
    expect(chosen(tester), AppIcon.main);
  });

  testWidgets('when the change fails, the old icon stays marked', (
    tester,
  ) async {
    mockChannel('com.voicerra/device', (call) {
      if (call.method == 'setAppIcon') throw PlatformException(code: 'icon');
      return 'dawn';
    });
    await pumpChoice(tester);
    await tester.tap(find.text('Mic'));
    await tester.pumpAndSettle();

    expect(chosen(tester), AppIcon.dawn);
    expect(find.text(failure), findsOneWidget);
  });
}
