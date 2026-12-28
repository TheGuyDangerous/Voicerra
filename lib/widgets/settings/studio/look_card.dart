import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/settings/look_name.dart';
import 'package:voicerra/widgets/settings/studio/theme_dots.dart';

class LookCard extends StatelessWidget {
  final VoidCallback onTap;

  const LookCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return StudioCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 16,
        children: [
          const FittedBox(fit: BoxFit.scaleDown, child: ThemeDots()),
          LabelLine(
            label: '${LookScope.of(context).look.label} look',
            name: lookName(context),
          ),
        ],
      ),
    );
  }
}
