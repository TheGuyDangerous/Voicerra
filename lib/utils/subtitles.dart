import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/text_format.dart';
import 'package:voicerra/utils/caption_pieces.dart';

String subtitles(List<SpeechPiece> pieces, TextFormat format) {
  final isVtt = format == TextFormat.vtt;
  final text = StringBuffer(isVtt ? 'WEBVTT\n\n' : '');
  for (final (number, caption) in captionPieces(pieces).indexed) {
    final start = _time(caption.start, isVtt);
    final end = _time(caption.end, isVtt);
    final words = isVtt ? _safeForVtt(caption.text) : caption.text;
    text.write('${number + 1}\n$start --> $end\n$words\n\n');
  }
  return '$text';
}

String _safeForVtt(String words) =>
    words.replaceAll('&', '&amp;').replaceAll('<', '&lt;');

String _time(Duration time, bool isVtt) {
  final clock = [
    time.inHours,
    time.inMinutes % 60,
    time.inSeconds % 60,
  ].map((part) => '$part'.padLeft(2, '0')).join(':');
  final rest = '${time.inMilliseconds % 1000}'.padLeft(3, '0');
  return '$clock${isVtt ? '.' : ','}$rest';
}
