import 'package:material_ui/material_ui.dart';

Future<bool> confirmDelete(BuildContext context) async {
  final isConfirmed = await showDialog<bool>(
    context: context,
    builder: (_) => const DeleteDialog(),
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
