import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';

class ModelBar extends StatelessWidget {
  final SettingsController controller;

  const ModelBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimaryContainer;

    return ExcludeSemantics(
      child: Row(
        spacing: 4,
        children: [
          for (final model in controller.models)
            Expanded(
              flex: model.bytes ~/ 1000000 + 1,
              child: Container(
                height: 12,
                decoration: BoxDecoration(
                  color: color.withValues(
                    alpha: controller.isReady(model) ? 1 : 0.28,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
