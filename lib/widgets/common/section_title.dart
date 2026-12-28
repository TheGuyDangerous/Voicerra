import 'package:material_ui/material_ui.dart';

class SectionTitle extends StatelessWidget {
  final String text;
  final String? detail;
  final VoidCallback? onDetail;

  const SectionTitle({
    super.key,
    required this.text,
    this.detail,
    this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 4),
      child: Row(
        children: [
          Expanded(child: Text(text, style: theme.textTheme.headlineSmall)),
          if (onDetail != null)
            TextButton(
              onPressed: onDetail,
              child: Text(
                detail!,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            )
          else if (detail != null)
            Text(detail!, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
