import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_controller.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/widgets/common/calm/empty_words.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/texts/translation_progress.dart';
import 'package:voicerra/widgets/translate/translate_actions.dart';
import 'package:voicerra/widgets/translate/translate_input.dart';
import 'package:voicerra/widgets/translate/translate_into.dart';
import 'package:voicerra/widgets/translate/translated_words.dart';

class TranslateView extends StatelessWidget {
  final TranslateController controller;
  final TranslateActions actions;

  const TranslateView({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final translation = controller.translation;
        final isWorking = controller.isWorking;
        final canTranslate = TranslationSupport.isAvailable;

        return PageFrame(
          title: 'Translate',
          button: HeaderButton(
            icon: isWorking ? Icons.stop_rounded : Iconsax.translate_copy,
            tooltip: isWorking ? 'Stop' : 'Translate the text',
            onTap: isWorking ? actions.onStop : actions.onTranslate,
          ),
          children: [
            if (!canTranslate)
              const EmptyWords(
                title: 'Not here',
                text: 'This device cannot translate offline.',
              ),
            if (canTranslate) ...[
              TranslateInto(
                language: controller.language,
                onTap: actions.onLanguage,
              ),
              TranslateInput(controller: controller, actions: actions),
              if (controller.translated.isNotEmpty)
                TranslatedWords(text: controller.translated, actions: actions),
              if (translation != null && !translation.isComplete)
                TranslationProgress(
                  translation: translation,
                  onGoOn: actions.onTranslate,
                ),
            ],
          ],
        );
      },
    );
  }
}
