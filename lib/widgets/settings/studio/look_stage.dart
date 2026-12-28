import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/settings/look_name.dart';
import 'package:voicerra/widgets/settings/studio/theme_dots.dart';

class LookStage extends StatelessWidget {
  final VoidCallback onTap;

  const LookStage({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return StageCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          Row(
            children: [
              Expanded(
                child: StageText(
                  title: '${LookScope.of(context).look.label} look',
                  subtitle: lookName(context),
                ),
              ),
              Icon(Iconsax.arrow_down_1_copy, color: colors.onPrimaryContainer),
            ],
          ),
          const ThemeDots(),
        ],
      ),
    );
  }
}
