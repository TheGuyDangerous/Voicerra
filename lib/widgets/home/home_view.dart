import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/main/show_tab.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/all_texts_screen.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/texts/use_row.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/home_columns.dart';
import 'package:voicerra/widgets/home/home_texts.dart';
import 'package:voicerra/widgets/languages/choose_spoken_language.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class HomeView extends StatelessWidget {
  final ListeningController controller;
  final FileController files;
  final LiveTranslation translation;
  final ScrollController scroll;
  final ModelDownloads? downloads;
  final VoidCallback onListen;
  final ValueChanged<BuildContext> onOpenFile;

  const HomeView({
    super.key,
    required this.controller,
    required this.files,
    required this.translation,
    required this.scroll,
    required this.downloads,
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
    if (!await chooseSpokenLanguage(context, downloads)) return;
    if (controller.isOn) await controller.restart();
  }

  HomeActions _actions(BuildContext context) {
    return HomeActions(
      onListen: onListen,
      onOpenFile: () => onOpenFile(context),
      onLanguage: () => _chooseLanguage(context),
      onReadingLanguage: TranslationSupport.isAvailable
          ? () => chooseLiveLanguage(context, translation)
          : null,
      onReadAloud: () => showTab(context, 'Voice'),
      onJob: (job) => openText(context, job.writer.text, translation, job: job),
      onAllTexts: () => openAllTexts(context, translation, onOpenFile),
      onSearch: () =>
          openAllTexts(context, translation, onOpenFile, isSearch: true),
      row: rowActions(context, translation),
    );
  }

  @override
  Widget build(BuildContext context) {
    final actions = _actions(context);

    return ListenableBuilder(
      listenable: _changes,
      builder: (context, _) => HomeColumns(
        controller: controller,
        translation: translation,
        texts: HomeTexts.of(controller, files, RecordingTexts.instance.job),
        scroll: scroll,
        actions: actions,
      ),
    );
  }
}
