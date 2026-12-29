import 'package:material_ui/material_ui.dart';

class ProgressLine extends StatelessWidget {
  final double? progress;

  const ProgressLine({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      minHeight: 4,
      borderRadius: BorderRadius.circular(2),
      backgroundColor: Theme.of(context).colorScheme.outlineVariant,
      value: progress,
    );
  }
}
