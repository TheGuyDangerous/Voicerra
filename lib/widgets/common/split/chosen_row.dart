import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class ChosenRow extends StatelessWidget {
  final Object entry;
  final Widget child;

  const ChosenRow({super.key, required this.entry, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final isCalm = LookScope.of(context).look == Look.calm;
    final chosen = ListRoute.of(context)?.chosen;

    return ListenableBuilder(
      listenable: chosen ?? kAlwaysDismissedAnimation,
      builder: (context, row) {
        final isChosen = isWide && chosen?.value?.$2 == entry;
        final mark = BoxDecoration(
          color: isCalm ? colors.surfaceContainerHigh : null,
          border: isCalm ? null : Border.all(color: colors.primary, width: 2),
          borderRadius: BorderRadius.circular(isCalm ? 16 : 20),
        );
        return Semantics(
          selected: isChosen,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                left: isCalm ? -14 : -3,
                right: isCalm ? -14 : -3,
                top: isCalm ? 0 : -3,
                bottom: isCalm ? 0 : -3,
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
