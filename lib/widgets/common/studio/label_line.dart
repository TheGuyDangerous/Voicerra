import 'package:material_ui/material_ui.dart';

class LabelLine extends StatelessWidget {
  final String label;
  final String name;

  const LabelLine({super.key, required this.label, required this.name});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.titleSmall),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            name,
            style: theme.textTheme.headlineSmall?.copyWith(height: 1.1),
          ),
        ),
      ],
    );
  }
}
