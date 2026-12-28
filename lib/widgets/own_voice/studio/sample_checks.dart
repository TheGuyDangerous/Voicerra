import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/voice/sample_quality.dart';
import 'package:voicerra/widgets/common/studio/half_card.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/own_voice/studio/check_mark.dart';

class SampleChecks extends StatelessWidget {
  final SampleQuality quality;

  const SampleChecks({super.key, required this.quality});

  @override
  Widget build(BuildContext context) {
    final isQuiet = quality.isQuietRoom;
    final isLoud = quality.isLoud;

    return TwinRow(
      left: HalfCard(
        leading: CheckMark(isGood: isQuiet),
        title: 'Quiet room',
        subtitle: isQuiet ? 'No noise heard' : 'Listening',
      ),
      right: HalfCard(
        leading: CheckMark(isGood: isLoud),
        title: 'Loud enough',
        subtitle: isLoud ? 'Stay this close' : 'Come closer',
      ),
    );
  }
}
