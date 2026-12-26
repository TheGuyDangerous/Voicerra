import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/settings/settings_tile.dart';

class LinkTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  final String url;

  const LinkTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: () => openLink(context, url),
    );
  }
}
