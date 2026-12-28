import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/recorder/text_promise.dart';

class NewRecordingStage extends StatelessWidget {
  final RecordingTexts texts;
  final VoidCallback onTap;

  const NewRecordingStage({
    super.key,
    required this.texts,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Semantics(
      button: true,
      child: StageCard(
        onTap: onTap,
        child: Row(
          spacing: 16,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  const StageText(title: 'New recording'),
                  TextPromise(
                    texts: texts,
                    style: theme.textTheme.bodyMedium?.copyWith(color: color),
                  ),
                ],
              ),
            ),
            const IconDisc(icon: Iconsax.microphone_2_copy, isBright: true),
          ],
        ),
      ),
    );
  }
}
