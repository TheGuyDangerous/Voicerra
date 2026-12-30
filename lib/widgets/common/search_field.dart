import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final bool isOpen;
  final VoidCallback? onTap;

  const SearchField({
    super.key,
    required this.hint,
    this.onChanged,
    this.controller,
    this.isOpen = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final quiet = colors.onSurfaceVariant;
    final isCalm = LookScope.of(context).look == Look.calm;

    return TextField(
      controller: controller,
      autofocus: isOpen,
      readOnly: onTap != null,
      onTap: onTap,
      onChanged: onChanged,
      style: theme.textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: theme.textTheme.bodyLarge?.copyWith(color: quiet),
        prefixIcon: Align(
          alignment: isCalm ? Alignment.centerLeft : Alignment.center,
          widthFactor: 1,
          child: Icon(Iconsax.search_normal_1_copy, size: 22, color: quiet),
        ),
        prefixIconConstraints: BoxConstraints(
          minWidth: isCalm ? 40 : 52,
          minHeight: 48,
        ),
        filled: !isCalm,
        fillColor: colors.surfaceContainerHighest,
        enabledBorder: isCalm
            ? UnderlineInputBorder(
                borderSide: BorderSide(color: colors.outlineVariant),
              )
            : _box(BorderSide.none),
        focusedBorder: isCalm
            ? UnderlineInputBorder(
                borderSide: BorderSide(color: colors.primary),
              )
            : _box(BorderSide(color: colors.primary)),
      ),
    );
  }

  OutlineInputBorder _box(BorderSide side) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: side,
    );
  }
}
