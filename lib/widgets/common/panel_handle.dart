import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/bar_indicator.dart';

class PanelHandle extends StatelessWidget {
  final bool isOpen;
  final VoidCallback onTap;

  const PanelHandle({super.key, required this.isOpen, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            const BarIndicator(),
            Text(
              isOpen ? 'Swipe down to close' : 'Swipe Up for more',
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
