import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/wave.dart';

class QuietWave extends StatelessWidget {
  static const List<double> _levels = [
    ...[0.04, 0.05, 0.08, 0.05, 0.12, 0.2, 0.1, 0.06, 0.16, 0.3, 0.52, 0.34],
    ...[0.62, 0.4, 0.22, 0.34, 0.18, 0.08, 0.14, 0.07, 0.05, 0.04, 0.04],
  ];

  const QuietWave({super.key});

  @override
  Widget build(BuildContext context) {
    return Wave(
      levels: _levels,
      height: 48,
      color: Theme.of(context).colorScheme.onPrimaryContainer,
    );
  }
}
