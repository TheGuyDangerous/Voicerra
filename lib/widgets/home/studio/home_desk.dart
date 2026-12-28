import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/studio/half_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/home/studio/language_card.dart';

class HomeDesk extends StatelessWidget {
  final SpokenLanguage language;
  final VoidCallback onLanguage;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const HomeDesk({
    super.key,
    required this.language,
    required this.onLanguage,
    required this.onOpenFile,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    return TwinRow(
      left: LanguageCard(language: language, onTap: onLanguage),
      right: Column(
        spacing: 12,
        children: [
          Expanded(
            child: HalfCard(
              leading: const IconDisc(icon: Iconsax.folder_open_copy),
              title: 'Open file',
              subtitle: 'Audio to text',
              onTap: onOpenFile,
            ),
          ),
          Expanded(
            child: HalfCard(
              leading: const IconDisc(icon: Iconsax.translate_copy),
              title: 'Translate',
              subtitle: 'Into English',
              onTap: onTranslate,
            ),
          ),
        ],
      ),
    );
  }
}
