import 'package:material_ui/material_ui.dart';

class SwipeBack extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isLeft;

  const SwipeBack({
    super.key,
    required this.icon,
    required this.label,
    required this.isLeft,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Container(
      alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          spacing: 4,
          children: [
            Icon(icon, size: 22, color: color),
            Text(
              label,
              style: theme.textTheme.titleSmall?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
