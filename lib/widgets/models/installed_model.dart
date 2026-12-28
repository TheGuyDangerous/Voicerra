import 'package:material_ui/material_ui.dart';

class InstalledModel extends StatelessWidget {
  final VoidCallback onDelete;

  const InstalledModel({super.key, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onDelete,
      child: const Text('Delete from this phone'),
    );
  }
}
