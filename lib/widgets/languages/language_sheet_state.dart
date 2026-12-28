import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/languages/language_grid.dart';
import 'package:voicerra/widgets/languages/language_list.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class LanguageSheetState extends State<LanguageSheet> {
  String _search = '';

  void _choose(SpokenLanguage language) => Navigator.pop(context, language);

  @override
  Widget build(BuildContext context) {
    final languages = [
      anyLanguage,
      ...spokenLanguages,
    ].where((language) => language.matches(_search)).toList();

    return AppSheet(
      title: 'You speak',
      subtitle: 'It finds the language by itself, or you choose one.',
      children: [
        SearchField(
          hint: 'Search a language',
          onChanged: (text) => setState(() => _search = text),
        ),
        const SizedBox(height: 12),
        ByLook(
          calm: LanguageList(
            languages: languages,
            selected: widget.selected,
            onSelected: _choose,
          ),
          studio: LanguageGrid(
            languages: languages,
            selected: widget.selected,
            onSelected: _choose,
          ),
        ),
      ],
    );
  }
}
