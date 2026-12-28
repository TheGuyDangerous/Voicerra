import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class StageCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const StageCard({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      color: theme.colorScheme.primaryContainer,
      padding: const EdgeInsets.all(20),
      onTap: onTap,
      child: child,
    );
  }
}
