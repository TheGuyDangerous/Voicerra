import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/services/recordings_service.dart';

import '../helpers/app_driver.dart';
import '../helpers/wav_bytes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const service = RecordingsService();
  late Directory folder;

  setUp(() {
    folder = Directory.systemTemp.createTempSync('voicerra');
    mockChannel('plugins.flutter.io/path_provider', (_) => folder.path);
    addTearDown(() => folder.deleteSync(recursive: true));
  });

  Future<File> record(String title) async {
    final draft = await service.draft();
    draft.writeAsBytesSync([1, 2, 3]);
    return service.save(title);
  }

  test('a saved draft is listed under its title', () async {
    await record('Lecture');

    final names = (await service.list()).map((file) => p.basename(file.path));
    expect(names, ['Lecture.wav']);
    expect((await service.draft()).existsSync(), isFalse);
  });

  test('the same title twice keeps both recordings', () async {
    await record('Lecture');
    final second = await record('Lecture');

    expect(p.basename(second.path), 'Lecture (2).wav');
    expect(await service.list(), hasLength(2));
  });

  test('renaming keeps the folder and the extension', () async {
    final recording = await record('Lecture');
    final renamed = await service.rename(recording, 'Interview');

    expect(p.basename(renamed.path), 'Interview.wav');
    expect(renamed.parent.path, recording.parent.path);
    expect((await service.rename(renamed, 'Interview')).path, renamed.path);
  });

  test('a draft that was never closed is saved with its length', () async {
    final draft = await service.draft();
    draft.writeAsBytesSync(List.filled(44, 0) + List.filled(96000, 7));

    expect(await service.recoverDraft(), isNotNull);

    final header = await readHeader((await service.list()).single);
    expect(header.audioLength, 96000);
    expect(header.byteRate, 96000);
    expect(draft.existsSync(), isFalse);
  });

  test('there is nothing to recover without audio', () async {
    expect(await service.recoverDraft(), isNull);

    final draft = await service.draft();
    draft.writeAsBytesSync(List.filled(44, 0));

    expect(await service.recoverDraft(), isNull);
    expect(await service.list(), isEmpty);
  });
}
