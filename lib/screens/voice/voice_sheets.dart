import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/reading_languages.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/voice/source_texts.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
import 'package:voicerra/widgets/voice/made_sheet.dart';
import 'package:voicerra/widgets/voice/source_sheet.dart';

Future<void> chooseTextLanguage(
  BuildContext context,
  VoiceController controller,
) async {
  final language = await showAppSheet<SpokenLanguage>(
    context,
    LanguageSheet(
      title: 'Language of the text',
      subtitle: 'It is found by itself. Change it when it is wrong.',
      languages: readingLanguages,
      selected: readingLanguage(controller.language),
    ),
  );
  if (language == null) return;
  controller.chooseLanguage(language.shortCode.toLowerCase());
}

Future<void> takeText(BuildContext context, VoiceController controller) async {
  final sources = await sourceTexts();
  if (!context.mounted) return;
  final source = await showAppSheet<SourceText>(
    context,
    SourceSheet(sources: sources),
  );
  if (source != null) controller.take(source);
}

Future<MadeAudio?> pickMadeAudio(BuildContext context, List<MadeAudio> made) =>
    showAppSheet<MadeAudio>(context, MadeSheet(made: made));
