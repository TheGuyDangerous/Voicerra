import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class WordCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const WordCard({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      color: theme.colorScheme.surfaceContainerHighest,
      onTap: onTap,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          spacing: 10,
          children: [
            Icon(icon, size: 22, color: theme.colorScheme.onSurface),
            Text(label, style: theme.textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
