import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/widgets/look/tone_steps.dart';

class ColorRow extends StatelessWidget {
  final ColorTheme colorTheme;
  final bool isSelected;
  final VoidCallback onTap;

  const ColorRow({
    super.key,
    required this.colorTheme,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      selected: isSelected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 54,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  colorTheme.label,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              ToneSteps(colorTheme: colorTheme),
              SizedBox(
                width: 40,
                child: isSelected
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          Icons.check,
                          size: 22,
                          color: theme.colorScheme.primary,
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
