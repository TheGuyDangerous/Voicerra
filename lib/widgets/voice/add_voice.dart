import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';

class AddVoice extends StatelessWidget {
  final VoidCallback onTap;

  const AddVoice({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: Column(
        children: [
          const Divider(height: 17),
          CalmRow(
            icon: Iconsax.microphone_2_copy,
            title: 'Make a voice of your own',
            subtitle: 'Read a short text aloud',
            onTap: onTap,
          ),
        ],
      ),
      studio: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ButtonBox(
          child: FilledButton.icon(
            onPressed: onTap,
            icon: const Icon(Iconsax.user_add_copy, size: 22),
            label: const Text('Add your voice'),
          ),
        ),
      ),
    );
  }
}
