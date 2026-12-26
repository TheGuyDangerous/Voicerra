import 'package:loading_indicator/loading_indicator.dart';
import 'package:material_ui/material_ui.dart' hide LoadingIndicator;
import 'package:voicerra/theme/app_colors.dart';

class ListeningWave extends StatelessWidget {
  const ListeningWave({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoadingIndicator(
      indicatorType: Indicator.lineScalePulseOutRapid,
      colors: waveColors,
    );
  }
}
