import 'package:material_ui/material_ui.dart';

class StageText extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color? color;

  const StageText({super.key, required this.title, this.subtitle, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = color ?? theme.colorScheme.onPrimaryContainer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: textColor,
            height: 1,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(color: textColor),
          ),
      ],
    );
  }
}
