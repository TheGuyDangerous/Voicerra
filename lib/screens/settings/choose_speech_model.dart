import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/split/show_panel.dart';
import 'package:voicerra/widgets/settings/speech/speech_model_row.dart';
import 'package:voicerra/widgets/settings/speech/speech_model_sheet.dart';

Future<void> chooseSpeechModel(
  BuildContext context, {
  required VoidCallback onLanguage,
}) async {
  final settings = SpeechSettings.instance;
  final choice = await showPanel<SpeechChoice>(
    context,
    const SpeechModelSheet(),
    entry: SpeechModelRow.entry,
  );
  if (choice == null || choice == settings.choice) return;
  await settings.chooseModel(choice);
  if (context.mounted && settings.needsLanguage) onLanguage();
}
