import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/text_format.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';

class ShareSheet extends StatelessWidget {
  final int audioBytes;
  final VoidCallback? onAudio;
  final ValueChanged<TextFormat> onText;

  const ShareSheet({
    super.key,
    required this.onText,
    this.audioBytes = 0,
    this.onAudio,
  });

  void _choose(BuildContext context, VoidCallback action) {
    Navigator.pop(context);
    action();
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      if (onAudio != null)
        ItemRow(
          icon: Iconsax.microphone_copy,
          title: 'The audio',
          subtitle: 'WAV, ${formatFileSize(audioBytes)}',
          isOnSheet: true,
          onTap: () => _choose(context, onAudio!),
        ),
      for (final format in TextFormat.values)
        ItemRow(
          icon: format.icon,
          title: format.title,
          subtitle: format.subtitle,
          isOnSheet: true,
          onTap: () => _choose(context, () => onText(format)),
        ),
    ];

    return AppSheet(
      title: 'Share',
      children: [
        for (final row in rows)
          Padding(
            padding: EdgeInsets.only(bottom: LookScope.of(context).look.gap),
            child: row,
          ),
      ],
    );
  }
}
