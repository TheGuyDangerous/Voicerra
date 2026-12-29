import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/languages/language_tile.dart';

class LanguageTiles extends StatelessWidget {
  final List<SpokenLanguage> languages;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage> onSelected;

  const LanguageTiles({
    super.key,
    required this.languages,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textHeight = MediaQuery.textScalerOf(context).scale(52);

    return Container(
      height: 24 + textHeight,
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          for (final language in languages)
            Expanded(
              child: LanguageTile(
                language: language,
                isSelected: language == selected,
                onTap: () => onSelected(language),
              ),
            ),
          if (languages.length == 1) const Spacer(),
        ],
      ),
    );
  }
}
