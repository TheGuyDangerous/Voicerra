import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';

class HomeTexts {
  final List<SavedText> shown;
  final FileTranscriber? job;
  final bool hasArchive;

  const HomeTexts._(this.shown, this.job, this.hasArchive);

  factory HomeTexts.of(
    ListeningController listening,
    FileController files,
    FileTranscriber? recorded,
  ) {
    final library = listening.library;
    final job = files.isBusy ? files.job : recorded;
    final hidden = {
      job?.writer.id,
      recorded?.writer.id,
      if (listening.step != ListeningStep.off) listening.writer?.id,
    };
    return HomeTexts._(
      library.shown..removeWhere((text) => hidden.contains(text.id)),
      job,
      library.inPlace(TextPlace.archived).isNotEmpty,
    );
  }

  bool get isEmpty => shown.isEmpty && !hasArchive && job == null;

  bool get canSearch => shown.isNotEmpty || hasArchive;

  bool hasMore(int count) => hasArchive || shown.length > count;

  List<SavedText> first(int count) {
    final pinned = shown.where((text) => text.place == TextPlace.pinned).length;
    return shown.take(pinned > count ? pinned : count).toList();
  }
}
