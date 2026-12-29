import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/settings/about_links.dart';
import 'package:voicerra/widgets/settings/studio/about_tile.dart';

class AboutList extends StatelessWidget {
  final String version;
  final VoidCallback onLicences;

  const AboutList({super.key, required this.version, required this.onLicences});

  @override
  Widget build(BuildContext context) {
    return StudioCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          AboutTile(
            icon: Icons.info_outline_rounded,
            title: 'Version',
            detail: version,
          ),
          ChosenRow(
            entry: 'licences',
            cardInset: 10,
            child: AboutTile(
              icon: Iconsax.document_text_copy,
              title: 'Licences',
              detail: 'GPL-3.0',
              onTap: onLicences,
            ),
          ),
          AboutTile(
            icon: Iconsax.code_1_copy,
            title: 'Source code',
            detail: 'GitHub',
            onTap: () => openLink(context, sourceUrl),
          ),
          AboutTile(
            icon: Iconsax.message_question_copy,
            title: 'Report a bug',
            detail: 'GitHub',
            onTap: () => openLink(context, bugUrl),
          ),
          AboutTile(
            icon: Iconsax.heart_copy,
            title: 'Donate',
            detail: 'PayPal',
            onTap: () => openLink(context, donateUrl),
          ),
        ],
      ),
    );
  }
}
