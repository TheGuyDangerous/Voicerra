import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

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
    final isPhone = WindowLayout.of(context) == WindowLayout.phone;
    final canChange = onTap != null;
    final style = this.style ?? theme.textTheme.displayMedium!;
    final color = canChange ? colors.primary : colors.outline;

    return Semantics(
      button: canChange,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          alignment: Alignment.centerLeft,
          constraints: BoxConstraints(
            minHeight: canChange && !isPhone ? 48 : 0,
          ),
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
