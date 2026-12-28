import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';

import 'app_driver.dart';
import 'fake_notes.dart';
import 'fake_player.dart';
import 'fake_recorder.dart';
import 'fake_recordings.dart';
import 'installed_model.dart';

class RecordingPage {
  static const List<SpeechPiece> pieces = [
    SpeechPiece(
      text: 'Hello there.',
      start: Duration.zero,
      end: Duration(seconds: 4),
    ),
    SpeechPiece(
      text: 'Whales sing.',
      start: Duration(seconds: 4),
      end: Duration(seconds: 10),
    ),
  ];

  final RecordingsDriver recordings = RecordingsDriver();
  final FakeRecorder recorder = FakeRecorder();
  final FakePlayer player = FakePlayer(canPlay: true);
  final NotesLibrary notes = NotesLibrary(FakeNotes([]));

  String get name => recordings.library.recordings.single.title;

  Future<void> open(
    WidgetTester tester, {
    Look look = Look.calm,
    bool hasText = true,
    Size size = const Size(393, 852),
  }) async {
    ModelTurn.instance = ModelTurn();
    RecordingsDriver.record(recorder.folder, 'Whales');
    if (hasText) {
      recordings.savedTexts.put(const SavedText(id: 7), pieces);
      recordings.rows.saved['Whales.wav'] = const RecordingDetails(
        name: 'Whales.wav',
        length: Duration(seconds: 10),
        textId: 7,
        step: RecordingStep.written,
      );
    }
    await tester.runAsync(recordings.library.load);
    await pumpScreen(tester, const Scaffold(), look: look, size: size);
    final screen = RecordingScreen(
      recording: recordings.library.recordings.single,
      texts: recordings.texts,
      downloads: fakeModels(isReady: true),
      notes: notes,
      live: recordings.live,
    );
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => screen))
        .ignore();
    await tester.pumpAndSettle();
    await pumpFiles(tester);
  }

  Future<void> choose(WidgetTester tester, String action) async {
    final more = find.byTooltip('More');
    if (more.evaluate().isNotEmpty) await tester.tap(more);
    await tester.pumpAndSettle();
    await tester.tap(find.text(action));
    await tester.pumpAndSettle();
  }
}
