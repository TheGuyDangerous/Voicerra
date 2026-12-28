import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/widgets/look/color_row.dart';

class ColorList extends StatelessWidget {
  final LookController controller;

  const ColorList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final theme in ColorTheme.values)
          ColorRow(
            colorTheme: theme,
            isSelected: theme == controller.colorTheme,
            onTap: () => controller.setColorTheme(theme),
          ),
      ],
    );
  }
}
