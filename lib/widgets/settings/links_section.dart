import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/settings/link_tile.dart';
import 'package:voicerra/widgets/settings/settings_heading.dart';

class LinksSection extends StatelessWidget {
  const LinksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsHeading(text: 'Links'),
        LinkTile(
          icon: FaIcon(FontAwesomeIcons.linkedin),
          title: 'LinkedIn Profile',
          subtitle: 'Latest news about the dev',
          url: 'https://www.linkedin.com/in/sannidhyadubey',
        ),
        LinkTile(
          icon: FaIcon(FontAwesomeIcons.github),
          title: 'Github',
          subtitle: 'Check out our source code',
          url: 'https://github.com/TheGuyDangerous/Voicerra',
        ),
        LinkTile(
          icon: FaIcon(FontAwesomeIcons.bug),
          title: 'Report Bug',
          subtitle: 'Found a bug? Report here.',
          url: 'https://github.com/TheGuyDangerous/Voicerra/issues/new',
        ),
        LinkTile(
          icon: FaIcon(FontAwesomeIcons.circleDollarToSlot),
          title: 'Donate us!',
          subtitle: 'using PayPal',
          url: 'https://paypal.me/GuyDangerous',
        ),
      ],
    );
  }
}
