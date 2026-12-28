import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/wave.dart';

class TrimRange extends StatelessWidget {
  final AudioPlayerController player;
  final RangeValues part;
  final ValueChanged<RangeValues> onChanged;

  const TrimRange({
    super.key,
    required this.player,
    required this.part,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListenableBuilder(
          listenable: player,
          builder: (context, _) => Wave(
            levels: player.levels,
            height: 72,
            start: part.start,
            progress: part.end,
          ),
        ),
        RangeSlider(
          values: part,
          onChanged: onChanged,
          padding: const EdgeInsets.symmetric(vertical: 16),
          semanticFormatterCallback: (place) =>
              formatTime(player.length * place),
        ),
      ],
    );
  }
}
