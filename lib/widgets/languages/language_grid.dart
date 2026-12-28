import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/languages/language_tile.dart';

class LanguageGrid extends StatelessWidget {
  final List<SpokenLanguage> languages;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage> onSelected;

  const LanguageGrid({
    super.key,
    required this.languages,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: languages.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 24 + MediaQuery.textScalerOf(context).scale(52),
      ),
      itemBuilder: (_, index) => LanguageTile(
        language: languages[index],
        isSelected: languages[index] == selected,
        onTap: () => onSelected(languages[index]),
      ),
    );
  }
}
