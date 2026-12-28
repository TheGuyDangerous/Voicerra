import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/services/texts/text_library.dart';

class TextWriter {
  final TextLibrary library;
  final int id;
  String title;
  final Transcript transcript = Transcript();

  TextWriter(this.library, {this.title = '', int? id})
    : id = id ?? DateTime.now().microsecondsSinceEpoch;

  bool get keepsText => true;

  SavedText get text => SavedText.fromPieces(
    transcript.allPieces,
    id: id,
    title: title,
    length: transcript.length,
  );

  void add(SpeechUpdate update, {Duration offset = Duration.zero}) {
    final from = transcript.pieces.length;
    transcript.add(update, offset: offset);
    if (update.pieces.isNotEmpty) save(from: from).ignore();
  }

  Future<void> save({int from = 0}) async {
    if (transcript.isEmpty) return;
    await library.save(text, transcript.allPieces, from: from);
  }

  Future<void> finish() {
    transcript.keepRunning();
    return save();
  }
}
