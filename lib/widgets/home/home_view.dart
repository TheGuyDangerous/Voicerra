import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/home/calm/calm_home.dart';
import 'package:voicerra/widgets/home/studio/studio_home.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class HomeView extends StatelessWidget {
  final ListeningController controller;
  final ScrollController scroll;
  final VoidCallback onListen;
  final VoidCallback onClear;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const HomeView({
    super.key,
    required this.controller,
    required this.scroll,
    required this.onListen,
    required this.onClear,
    required this.onOpenFile,
    required this.onTranslate,
  });

  Future<void> _chooseLanguage(BuildContext context) async {
    final isChanged = await chooseSpokenLanguage(context);
    if (!isChanged || !controller.isOn) return;
    controller.stop().ignore();
    await controller.start();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, SpeechSettings.instance]),
      builder: (context, _) => ByLook(
        calm: CalmHome(
          controller: controller,
          scroll: scroll,
          language: SpeechSettings.instance.value,
          onLanguage: () => _chooseLanguage(context),
          onListen: onListen,
          onClear: onClear,
          onOpenFile: onOpenFile,
          onTranslate: onTranslate,
        ),
        studio: StudioHome(
          controller: controller,
          scroll: scroll,
          language: SpeechSettings.instance.value,
          onLanguage: () => _chooseLanguage(context),
          onListen: onListen,
          onClear: onClear,
          onOpenFile: onOpenFile,
          onTranslate: onTranslate,
        ),
      ),
    );
  }
}
