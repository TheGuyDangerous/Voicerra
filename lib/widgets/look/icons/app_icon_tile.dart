import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';

class AppIconTile extends StatelessWidget {
  final AppIcon icon;
  final bool isSelected;
  final VoidCallback onTap;

  const AppIconTile({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                border: Border.all(
                  width: isSelected ? 2 : 1,
                  color: isSelected ? colors.primary : colors.outlineVariant,
                ),
                borderRadius: BorderRadius.circular(17),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset(icon.picture, excludeFromSemantics: true),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              icon.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isSelected ? colors.primary : colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
