import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';
import 'package:voicerra/widgets/settings/studio/look_card.dart';

class SettingsDesk extends StatelessWidget {
  final VoidCallback onLook;
  final VoidCallback onLanguage;
  final VoidCallback onContributors;

  const SettingsDesk({
    super.key,
    required this.onLook,
    required this.onLanguage,
    required this.onContributors,
  });

  @override
  Widget build(BuildContext context) {
    final language = SpeechSettings.instance.value;

    return TwinRow(
      left: LookCard(onTap: onLook),
      right: Column(
        spacing: 12,
        children: [
          Expanded(
            child: LineCard(
              leading: LanguageDisc(language: language),
              title: language.name,
              subtitle: 'You speak',
              onTap: onLanguage,
            ),
          ),
          Expanded(
            child: LineCard(
              leading: const IconDisc(icon: Iconsax.people_copy),
              title: 'People',
              subtitle: 'Who made it',
              onTap: onContributors,
            ),
          ),
        ],
      ),
    );
  }
}
