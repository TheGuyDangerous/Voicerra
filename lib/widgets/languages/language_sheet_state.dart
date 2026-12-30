import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/calm/pick_row.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
import 'package:voicerra/widgets/languages/language_tiles.dart';

class LanguageSheetState extends State<LanguageSheet> {
  String _search = '';

  void _choose(SpokenLanguage language) {
    final onSelected = widget.onSelected;
    if (onSelected == null) return Navigator.pop(context, language);
    onSelected(language);
  }

  List<SpokenLanguage> _matching(List<SpokenLanguage> languages) =>
      languages.where((language) => language.matches(_search)).toList();

  @override
  Widget build(BuildContext context) {
    final isCalm = LookScope.of(context).look == Look.calm;
    final found = [
      (null, _matching(widget.languages)),
      for (final group in widget.groups.entries)
        (group.key, _matching(group.value)),
    ];

    return AppSheet(
      title: widget.title,
      subtitle: widget.subtitle,
      children: [
        SearchField(
          hint: 'Search a language',
          onChanged: (text) => setState(() => _search = text),
        ),
        const SizedBox(height: 12),
        for (final (title, languages) in found)
          if (languages.isNotEmpty) ...[
            if (title != null) SectionTitle(text: title),
            if (isCalm)
              for (final language in languages)
                PickRow(
                  title: language.name,
                  detail: language.ownName,
                  isPicked: language == widget.selected,
                  onTap: () => _choose(language),
                )
            else
              for (int first = 0; first < languages.length; first += 2)
                LanguageTiles(
                  languages: languages.skip(first).take(2).toList(),
                  selected: widget.selected,
                  onSelected: _choose,
                ),
          ],
      ],
    );
  }
}
