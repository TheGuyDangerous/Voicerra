import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class TrimRow extends StatelessWidget {
  final VoidCallback onTap;

  const TrimRow({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ItemRow(
      icon: Iconsax.scissor_1_copy,
      title: 'Trim',
      subtitle: 'Cut off the start or the end',
      onTap: onTap,
    );
  }
}
