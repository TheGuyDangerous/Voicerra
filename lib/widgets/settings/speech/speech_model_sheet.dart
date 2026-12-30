import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/models/tiny_pack.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/settings/speech/speech_choice_tile.dart';

class SpeechModelSheet extends StatelessWidget {
  const SpeechModelSheet({super.key});

  String _detailOf(SpeechChoice choice) {
    final isTiny = choice == SpeechChoice.tiny;
    final languages = isTiny ? tinyLanguages : spokenLanguages;
    final model = isTiny ? tinyPacks.first.model : speechModel;
    return '${languages.length} languages, ${formatFileSize(model.bytes)}';
  }

  @override
  Widget build(BuildContext context) {
    final selected = SpeechSettings.instance.choice;

    return AppSheet(
      title: 'Speech model',
      subtitle:
          'Nemotron finds the language by itself. Tiny ASR is small and knows '
          'Hinglish, but you choose the language first.',
      children: [
        for (final choice in SpeechChoice.values)
          ByLook(
            calm: CalmRow(
              title: choice.label,
              subtitle: _detailOf(choice),
              trailing: choice == selected
                  ? const Icon(Icons.check, semanticLabel: 'Chosen')
                  : const SizedBox.shrink(),
              onTap: () => Navigator.pop(context, choice),
            ),
            studio: SpeechChoiceTile(
              title: choice.label,
              detail: _detailOf(choice),
              isSelected: choice == selected,
              onTap: () => Navigator.pop(context, choice),
            ),
          ),
      ],
    );
  }
}
