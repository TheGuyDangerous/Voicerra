import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/languages/language_half.dart';

class LanguagePair extends StatelessWidget {
  final LanguageHalf spoken;
  final LanguageHalf? reading;
  final String? note;

  const LanguagePair({
    super.key,
    required this.spoken,
    required this.reading,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: spoken),
              if (reading != null) ...[
                Icon(
                  Icons.chevron_right_rounded,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(child: reading!),
              ],
            ],
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(note!, style: theme.textTheme.titleSmall),
            ),
        ],
      ),
    );
  }
}
