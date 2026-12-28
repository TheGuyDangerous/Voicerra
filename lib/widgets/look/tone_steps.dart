import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';

class ToneSteps extends StatelessWidget {
  final ColorTheme colorTheme;

  const ToneSteps({super.key, required this.colorTheme});

  @override
  Widget build(BuildContext context) {
    final colors = appColors(Look.calm, colorTheme, Brightness.dark);
    final steps = [
      colors.surface,
      colors.surfaceContainerHighest,
      colors.primaryContainer,
      colors.secondary,
      colors.primary,
    ];

    return Container(
      height: 36,
      width: 180,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          for (final step in steps)
            Expanded(
              child: ColoredBox(color: step, child: const SizedBox.expand()),
            ),
        ],
      ),
    );
  }
}
