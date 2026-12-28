import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';

class ModelState extends StatelessWidget {
  final SettingsController controller;
  final PhoneModel model;

  const ModelState({super.key, required this.controller, required this.model});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (controller.isReady(model)) {
      return Text(controller.sizeOf(model), style: theme.textTheme.bodySmall);
    }

    return Text(
      controller.loadingOf(model) ?? 'Download',
      style: theme.textTheme.titleSmall?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }
}
