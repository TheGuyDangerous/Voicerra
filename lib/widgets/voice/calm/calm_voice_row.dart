import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice.dart';

class CalmVoiceRow extends StatelessWidget {
  final Voice voice;
  final bool isPicked;
  final List<Widget> buttons;
  final VoidCallback onTap;

  const CalmVoiceRow({
    super.key,
    required this.voice,
    required this.isPicked,
    required this.buttons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                button: true,
                selected: isPicked,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      voice.name,
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: isPicked ? colors.primary : null,
                      ),
                    ),
                    Text(voice.about, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            if (isPicked) Icon(Icons.check, size: 22, color: colors.primary),
            Transform.translate(
              offset: const Offset(10, 0),
              child: Row(children: buttons),
            ),
          ],
        ),
      ),
    );
  }
}
