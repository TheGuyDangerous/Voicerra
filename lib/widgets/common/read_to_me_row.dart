import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class ReadToMeRow extends StatelessWidget {
  final VoidCallback onTap;
  final bool isOnSheet;

  const ReadToMeRow({super.key, required this.onTap, this.isOnSheet = false});

  @override
  Widget build(BuildContext context) {
    return ItemRow(
      icon: Iconsax.sound_copy,
      title: 'Read it to me',
      subtitle: 'Aloud, in a voice you like',
      isOnSheet: isOnSheet,
      onTap: onTap,
    );
  }
}
