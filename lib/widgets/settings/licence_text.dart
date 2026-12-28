import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class LicenceText extends StatelessWidget {
  final LicenseEntry licence;

  const LicenceText({super.key, required this.licence});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const centred = LicenseParagraph.centeredIndent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        for (final part in licence.paragraphs)
          Padding(
            padding: EdgeInsets.only(
              left: part.indent == centred ? 0 : part.indent * 16,
            ),
            child: Text(
              part.text,
              textAlign: part.indent == centred ? TextAlign.center : null,
              style: theme.textTheme.bodyMedium,
            ),
          ),
      ],
    );
  }
}
