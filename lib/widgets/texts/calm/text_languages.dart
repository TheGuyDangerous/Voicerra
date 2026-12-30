import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/utils/spoken_name.dart';
import 'package:voicerra/utils/spoken_names.dart';
import 'package:voicerra/widgets/common/calm/word_action.dart';
import 'package:voicerra/widgets/common/calm/word_switch.dart';

class TextLanguages extends StatelessWidget {
  final SavedText text;
  final TextTranslation? translation;
  final VoidCallback? onChange;

  const TextLanguages({
    super.key,
    required this.text,
    required this.translation,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reading = translation?.language;
    final spoken = spokenName(text, reading: reading);
    final isTranslated = translation?.isShown ?? false;

    final row = Row(
      spacing: 12,
      children: [
        Expanded(
          child: WordSwitch(
            words: [?reading?.name, spoken],
            selected: isTranslated ? reading!.name : spoken,
            onSelected: (word) =>
                translation?.show(isTranslated: word != spoken),
          ),
        ),
        if (onChange != null && reading == null)
          WordAction(
            icon: Iconsax.translate_copy,
            label: 'Translate',
            onTap: onChange!,
          ),
        if (onChange != null && reading != null)
          IconButton(
            onPressed: onChange,
            tooltip: 'Another language',
            padding: EdgeInsets.zero,
            alignment: Alignment.centerRight,
            color: theme.colorScheme.onSurfaceVariant,
            icon: const Icon(Iconsax.translate_copy),
          ),
      ],
    );

    if (text.languages.length < 2) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row,
        Text(spokenNames(text.languages), style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
