import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/settings/link_tile.dart';
import 'package:voicerra/widgets/settings/settings_heading.dart';
import 'package:voicerra/widgets/settings/settings_tile.dart';

class ContributorsSection extends StatelessWidget {
  const ContributorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsHeading(text: 'Contributors'),
        LinkTile(
          icon: Icon(Iconsax.user_copy),
          title: 'Sannidhya Dubey',
          subtitle: 'Lead Dev & App Design',
          url: 'https://www.linkedin.com/in/sannidhyadubey',
        ),
        LinkTile(
          icon: Icon(Iconsax.user_copy),
          title: 'Bishal Roy',
          subtitle: 'Lead Designer',
          url: 'https://www.linkedin.com/in/roy15',
        ),
        LinkTile(
          icon: Icon(Iconsax.user_copy),
          title: 'Sneha Soni',
          subtitle: 'Lead Design and Documentation',
          url: 'https://www.linkedin.com/in/sneha-soni-918224236',
        ),
        SettingsTile(
          icon: Icon(Iconsax.user_copy),
          title: 'Abhidha Dixit',
          subtitle: 'Lead Design and Documentation',
        ),
      ],
    );
  }
}
