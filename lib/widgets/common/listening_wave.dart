import 'package:loading_indicator/loading_indicator.dart';
import 'package:material_ui/material_ui.dart' hide LoadingIndicator;

class ListeningWave extends StatelessWidget {
  const ListeningWave({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingIndicator(
      indicatorType: Indicator.lineScalePulseOutRapid,
      colors: [Theme.of(context).colorScheme.primary],
    );
  }
}
