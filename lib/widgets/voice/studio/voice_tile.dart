import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/widgets/common/studio/choice_card.dart';
import 'package:voicerra/widgets/voice/voice_print.dart';

class VoiceTile extends StatelessWidget {
  final Voice voice;
  final bool isPicked;
  final List<Widget> buttons;
  final VoidCallback onTap;

  const VoiceTile({
    super.key,
    required this.voice,
    required this.isPicked,
    required this.buttons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isPicked ? theme.colorScheme.onPrimaryContainer : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ChoiceCard(
        isSelected: isPicked,
        onTap: onTap,
        child: Row(
          spacing: 4,
          children: [
            VoicePrint(id: voice.id, size: 44, isBright: isPicked),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    voice.name,
                    style: theme.textTheme.titleMedium?.copyWith(color: color),
                  ),
                  Text(
                    voice.about,
                    style: theme.textTheme.titleSmall?.copyWith(color: color),
                  ),
                ],
              ),
            ),
            IconTheme.merge(
              data: IconThemeData(color: color),
              child: Row(children: buttons),
            ),
          ],
        ),
      ),
    );
  }
}
