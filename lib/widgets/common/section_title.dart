import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class SectionTitle extends StatelessWidget {
  final String text;
  final String? detail;
  final VoidCallback? onDetail;
  final bool isBesidePage;

  const SectionTitle({
    super.key,
    required this.text,
    this.detail,
    this.onDetail,
    this.isBesidePage = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final padding = onDetail == null
        ? const EdgeInsets.only(top: 16, bottom: 4)
        : const EdgeInsets.only(top: 4);

    return Container(
      height: isBesidePage ? HeaderButton.size : null,
      padding: isBesidePage ? EdgeInsets.zero : padding,
      child: Row(
        children: [
          Expanded(child: Text(text, style: theme.textTheme.headlineSmall)),
          if (detail != null && onDetail == null)
            Text(detail!, style: theme.textTheme.bodySmall),
          if (detail != null && onDetail != null)
            TextButton(
              onPressed: onDetail,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerRight,
              ),
              child: Text(
                detail!,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
