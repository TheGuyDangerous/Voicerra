import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/settings/brightness_button.dart';
import 'package:voicerra/widgets/settings/calm/calm_about.dart';
import 'package:voicerra/widgets/settings/calm/calm_models.dart';
import 'package:voicerra/widgets/settings/look_name.dart';
import 'package:voicerra/widgets/settings/notes_lock_row.dart';

class CalmSettings extends StatelessWidget {
  final SettingsController controller;
  final VoidCallback onLook;
  final ValueChanged<PhoneModel> onModel;
  final VoidCallback onSpeechModel;
  final VoidCallback onLanguage;
  final VoidCallback onContributors;
  final VoidCallback onLicences;

  const CalmSettings({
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
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final look = LookScope.of(context).look;

    return PageFrame(
      title: 'Settings',
      button: const BrightnessButton(),
      children: [
        ChosenRow(
          entry: 'look',
          isFirst: true,
          child: Column(
            children: [
              if (isWide) const SizedBox(height: 8),
              const SentenceLine(text: 'Look'),
              SentenceLine(text: look.label, onTap: onLook),
              SentenceLine(text: lookName(context), onTap: onLook),
              if (isWide) const SizedBox(height: 8),
            ],
          ),
        ),
        CalmModels(
          controller: controller,
          onModel: onModel,
          onSpeechModel: onSpeechModel,
          onLanguage: onLanguage,
        ),
        const SectionTitle(text: 'Notes'),
        const NotesLockRow(),
        CalmAbout(
          version: controller.version,
          onContributors: onContributors,
          onLicences: onLicences,
        ),
      ],
    );
  }
}
