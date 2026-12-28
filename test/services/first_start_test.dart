import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/services/first_start.dart';

import '../helpers/fake_downloads.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    folder = mockSupportFolder();
    databaseFactory = databaseFactoryFfi;
    await databaseFactory.setDatabasesPath(folder.path);
  });

  Future<bool> isFirst() => const FirstStart().isNow();

  test('a new phone sees the welcome until it is finished', () async {
    expect(await isFirst(), isTrue);
    expect(await isFirst(), isTrue);
    await const FirstStart().finish();
    expect(await isFirst(), isFalse);
  });

  test('a kept setting means the app is not new', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'dark'});
    expect(await isFirst(), isFalse);
  });

  for (final name in ['notes.db', 'texts.db', 'recordings.db']) {
    test('$name means the app is not new', () async {
      final path = p.join(folder.path, name);
      await (await databaseFactory.openDatabase(path)).close();
      expect(await isFirst(), isFalse);
    });
  }

  for (final name in ['audios/Talk.wav', 'draft.wav']) {
    test('$name means the app is not new', () async {
      File(p.join(folder.path, name)).createSync(recursive: true);
      expect(await isFirst(), isFalse);
    });
  }
}
