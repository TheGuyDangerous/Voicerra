import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/languages/language_grid.dart';
import 'package:voicerra/widgets/languages/language_list.dart';

class LanguageGroup extends StatelessWidget {
  final String? title;
  final List<SpokenLanguage> languages;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage> onSelected;

  const LanguageGroup({
    super.key,
    required this.title,
    required this.languages,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (languages.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) SectionTitle(text: title!),
        ByLook(
          calm: LanguageList(
            languages: languages,
            selected: selected,
            onSelected: onSelected,
          ),
          studio: LanguageGrid(
            languages: languages,
            selected: selected,
            onSelected: onSelected,
          ),
        ),
      ],
    );
  }
}
