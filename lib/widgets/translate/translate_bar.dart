import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_controller.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';

class TranslateBar extends StatelessWidget {
  final TranslateController controller;
  final VoidCallback onPaste;

  const TranslateBar({
    super.key,
    required this.controller,
    required this.onPaste,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isStudio = LookScope.of(context).look == Look.studio;
    final color = isStudio ? theme.colorScheme.onPrimaryContainer : null;
    final isEmpty = controller.isEmpty;

    return Row(
      children: [
        Expanded(
          child: Text(
            'It stays on this device.',
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
        ),
        IconButton(
          onPressed: isEmpty ? onPaste : controller.field.clear,
          tooltip: isEmpty ? 'Paste' : 'Clear text',
          color: color,
          icon: Icon(isEmpty ? Iconsax.clipboard_text_copy : Icons.close),
        ),
      ],
    );
  }
}
