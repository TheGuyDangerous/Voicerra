import 'package:material_ui/material_ui.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class RecorderTimer extends StatelessWidget {
  final StopWatchTimer stopWatch;

  const RecorderTimer({super.key, required this.stopWatch});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: StreamBuilder<int>(
            stream: stopWatch.rawTime,
            initialData: 0,
            builder: (context, time) => Text(
              StopWatchTimer.getDisplayTime(time.data ?? 0),
              style: theme.textTheme.displayLarge?.copyWith(
                fontFeatures: const [
                  FontFeature.liningFigures(),
                  FontFeature.tabularFigures(),
                ],
              ),
            ),
          ),
        ),
        Text('High Quality', style: theme.textTheme.titleSmall),
        const SizedBox(height: 24),
      ],
    );
  }
}
