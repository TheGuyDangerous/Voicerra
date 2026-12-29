import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/settings/about_links.dart';

class CalmAbout extends StatelessWidget {
  final String version;
  final VoidCallback onContributors;
  final VoidCallback onLicences;

  const CalmAbout({
    super.key,
    required this.version,
    required this.onContributors,
    required this.onLicences,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(text: 'About', detail: 'Version $version'),
        ChosenRow(
          entry: 'people',
          child: ItemRow(
            icon: Iconsax.people_copy,
            title: 'Contributors',
            subtitle: 'The people behind Voicerra',
            onTap: onContributors,
          ),
        ),
        ItemRow(
          icon: Iconsax.code_copy,
          title: 'Source code',
          subtitle: 'Open to everyone on GitHub',
          onTap: () => openLink(context, sourceUrl),
        ),
        ChosenRow(
          entry: 'licences',
          child: ItemRow(
            icon: Iconsax.book_1_copy,
            title: 'Licences',
            subtitle: 'GPL-3.0, models and packages',
            onTap: onLicences,
          ),
        ),
        ItemRow(
          icon: Iconsax.message_question_copy,
          title: 'Report a bug',
          subtitle: 'Found one? Tell us on GitHub',
          onTap: () => openLink(context, bugUrl),
        ),
        ItemRow(
          icon: Iconsax.heart_copy,
          title: 'Donate',
          subtitle: 'With PayPal',
          onTap: () => openLink(context, donateUrl),
        ),
      ],
    );
  }
}
