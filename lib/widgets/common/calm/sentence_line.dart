import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class SentenceLine extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final TextStyle? style;
  final IconData icon;

  const SentenceLine({
    super.key,
    required this.text,
    this.onTap,
    this.style,
    this.icon = Iconsax.arrow_down_1_copy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final canChange = onTap != null;
    final style = this.style ?? theme.textTheme.displayMedium!;
    final color = canChange ? colors.primary : colors.outline;

    return Semantics(
      button: canChange,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(text, style: style.copyWith(color: color)),
                if (canChange)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(
                      icon,
                      size: style.fontSize! * 0.45,
                      color: color,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
