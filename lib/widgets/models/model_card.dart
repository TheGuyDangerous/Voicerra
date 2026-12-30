import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';

class ModelCard extends StatelessWidget {
  final PhoneModel model;

  const ModelCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final size = formatFileSize(model.bytes);

    return ByLook(
      calm: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            size,
            style: theme.textTheme.displayMedium?.copyWith(
              color: colors.primary,
            ),
          ),
          Text(model.about, style: theme.textTheme.bodyMedium),
        ],
      ),
      studio: StageCard(
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: StageText(
                title: model.use.split(':').first,
                subtitle: model.about,
              ),
            ),
            Text(
              size,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
