import 'package:material_ui/material_ui.dart';

class PickRow extends StatelessWidget {
  final String title;
  final String detail;
  final bool isPicked;
  final VoidCallback onTap;

  const PickRow({
    super.key,
    required this.title,
    required this.detail,
    required this.isPicked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      selected: isPicked,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 24 + MediaQuery.textScalerOf(context).scale(28),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: isPicked ? colors.primary : null,
                  ),
                ),
              ),
              Text(detail, style: theme.textTheme.bodyMedium),
              if (isPicked) ...[
                const SizedBox(width: 12),
                Icon(Icons.check, size: 22, color: colors.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
