import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/languages/language_sheet_state.dart';

class LanguageSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<SpokenLanguage> languages;
  final Map<String, List<SpokenLanguage>> groups;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage>? onSelected;

  const LanguageSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.languages,
    required this.selected,
    this.groups = const {},
    this.onSelected,
  });

  @override
  State<LanguageSheet> createState() => LanguageSheetState();
}
