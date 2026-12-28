import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/services/voice/proto_fields.dart';

class WordPieces {
  static const int _unknown = 0;
  static const String _space = '\u2581';

  final Map<String, int> _ids = {};
  final List<double> _scores = [];

  WordPieces(String path) {
    for (final piece in protoFields(File(path).readAsBytesSync())) {
      if (piece.number != 1) continue;
      final fields = protoFields(piece.value as Uint8List).toList();
      _ids[utf8.decode(fields[0].value as Uint8List)] = _scores.length;
      final score = ByteData.sublistView(fields[1].value as Uint8List);
      _scores.add(score.getFloat32(0, Endian.little));
    }
  }

  List<int> encode(String text) {
    final words = text.trim().split(RegExp(r'\s+')).join(_space);
    final parts = [
      for (final letter in '$_space$words'.runes) String.fromCharCode(letter),
    ];
    while (true) {
      final best = _bestPair(parts);
      if (best < 0) break;
      parts[best] += parts.removeAt(best + 1);
    }
    return _idsOf(parts);
  }

  int _bestPair(List<String> parts) {
    int best = -1;
    double bestScore = double.negativeInfinity;
    for (int index = 0; index < parts.length - 1; index++) {
      final id = _ids[parts[index] + parts[index + 1]];
      if (id == null || _scores[id] <= bestScore) continue;
      best = index;
      bestScore = _scores[id];
    }
    return best;
  }

  List<int> _idsOf(List<String> parts) {
    final ids = <int>[];
    for (final part in parts) {
      final id = _ids[part] ?? _unknown;
      if (id == _unknown && ids.isNotEmpty && ids.last == _unknown) continue;
      ids.add(id);
    }
    return ids;
  }
}
