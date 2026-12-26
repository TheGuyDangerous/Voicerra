import 'package:material_ui/material_ui.dart';

class CloudKeyActions extends StatelessWidget {
  final VoidCallback onImport;
  final VoidCallback onSave;

  const CloudKeyActions({
    super.key,
    required this.onImport,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onImport,
            icon: const Icon(Icons.file_open_outlined),
            label: const Text('Import'),
          ),
        ),
        Expanded(
          child: FilledButton(onPressed: onSave, child: const Text('Save key')),
        ),
      ],
    );
  }
}
