import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/settings/calm/model_state.dart';
import 'package:voicerra/widgets/settings/speech/speech_model_row.dart';

class CalmModels extends StatelessWidget {
  final SettingsController controller;
  final ValueChanged<PhoneModel> onModel;
  final VoidCallback onSpeechModel;
  final VoidCallback onLanguage;

  const CalmModels({
    super.key,
    required this.controller,
    required this.onModel,
    required this.onSpeechModel,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final bytes = controller.readyBytes;

    return Column(
      children: [
        SectionTitle(
          text: 'Models',
          detail: bytes == 0 ? null : '${formatFileSize(bytes)} on this device',
        ),
        for (final model in controller.models)
          ChosenRow(
            entry: model.id,
            child: CalmRow(
              icon: model.icon,
              title: model.use,
              subtitle: controller.isReady(model)
                  ? model.about
                  : 'Not on this device, ${controller.sizeOf(model)}',
              trailing: ModelState(controller: controller, model: model),
              onTap: () => onModel(model),
            ),
          ),
        SpeechModelRow(onTap: onSpeechModel),
        ChosenRow(
          entry: 'language',
          child: CalmRow(
            icon: Iconsax.global_copy,
            title: 'You speak',
            subtitle: SpeechSettings.instance.value.name,
            onTap: onLanguage,
          ),
        ),
      ],
    );
  }
}
