import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

enum TextFormat {
  plain(
    Iconsax.document_text_copy,
    'Plain text',
    'Only the words, as a message',
    '',
    'text/plain',
  ),
  srt(
    Iconsax.subtitle_copy,
    'SRT subtitles',
    'A file with times, for most video apps',
    'srt',
    'application/x-subrip',
  ),
  vtt(
    Iconsax.subtitle_copy,
    'VTT subtitles',
    'A file with times, for web pages',
    'vtt',
    'text/vtt',
  );

  final IconData icon;
  final String title;
  final String subtitle;
  final String ending;
  final String mimeType;

  const TextFormat(
    this.icon,
    this.title,
    this.subtitle,
    this.ending,
    this.mimeType,
  );
}
