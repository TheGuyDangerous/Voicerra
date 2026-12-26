import 'package:material_ui/material_ui.dart';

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
            size: 35,
            color: isSelected
                ? theme.colorScheme.onErrorContainer
                : theme.colorScheme.inversePrimary,
          ),
        ),
      ),
    );
  }
}
