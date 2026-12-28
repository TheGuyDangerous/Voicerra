import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';

class ItemRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool isOnSheet;

  const ItemRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.isOnSheet = false,
  });

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: CalmRow(icon: icon, title: title, subtitle: subtitle, onTap: onTap),
      studio: LineCard(
        leading: IconDisc(icon: icon),
        title: title,
        subtitle: subtitle,
        color: isOnSheet
            ? Theme.of(context).colorScheme.surfaceContainerHighest
            : null,
        onTap: onTap,
      ),
    );
  }
}
