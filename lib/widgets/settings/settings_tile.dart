import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';

class SettingsTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 25),
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: brandMint,
        foregroundColor: brandGreen,
        child: icon,
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
