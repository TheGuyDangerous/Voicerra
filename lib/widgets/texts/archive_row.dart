import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/place_change.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class ArchiveRow extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const ArchiveRow({super.key, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ItemRow(
      icon: PlaceChange.archive.icon,
      title: 'Archive',
      subtitle: count == 1 ? '1 text' : '$count texts',
      onTap: onTap,
    );
  }
}
