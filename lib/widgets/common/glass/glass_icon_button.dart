import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/native_look.dart';
import 'package:voicerra/widgets/common/glass/native_part.dart';

class GlassIconButton extends StatelessWidget {
  static const String back = 'chevron.backward';

  final IconData? icon;
  final String? symbol;
  final String label;
  final VoidCallback onPressed;
  final bool isProminent;
  final double size;
  final Widget fallback;

  const GlassIconButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.fallback,
    this.icon,
    this.symbol,
    this.isProminent = false,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    if (!LiquidGlass.isAvailable) return fallback;
    final colors = Theme.of(context).colorScheme;
    final color = isProminent ? colors.onPrimary : colors.onSurface;

    return SizedBox.square(
      dimension: size,
      child: NativePart(
        type: 'button',
        look: {
          'icon': icon == null ? null : iconLook(icon!),
          'symbol': symbol,
          'size': size * 0.54,
          'label': label,
          'isProminent': isProminent,
          'color': color.toARGB32(),
        },
        onChanged: (_) => onPressed(),
      ),
    );
  }
}
