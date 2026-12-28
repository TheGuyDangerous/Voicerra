import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/button_box.dart';

class InstalledModel extends StatelessWidget {
  final VoidCallback onDelete;

  const InstalledModel({super.key, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ButtonBox(
      child: OutlinedButton(
        onPressed: onDelete,
        child: const Text('Delete from this device'),
      ),
    );
  }
}
