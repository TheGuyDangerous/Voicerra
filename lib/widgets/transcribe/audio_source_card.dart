import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';

class AudioSourceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const AudioSourceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: cardTint,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        leading: Icon(icon, size: 30, color: theme.colorScheme.onSurface),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
