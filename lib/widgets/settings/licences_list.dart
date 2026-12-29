import 'package:flutter/foundation.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/settings/licence_text_screen.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

class LicencesList extends StatelessWidget {
  final Map<String, List<LicenseEntry>> licences;

  const LicencesList({super.key, required this.licences});

  @override
  Widget build(BuildContext context) {
    final names = licences.keys.toList();

    return SliverList.separated(
      itemCount: names.length,
      separatorBuilder: (context, _) =>
          SizedBox(height: LookScope.of(context).look.gap),
      itemBuilder: (context, index) {
        final name = names[index];
        final texts = licences[name]!;
        return ItemRow(
          icon: Iconsax.document_text_copy,
          title: name,
          subtitle: texts.length == 1
              ? '1 licence'
              : '${texts.length} licences',
          onTap: () => openEntry<void>(
            context,
            entry: name,
            builder: (_) => LicenceTextScreen(name: name, licences: texts),
          ),
        );
      },
    );
  }
}
