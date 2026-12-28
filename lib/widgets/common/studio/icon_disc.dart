import 'package:material_ui/material_ui.dart';

class IconDisc extends StatelessWidget {
  final IconData icon;
  final bool isBright;

  const IconDisc({super.key, required this.icon, this.isBright = false});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return CircleAvatar(
      radius: 20,
      backgroundColor: isBright
          ? colors.onPrimaryContainer
          : colors.primaryContainer,
      foregroundColor: isBright
          ? colors.primaryContainer
          : colors.onPrimaryContainer,
      child: Icon(icon, size: 20),
    );
  }
}
