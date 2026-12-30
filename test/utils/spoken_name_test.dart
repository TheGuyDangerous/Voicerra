import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/spoken_name.dart';

void main() {
  test('a Hinglish text says that it is Hinglish', () {
    final text = SavedText.fromPieces(
      [
        SpeechPiece(
          text: 'Main kal office mein hoon.',
          start: Duration.zero,
          end: const Duration(seconds: 2),
          language: hinglishLanguage.code,
        ),
      ],
      id: 1,
      title: '',
      length: const Duration(seconds: 2),
    );

    expect(text.languages, ['hi-Latn']);
    expect(spokenName(text), 'Hinglish');
  });
}
