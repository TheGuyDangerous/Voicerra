import 'package:material_ui/material_ui.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class RecorderTimer extends StatelessWidget {
  final StopWatchTimer stopWatch;

  const RecorderTimer({super.key, required this.stopWatch});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        StreamBuilder<int>(
          stream: stopWatch.rawTime,
          initialData: 0,
          builder: (context, time) => Text(
            StopWatchTimer.getDisplayTime(time.data ?? 0),
            style: theme.textTheme.displayLarge?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Text(
          'High Quality',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w300,
            color: theme.textTheme.titleSmall?.color,
          ),
        ),
      ],
    );
  }
}
