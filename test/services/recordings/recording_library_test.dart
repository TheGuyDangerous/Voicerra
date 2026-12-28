import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';
import 'package:voicerra/services/recordings/recording_search.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_recordings.dart';
import '../../helpers/wav_bytes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late RecordingsDriver driver;

  setUp(() {
    folder = mockSupportFolder();
    driver = RecordingsDriver();
  });

  test('old recordings are there and wait for a wish', () async {
    RecordingsDriver.record(folder, 'Lecture', seconds: 12);
    driver.rows.saved['Gone.wav'] = const RecordingDetails(name: 'Gone.wav');
    await driver.library.load();

    final recording = driver.library.recordings.single;
    expect(recording.length, const Duration(seconds: 12));
    expect(driver.library.stepOf(recording), RecordingStep.open);
    expect(driver.rows.saved.keys, ['Lecture.wav']);
  });

  test('a file that is no audio does not hide the others', () async {
    RecordingsDriver.record(folder, 'Lecture');
    File('${folder.path}/audios/broken.wav').writeAsStringSync('nothing');
    await driver.library.load();

    expect(driver.library.recordings, hasLength(2));
  });

  test('a draft comes back with its marks', () async {
    final drafts = RecordingDrafts(driver.library);
    await drafts.keepMarks(const [Duration(seconds: 3)]);
    await driver.library.load();
    (await drafts.file()).writeAsBytesSync(wavBytes(96000));

    final recording = (await drafts.recover())!;

    expect(recording.marks, [const Duration(seconds: 3)]);
    expect(recording.length, const Duration(seconds: 1));
    expect(driver.rows.saved.keys, [recording.name]);
  });

  test('finds names and words after the opening', () async {
    RecordingsDriver.record(folder, 'Lecture');
    RecordingsDriver.record(folder, 'Talk');
    driver.rows.saved['Talk.wav'] = const RecordingDetails(
      name: 'Talk.wav',
      textId: 5,
      step: RecordingStep.written,
    );
    const piece = SpeechPiece(
      text: 'About Whales.',
      start: Duration.zero,
      end: Duration(seconds: 2),
    );
    driver.savedTexts.put(const SavedText(id: 5, title: 'Talk'), [piece]);
    await driver.library.load();
    final search = RecordingSearch(driver.library);

    Future<List<String>> find(String words) async => [
      for (final recording in await search.find(words)) recording.title,
    ];
    expect(await find('whale'), ['Talk']);
    expect(await find(' LECT'), ['Lecture']);
    expect(await find('zebra'), isEmpty);
    expect(await find(''), hasLength(2));

    await driver.library.texts.save(const SavedText(id: 6), []);
    expect(await find('whale'), ['Talk']);
    expect(driver.savedTexts.reads, 1);
  });
}
