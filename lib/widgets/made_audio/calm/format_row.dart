import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';

class FormatRow extends StatelessWidget {
  final AudioFormat format;
  final String size;
  final bool isPicked;
  final VoidCallback onTap;

  const FormatRow({
    super.key,
    required this.format,
    required this.size,
    required this.isPicked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      button: true,
      selected: isPicked,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      format.label,
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: isPicked ? colors.primary : colors.outline,
                      ),
                    ),
                    Text(
                      '$size. ${format.about}.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (isPicked) Icon(Icons.check, color: colors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
