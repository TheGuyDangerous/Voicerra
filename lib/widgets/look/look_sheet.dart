import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/look/brightness_switch.dart';
import 'package:voicerra/widgets/look/color_grid.dart';
import 'package:voicerra/widgets/look/color_list.dart';
import 'package:voicerra/widgets/look/icons/app_icon_choice.dart';
import 'package:voicerra/widgets/look/look_choice.dart';

class LookSheet extends StatelessWidget {
  const LookSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LookScope.of(context);

    return AppSheet(
      title: 'Look',
      subtitle: AppSheet.isPanel(context)
          ? 'Every page changes with a tap.'
          : 'The page behind changes with every tap.',
      children: [
        LookChoice(controller: controller),
        const SizedBox(height: 16),
        BrightnessSwitch(controller: controller),
        const SizedBox(height: 16),
        ByLook(
          calm: ColorList(controller: controller),
          studio: ColorGrid(controller: controller),
        ),
        const AppIconChoice(),
      ],
    );
  }
}
