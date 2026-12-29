import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/links.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class PersonRow extends StatelessWidget {
  final String name;
  final String role;
  final String url;

  const PersonRow({
    super.key,
    required this.name,
    required this.role,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: LookScope.of(context).look.gap),
      child: ItemRow(
        icon: Iconsax.user_copy,
        title: name,
        subtitle: role,
        isOnSheet: true,
        onTap: () => openLink(context, url),
      ),
    );
  }
}
