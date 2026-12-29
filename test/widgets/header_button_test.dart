import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/glass/glass_icon_button.dart';
import 'package:voicerra/widgets/common/header_button.dart';

import '../helpers/app_driver.dart';

void main() {
  for (final look in Look.values) {
    for (final isActive in [false, true]) {
      final state = isActive ? 'coloured while active' : 'clear glass';
      testWidgets('${look.label} is $state', (tester) async {
        final button = HeaderButton(
          icon: Icons.mic,
          tooltip: 'Start',
          isActive: isActive,
          onTap: () {},
        );
        await pumpScreen(tester, Scaffold(body: button), look: look);
        final glass = tester.widget<GlassIconButton>(
          find.byType(GlassIconButton),
        );
        expect(glass.isProminent, isActive);
      });
    }
  }
}
