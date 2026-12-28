import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/calm/pick_row.dart';

class LanguageList extends StatelessWidget {
  final List<SpokenLanguage> languages;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage> onSelected;

  const LanguageList({
    super.key,
    required this.languages,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final language in languages)
          PickRow(
            title: language.name,
            detail: language.ownName,
            isPicked: language == selected,
            onTap: () => onSelected(language),
          ),
      ],
    );
  }
}
