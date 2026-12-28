import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/level_meter.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class SampleLength extends StatelessWidget {
  static const Duration _wanted = Duration(seconds: 12);

  final LevelMeter meter;

  const SampleLength({super.key, required this.meter});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      child: ValueListenableBuilder(
        valueListenable: meter,
        builder: (context, _, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Length of the sample',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                Text(
                  '${formatTime(meter.time)} of about ${formatTime(_wanted)}',
                  style: theme.textTheme.titleSmall,
                ),
              ],
            ),
            LinearProgressIndicator(
              value: meter.time.inMilliseconds / _wanted.inMilliseconds,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              backgroundColor: theme.colorScheme.outlineVariant,
            ),
          ],
        ),
      ),
    );
  }
}
