import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/message/message_action.dart';

class MessagePill extends StatelessWidget {
  final String message;
  final MessageAction? action;
  final VoidCallback onClose;

  const MessagePill({
    super.key,
    required this.message,
    required this.onClose,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final action = this.action;

    return Material(
      color: colors.surfaceContainerHighest,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(26),
        side: BorderSide(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onClose,
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: EdgeInsets.fromLTRB(16, 4, action == null ? 20 : 8, 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.info_circle_copy, size: 20, color: colors.primary),
              const SizedBox(width: 10),
              Flexible(child: Text(message, style: theme.textTheme.titleSmall)),
              if (action != null)
                TextButton(
                  onPressed: () {
                    onClose();
                    action.onPressed();
                  },
                  child: Text(action.label),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
