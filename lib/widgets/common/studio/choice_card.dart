import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class ChoiceCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Widget child;

  const ChoiceCard({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      child: StudioCard(
        color: isSelected
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        onTap: onTap,
        child: child,
      ),
    );
  }
}
