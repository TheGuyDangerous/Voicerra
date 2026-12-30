import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/ready_voice_model.dart';
import 'package:voicerra/services/models/translation_model.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/welcome/welcome_page.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PhoneModel> models = [
      SpeechSettings.instance.modelFor(),
      if (TranslationSupport.isAvailable) translationModel,
      readyVoiceModel,
    ];

    return WelcomePage(
      title: 'It stays\nwith you',
      text:
          'Voicerra sends your words and recordings to no one. '
          'Only the backup of your device may copy them. '
          'Voicerra asks before every download:',
      children: [
        for (final model in models)
          ItemRow(
            icon: model.icon,
            title: model.shortUse,
            subtitle: '${formatFileSize(model.bytes)}, once',
          ),
      ],
    );
  }
}
