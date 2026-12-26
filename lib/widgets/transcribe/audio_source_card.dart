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
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            spacing: 16,
            children: [
              Icon(icon, size: 30, color: theme.colorScheme.onSurface),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
