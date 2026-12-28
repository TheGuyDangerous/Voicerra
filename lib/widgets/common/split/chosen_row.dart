import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class ChosenRow extends StatelessWidget {
  final Object entry;
  final bool isFirst;
  final double? cardInset;
  final Widget child;

  const ChosenRow({
    super.key,
    required this.entry,
    required this.child,
    this.isFirst = false,
    this.cardInset,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final isCalm = LookScope.of(context).look == Look.calm;
    final chosen = ListRoute.of(context)?.chosen;

    return ListenableBuilder(
      listenable: chosen ?? kAlwaysDismissedAnimation,
      builder: (context, row) {
        final open = chosen?.value;
        final isChosen = isWide && (open == null ? isFirst : open.$2 == entry);
        final isInCard = cardInset != null;
        final isRing = !isCalm && !isInCard;
        final double side = cardInset ?? (isCalm ? -14 : -3);
        final double edge = isRing ? -3 : 0;
        final mark = BoxDecoration(
          color: isInCard
              ? colors.onSurface.withValues(alpha: 0.12)
              : (isCalm ? colors.surfaceContainerHigh : null),
          border: isRing ? Border.all(color: colors.primary, width: 2) : null,
          borderRadius: BorderRadius.circular(isRing ? 20 : 16),
        );
        return Semantics(
          selected: isChosen,
          child: Stack(
            clipBehavior: Clip.none,
            fit: StackFit.passthrough,
            children: [
              Positioned.fill(
                left: side,
                right: side,
                top: edge,
                bottom: edge,
                child: DecoratedBox(
                  decoration: isChosen ? mark : const BoxDecoration(),
                ),
              ),
              row!,
            ],
          ),
        );
      },
      child: child,
    );
  }
}
