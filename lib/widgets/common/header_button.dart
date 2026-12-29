import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/glass_icon_button.dart';

class HeaderButton extends StatelessWidget {
  static double get size => LiquidGlass.isAvailable ? 52 : 62;

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isMainAction;
  final bool isActive;

  const HeaderButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isMainAction = true,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isCalm = LookScope.of(context).look == Look.calm;
    final isFilled = isActive || (isCalm && isMainAction);

    return GlassIconButton(
      icon: icon,
      label: tooltip,
      isProminent: isActive,
      size: size,
      onPressed: onTap,
      fallback: Tooltip(
        message: tooltip,
        child: Material(
          color: isFilled ? colors.primary : colors.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isFilled
                ? BorderSide.none
                : BorderSide(color: colors.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox.square(
              dimension: size,
              child: Icon(
                icon,
                size: icon == Icons.stop_rounded ? 44 : 34,
                color: isFilled ? colors.onPrimary : colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
