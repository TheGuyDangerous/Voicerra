import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';

Future<String?> showLanguageSheet(BuildContext context, String selected) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (_) => LanguageSheet(selected: selected),
  );
}

class LanguageSheet extends StatelessWidget {
  final String selected;

  const LanguageSheet({super.key, required this.selected});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final language in spokenLanguages.entries)
            ListTile(
              title: Text(language.value),
              selected: language.key == selected,
              trailing: language.key == selected
                  ? const Icon(Icons.check)
                  : null,
              onTap: () => Navigator.pop(context, language.key),
            ),
        ],
      ),
    );
  }
}
