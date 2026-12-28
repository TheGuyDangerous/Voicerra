import 'package:voicerra/models/reading_languages.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';

String? orderProblem(VoiceOrder order, {required bool canReadHindi}) {
  if (readingLanguage(order.language) == null) {
    return 'There is no voice for this language yet.';
  }
  final VoiceKind? kind = order.kind(canReadHindi: canReadHindi);
  if (kind != null) return null;
  final languages = canReadHindi ? 'English and Hindi' : 'English';
  return 'Your own voice reads $languages. Choose a ready voice for this text.';
}
