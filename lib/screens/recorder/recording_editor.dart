import 'package:path/path.dart' as p;
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/recordings/trimmed_wav.dart';
import 'package:voicerra/utils/piece_times.dart';

class RecordingEditor {
  final RecordingTexts texts;

  const RecordingEditor(this.texts);

  RecordingLibrary get library => texts.library;

  Future<Recording> rename(Recording recording, String title) async {
    final file = await library.files.rename(recording.file, title);
    final next = await library.update(
      recording,
      (details) => details.copy(name: p.basename(file.path)),
      file: file,
    );
    if (texts.isWriting(next)) {
      texts.job!.writer.title = next.title;
      return next;
    }
    final text = library.textOf(next);
    if (text != null) {
      final pieces = await library.texts.piecesOf(text);
      await library.texts.save(
        text.renamed(next.title),
        pieces,
        from: pieces.length,
      );
    }
    return next;
  }

  Future<void> delete(Recording recording) async {
    await texts.stop(recording);
    final textId = recording.details.textId;
    await recording.file.delete();
    await library.remove(recording);
    if (textId != null) await library.texts.delete(SavedText(id: textId));
  }

  Future<Recording> trim(
    Recording recording,
    Duration start,
    Duration wantedEnd,
  ) async {
    final length = recording.length;
    final end = wantedEnd > length ? length : wantedEnd;
    final target = await library.files.trimmed();
    await writeTrimmedWav(
      recording.file.path,
      target.path,
      start: start,
      end: end,
    );
    await target.setLastModified(recording.recordedAt);
    final wasWaiting = await texts.stop(recording);
    final text = library.textOf(library.at(recording.file) ?? recording);
    await target.rename(recording.file.path);
    final next = await library.update(
      recording,
      (details) => details.copy(
        length: end - start,
        marks: trimMarks(details.marks, start, end),
      ),
    );
    if (text != null) await _trimText(text, start, end);
    if (wasWaiting) await texts.write(next);
    return next;
  }

  Future<void> _trimText(SavedText text, Duration start, Duration end) async {
    final pieces = trimPieces(await library.texts.piecesOf(text), start, end);
    if (pieces.isEmpty) return library.texts.delete(text);
    await library.texts.save(
      SavedText.fromPieces(
        pieces,
        id: text.id,
        title: text.title,
        length: end - start,
      ),
      pieces,
    );
  }
}
