import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/glass/glass_alert_action.dart';
import 'package:voicerra/widgets/common/glass/show_glass_alert.dart';

Future<bool> confirmDelete(
  BuildContext context, {
  String question = 'Are you sure bro ?',
}) async {
  final isConfirmed = await showGlassAlert<bool>(
    context: context,
    title: question,
    actions: const [
      GlassAlertAction(value: false, title: 'No', isCancel: true),
      GlassAlertAction(value: true, title: 'Yes', isDestructive: true),
    ],
    fallback: (_) => DeleteDialog(question: question),
  );
  return isConfirmed ?? false;
}

class DeleteDialog extends StatelessWidget {
  final String question;

  const DeleteDialog({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text(question, textAlign: TextAlign.center),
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
