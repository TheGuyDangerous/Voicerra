import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/languages/language_group.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class LanguageSheetState extends State<LanguageSheet> {
  String _search = '';

  void _choose(SpokenLanguage language) {
    final onSelected = widget.onSelected;
    if (onSelected == null) return Navigator.pop(context, language);
    onSelected(language);
  }

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: widget.title,
      subtitle: widget.subtitle,
      children: [
        SearchField(
          hint: 'Search a language',
          onChanged: (text) => setState(() => _search = text),
        ),
        const SizedBox(height: 12),
        for (final (title, languages) in [
          (null, widget.languages),
          for (final group in widget.groups.entries) (group.key, group.value),
        ])
          LanguageGroup(
            title: title,
            languages: languages
                .where((language) => language.matches(_search))
                .toList(),
            selected: widget.selected,
            onSelected: _choose,
          ),
      ],
    );
  }
}
