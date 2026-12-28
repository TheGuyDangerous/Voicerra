import 'dart:ffi';
import 'dart:io';

import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

Future<void> main(List<String> arguments) async {
  final [model, library, language, ...texts] = arguments;
  DynamicLibrary.open(library);
  final engine = TranslationEngine(file: () async => model);
  for (final text in texts) {
    final clock = Stopwatch()..start();
    final words = await engine.translate(
      text,
      language: language,
      stop: TranslationStop(),
    );
    stdout.writeln(words);
    stderr.writeln(
      '${clock.elapsed} memory ${ProcessInfo.currentRss ~/ 1000000} MB '
      'peak ${ProcessInfo.maxRss ~/ 1000000} MB',
    );
  }
  await engine.close();
}
