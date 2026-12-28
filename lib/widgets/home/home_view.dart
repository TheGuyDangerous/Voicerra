import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/all_texts_screen.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/home_columns.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class HomeView extends StatelessWidget {
  final ListeningController controller;
  final FileController files;
  final ScrollController scroll;
  final VoidCallback onListen;
  final ValueChanged<BuildContext> onOpenFile;

  const HomeView({
    super.key,
    required this.controller,
    required this.files,
    required this.scroll,
    required this.onListen,
    required this.onOpenFile,
  });

  Listenable get _changes => Listenable.merge([
    controller,
    controller.library,
    files,
    SpeechSettings.instance,
    RecordingTexts.instance,
  ]);

  Future<void> _chooseLanguage(BuildContext context) async {
    final isChanged = await chooseSpokenLanguage(context);
    if (isChanged && controller.isOn) await controller.restart();
  }

  HomeActions _actions(BuildContext context) {
    final library = controller.library;
    return HomeActions(
      onListen: onListen,
      onOpenFile: () => onOpenFile(context),
      onLanguage: () => _chooseLanguage(context),
      onTranslate: () => Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const TranslateScreen())),
      onText: (text) => openText(context, text, library: library),
      onJob: (job) =>
          openText(context, job.writer.text, library: library, job: job),
      onAllTexts: () => openAllTexts(context, library, onOpenFile),
    );
  }

  @override
  Widget build(BuildContext context) {
    final library = controller.library;
    final actions = _actions(context);

    return ListenableBuilder(
      listenable: _changes,
      builder: (context, _) {
        final recorded = RecordingTexts.instance.job;
        final job = files.isBusy ? files.job : recorded;
        final hidden = {
          job?.writer.id,
          recorded?.writer.id,
          if (controller.step != ListeningStep.off) controller.writer?.id,
        };
        final texts = library.texts
            .where((text) => !hidden.contains(text.id))
            .toList();
        return HomeColumns(
          controller: controller,
          texts: texts,
          job: job,
          scroll: scroll,
          actions: actions,
        );
      },
    );
  }
}
