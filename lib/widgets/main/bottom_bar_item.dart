import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';

class BottomBarItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomBarItem({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCalm = LookScope.of(context).look == Look.calm;
    final selectedColor = isCalm && !LiquidGlass.isAvailable
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface;

    return Semantics(
      label: label,
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 150),
          padding: EdgeInsets.only(top: isSelected ? 3 : 0),
          child: Icon(
            icon,
            size: 33,
            color: isSelected ? selectedColor : theme.colorScheme.outline,
          ),
        ),
      ),
    );
  }
}
