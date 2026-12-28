import 'package:material_ui/material_ui.dart';

class RoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;

  const RoundButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 76,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton.filled(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: size / 2,
      style: IconButton.styleFrom(
        fixedSize: Size.square(size),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        disabledBackgroundColor: colors.primary.withValues(alpha: 0.4),
      ),
      icon: Icon(icon),
    );
  }
}
