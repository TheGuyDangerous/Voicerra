import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/choice_card.dart';

class SpeechChoiceTile extends StatelessWidget {
  final String title;
  final String detail;
  final bool isSelected;
  final VoidCallback onTap;

  const SpeechChoiceTile({
    super.key,
    required this.title,
    required this.detail,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected ? theme.colorScheme.onPrimaryContainer : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ChoiceCard(
        isSelected: isSelected,
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(color: color),
                  ),
                  Text(
                    detail,
                    style: theme.textTheme.titleSmall?.copyWith(color: color),
                  ),
                ],
              ),
            ),
            if (isSelected) Icon(Iconsax.tick_circle, color: color),
          ],
        ),
      ),
    );
  }
}
