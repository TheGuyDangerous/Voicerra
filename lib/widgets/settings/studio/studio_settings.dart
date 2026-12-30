import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/settings/brightness_button.dart';
import 'package:voicerra/widgets/settings/notes_lock_row.dart';
import 'package:voicerra/widgets/settings/speech/speech_model_row.dart';
import 'package:voicerra/widgets/settings/studio/about_list.dart';
import 'package:voicerra/widgets/settings/studio/model_stage.dart';
import 'package:voicerra/widgets/settings/studio/settings_desk.dart';

class StudioSettings extends StatelessWidget {
  final SettingsController controller;
  final VoidCallback onLook;
  final ValueChanged<PhoneModel> onModel;
  final VoidCallback onSpeechModel;
  final VoidCallback onLanguage;
  final VoidCallback onContributors;
  final VoidCallback onLicences;

  const StudioSettings({
    super.key,
    required this.controller,
    required this.onLook,
    required this.onModel,
    required this.onSpeechModel,
    required this.onLanguage,
    required this.onContributors,
    required this.onLicences,
  });

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Settings',
      button: const BrightnessButton(),
      children: [
        ModelStage(controller: controller, onModel: onModel),
        SettingsDesk(
          onLook: onLook,
          onLanguage: onLanguage,
          onContributors: onContributors,
        ),
        SpeechModelRow(onTap: onSpeechModel),
        const NotesLockRow(),
        AboutList(version: controller.version, onLicences: onLicences),
      ],
    );
  }
}
