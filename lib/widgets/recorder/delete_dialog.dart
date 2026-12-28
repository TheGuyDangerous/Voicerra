import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/glass/glass_alert_action.dart';
import 'package:voicerra/widgets/common/glass/show_glass_alert.dart';

Future<bool> confirmDelete(BuildContext context) async {
  final isConfirmed = await showGlassAlert<bool>(
    context: context,
    title: 'Are you sure bro ?',
    actions: const [
      GlassAlertAction(value: false, title: 'No', isCancel: true),
      GlassAlertAction(value: true, title: 'Yes', isDestructive: true),
    ],
    fallback: (_) => const DeleteDialog(),
  );
  return isConfirmed ?? false;
}

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text('Are you sure bro ?', textAlign: TextAlign.center),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('No'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Yes'),
        ),
      ],
    );
  }
}
