import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';

class HeaderBox extends StatelessWidget {
  final Widget child;

  const HeaderBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 62,
      width: 62,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: headerBorder),
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.onSecondary,
      ),
      child: child,
    );
  }
}
