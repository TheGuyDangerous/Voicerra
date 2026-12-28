import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/wave.dart';

class SeekWave extends StatelessWidget {
  final AudioPlayerController player;
  final double height;
  final Color? color;
  final Color? restColor;
  final TextStyle? style;

  const SeekWave({
    super.key,
    required this.player,
    required this.height,
    required this.style,
    this.color,
    this.restColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, size) => Column(
        spacing: 8,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (tap) =>
                player.moveTo(tap.localPosition.dx / size.maxWidth),
            onHorizontalDragUpdate: (drag) =>
                player.moveTo(drag.localPosition.dx / size.maxWidth),
            child: Wave(
              levels: player.levels,
              progress: player.progress,
              height: height,
              color: color,
              restColor: restColor,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(formatTime(player.position), style: style),
              Text(formatTime(player.length), style: style),
            ],
          ),
        ],
      ),
    );
  }
}
