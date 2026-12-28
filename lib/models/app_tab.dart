import 'package:material_ui/material_ui.dart';

class AppTab {
  final String label;
  final IconData icon;
  final IconData? glassIcon;
  final Widget page;
  final bool isLockable;

  const AppTab({
    required this.label,
    required this.icon,
    this.glassIcon,
    required this.page,
    this.isLockable = false,
  });
}
