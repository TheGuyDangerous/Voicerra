import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/settings/studio/model_bar.dart';
import 'package:voicerra/widgets/settings/studio/model_line.dart';

class ModelStage extends StatelessWidget {
  final SettingsController controller;
  final ValueChanged<PhoneModel> onModel;

  const ModelStage({
    super.key,
    required this.controller,
    required this.onModel,
  });

  String get _subtitle {
    final count = controller.readyModels.length;
    if (count == 0) return 'Load a model once, then no internet is needed.';
    final size = formatFileSize(controller.readyBytes);
    if (count == 1) return '1 model takes $size of this device.';
    return '$count models take $size of this device.';
  }

  @override
  Widget build(BuildContext context) {
    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StageText(title: 'Works offline', subtitle: _subtitle),
          const SizedBox(height: 16),
          ModelBar(controller: controller),
          const SizedBox(height: 4),
          for (final model in controller.models)
            ChosenRow(
              entry: model.id,
              cardInset: -10,
              child: ModelLine(
                controller: controller,
                model: model,
                onTap: () => onModel(model),
              ),
            ),
        ],
      ),
    );
  }
}
