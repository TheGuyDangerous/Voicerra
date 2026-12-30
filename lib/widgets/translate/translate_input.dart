import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_controller.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/letter_field.dart';
import 'package:voicerra/widgets/common/studio/stage_field.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/translate/translate_actions.dart';
import 'package:voicerra/widgets/translate/translate_bar.dart';

class TranslateInput extends StatelessWidget {
  final TranslateController controller;
  final TranslateActions actions;

  const TranslateInput({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bar = TranslateBar(controller: controller, onPaste: actions.onPaste);
    final button = ButtonBox(
      child: FilledButton.icon(
        onPressed: controller.isEmpty || controller.isWorking
            ? null
            : actions.onTranslate,
        icon: const Icon(Iconsax.translate_copy, size: 22),
        label: const Text('Translate'),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ByLook(
          calm: Column(
            children: [
              LetterField(controller: controller.field),
              bar,
            ],
          ),
          studio: StudioCard(
            color: colors.primaryContainer,
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 8),
            child: Column(
              children: [
                StageField(controller: controller.field),
                bar,
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        button,
      ],
    );
  }
}
