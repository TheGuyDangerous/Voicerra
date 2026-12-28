import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class BrightnessButton extends StatelessWidget {
  const BrightnessButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return HeaderButton(
      icon: isDark ? Iconsax.sun_1_copy : Iconsax.moon_copy,
      tooltip: isDark ? 'Switch to light' : 'Switch to dark',
      isMainAction: false,
      onTap: () =>
          LookScope.of(context)
              .setMode(isDark ? ThemeMode.light : ThemeMode.dark),
    );
  }
}
