import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class ContributorsSheet extends StatelessWidget {
  static const String _linkedIn = 'https://www.linkedin.com/in';
  static const List<(String, String, String?)> _people = [
    ('Sannidhya Dubey', 'Lead Dev & App Design', '$_linkedIn/sannidhyadubey'),
    ('Bishal Roy', 'Lead Designer', '$_linkedIn/roy15'),
    (
      'Sneha Soni',
      'Lead Design and Documentation',
      '$_linkedIn/sneha-soni-918224236',
    ),
    ('Abhidha Dixit', 'Lead Design and Documentation', null),
  ];

  const ContributorsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = LookScope.of(context).look.gap;

    return AppSheet(
      title: 'Contributors',
      subtitle: 'The people behind Voicerra',
      children: [
        for (final (name, role, url) in _people)
          Padding(
            padding: EdgeInsets.only(bottom: gap),
            child: ItemRow(
              icon: Iconsax.user_copy,
              title: name,
              subtitle: role,
              isOnSheet: true,
              onTap: url == null ? null : () => openLink(context, url),
            ),
          ),
      ],
    );
  }
}
