import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';

class ModelLine extends StatelessWidget {
  final SettingsController controller;
  final PhoneModel model;
  final VoidCallback onTap;

  const ModelLine({
    super.key,
    required this.controller,
    required this.model,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    final isReady = controller.isReady(model);
    final size = controller.sizeOf(model);

    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          spacing: 12,
          children: [
            Icon(
              isReady ? Iconsax.tick_circle : Iconsax.arrow_circle_down_copy,
              size: 20,
              color: color,
            ),
            Expanded(
              child: Text(
                model.use,
                style: theme.textTheme.bodyLarge?.copyWith(color: color),
              ),
            ),
            Text(
              isReady ? size : controller.loadingOf(model) ?? 'Get, $size',
              style: theme.textTheme.titleSmall?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
