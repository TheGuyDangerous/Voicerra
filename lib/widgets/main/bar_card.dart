import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class BarCard extends StatelessWidget {
  final Widget child;

  const BarCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isStudio = LookScope.of(context).look == Look.studio;

    return Material(
      elevation: 6,
      color: colors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: isStudio
            ? BorderSide(color: colors.outlineVariant)
            : BorderSide.none,
      ),
      child: child,
    );
  }
}
