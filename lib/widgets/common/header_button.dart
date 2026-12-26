import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_box.dart';

class HeaderButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const HeaderButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: HeaderBox(
          child: Icon(icon, size: 36, color: theme.colorScheme.onSurface),
        ),
      ),
    );
  }
}
