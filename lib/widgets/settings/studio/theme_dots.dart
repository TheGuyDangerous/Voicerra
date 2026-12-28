import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look_scope.dart';

class ThemeDots extends StatelessWidget {
  const ThemeDots({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selected = LookScope.of(context).colorTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final theme in ColorTheme.values)
          Align(
            alignment: Alignment.centerLeft,
            widthFactor: 0.74,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: theme.source,
                shape: BoxShape.circle,
                border: Border.all(
                  width: 2.5,
                  color: theme == selected
                      ? colors.onSurface
                      : colors.surfaceContainerHigh,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
