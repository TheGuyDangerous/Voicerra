import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/widgets/look/calm_miniature.dart';
import 'package:voicerra/widgets/look/preview_tile.dart';
import 'package:voicerra/widgets/look/studio_miniature.dart';

class LookChoice extends StatelessWidget {
  final LookController controller;

  const LookChoice({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      spacing: 12,
      children: [
        for (final look in Look.values)
          Expanded(
            child: PreviewTile(
              label: look.label,
              isSelected: look == controller.look,
              onTap: () => controller.setLook(look),
              child: look == Look.calm
                  ? CalmMiniature(colors: colors)
                  : StudioMiniature(colors: colors),
            ),
          ),
      ],
    );
  }
}
