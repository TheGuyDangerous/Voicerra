import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/main/show_tab.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/all_texts_screen.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/home/calm/calm_home.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/studio/studio_home.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class HomeView extends StatelessWidget {
  final ListeningController controller;
  final FileController files;
  final LiveTranslation translation;
  final ScrollController scroll;
  final VoidCallback onListen;
  final VoidCallback onOpenFile;

  const HomeView({
    super.key,
    required this.controller,
    required this.files,
    required this.translation,
    required this.scroll,
    required this.onListen,
    required this.onOpenFile,
  });

  Listenable get _changes => Listenable.merge([
    controller,
    controller.library,
    files,
    SpeechSettings.instance,
    translation,
    RecordingTexts.instance,
  ]);

  Future<void> _chooseLanguage(BuildContext context) async {
    if (!await chooseSpokenLanguage(context)) return;
    if (controller.isOn) await controller.restart();
  }

  HomeActions _actions(BuildContext context) {
    return HomeActions(
      onListen: onListen,
      onOpenFile: onOpenFile,
      onLanguage: () => _chooseLanguage(context),
      onReadingLanguage: TranslationSupport.isAvailable
          ? () => chooseLiveLanguage(context, translation)
          : null,
      onReadAloud: () => showTab(context, 'Voice'),
      onText: (text) => openText(context, text, translation),
      onJob: (job) => openText(context, job.writer.text, translation, job: job),
      onAllTexts: () => openAllTexts(context, translation, onOpenFile),
    );
  }

  @override
  Widget build(BuildContext context) {
    final actions = _actions(context);

    return ListenableBuilder(
      listenable: _changes,
      builder: (context, _) {
        final recorded = RecordingTexts.instance.job;
        final job = files.isBusy ? files.job : recorded;
        final hidden = {job?.writer.id, recorded?.writer.id};
        final texts = controller.library.texts.toList()
          ..removeWhere((text) => hidden.contains(text.id));
        return ByLook(
          calm: CalmHome(
            controller: controller,
            language: SpeechSettings.instance.value,
            translation: translation,
            texts: texts,
            job: job,
            scroll: scroll,
            actions: actions,
          ),
          studio: StudioHome(
            controller: controller,
            language: SpeechSettings.instance.value,
            translation: translation,
            texts: texts,
            job: job,
            scroll: scroll,
            actions: actions,
          ),
        );
      },
    );
  }
}
