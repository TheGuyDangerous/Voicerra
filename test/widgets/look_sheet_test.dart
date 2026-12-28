import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/look/look_sheet.dart';
import 'package:voicerra/widgets/settings/calm/calm_settings.dart';
import 'package:voicerra/widgets/settings/studio/studio_settings.dart';

import '../helpers/fake_app.dart';

void main() {
  testWidgets('look, colour and brightness change behind the open sheet', (
    tester,
  ) async {
    final look = await pumpApp(tester);
    await openTab(tester, 'Settings');
    await tester.tap(find.text('Calm'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Studio'));
    await tester.pumpAndSettle();
    expect(find.byType(CalmSettings), findsNothing);
    expect(find.byType(StudioSettings), findsOneWidget);
    expect(find.byType(LookSheet), findsOneWidget);

    final button = find.ancestor(
      of: find.text('Light'),
      matching: find.byType(InkWell),
    );
    expect(tester.getSize(button.first).height, 48);
    await tester.tap(button.first);
    await tester.tap(find.text('Ocean'));
    await tester.pumpAndSettle();
    expect(look.look, Look.studio);
    expect(look.colorTheme, ColorTheme.ocean);
    expect(find.text('Light, Ocean'), findsOneWidget);
  });

  testWidgets('the sheet closes when it is dragged down', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Settings');
    await tester.tap(find.text('Dark, Green'));
    await tester.pumpAndSettle();

    await tester.fling(find.text('Look').last, const Offset(0, 500), 2000);
    await tester.pumpAndSettle();

    expect(find.byType(LookSheet), findsNothing);
  });
}
