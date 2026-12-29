import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';
import 'package:voicerra/widgets/look/icons/app_icon_tile.dart';

class AppIconGrid extends StatelessWidget {
  final AppIcon? selected;
  final ValueChanged<AppIcon> onSelected;

  const AppIconGrid({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final half = AppIcon.values.length ~/ 2;

    return Column(
      spacing: 16,
      children: [
        for (final row in [
          AppIcon.values.take(half),
          AppIcon.values.skip(half),
        ])
          Row(
            children: [
              for (final icon in row)
                Expanded(
                  child: AppIconTile(
                    icon: icon,
                    isSelected: icon == selected,
                    onTap: () => onSelected(icon),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
