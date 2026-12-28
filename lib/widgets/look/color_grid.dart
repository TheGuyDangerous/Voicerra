import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/widgets/look/preview_tile.dart';
import 'package:voicerra/widgets/look/studio_miniature.dart';

class ColorGrid extends StatelessWidget {
  final LookController controller;

  const ColorGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return LayoutBuilder(
      builder: (context, constraints) => Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final theme in ColorTheme.values)
            SizedBox(
              width: (constraints.maxWidth - 24) / 3,
              child: PreviewTile(
                label: theme.label,
                isSelected: theme == controller.colorTheme,
                onTap: () => controller.setColorTheme(theme),
                child: StudioMiniature(
                  colors: appColors(controller.look, theme, brightness),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
