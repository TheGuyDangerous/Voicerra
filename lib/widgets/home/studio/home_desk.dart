import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/studio/half_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/studio/language_card.dart';

class HomeDesk extends StatelessWidget {
  final SpokenLanguage language;
  final LiveTranslation translation;
  final HomeActions actions;

  const HomeDesk({
    super.key,
    required this.language,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return TwinRow(
      left: LanguageCard(
        language: language,
        translation: translation,
        actions: actions,
      ),
      right: Column(
        spacing: 12,
        children: [
          Expanded(
            child: HalfCard(
              leading: const IconDisc(icon: Iconsax.folder_open_copy),
              title: 'Open file',
              subtitle: 'Audio to text',
              onTap: actions.onOpenFile,
            ),
          ),
          Expanded(
            child: HalfCard(
              leading: const IconDisc(icon: Iconsax.sound_copy),
              title: 'Read aloud',
              subtitle: 'Text to audio',
              onTap: actions.onReadAloud,
            ),
          ),
        ],
      ),
    );
  }
}
