import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class ShareSheet extends StatelessWidget {
  final Recording recording;

  const ShareSheet({super.key, required this.recording});

  @override
  Widget build(BuildContext context) {
    final gap = LookScope.of(context).look.gap;

    return AppSheet(
      title: 'Share',
      children: [
        ItemRow(
          icon: Iconsax.microphone_copy,
          title: 'The audio',
          subtitle: 'WAV, ${formatFileSize(recording.bytes)}',
          isOnSheet: true,
          onTap: () => Navigator.pop(context, true),
        ),
        SizedBox(height: gap),
        ItemRow(
          icon: Iconsax.document_text_copy,
          title: 'The text',
          subtitle: 'All words of the recording',
          isOnSheet: true,
          onTap: () => Navigator.pop(context, false),
        ),
      ],
    );
  }
}
