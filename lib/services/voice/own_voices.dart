import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/services/voice/wav_writer.dart';

class OwnVoices {
  static const String _name = 'My voice';

  const OwnVoices();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'voices')).create(recursive: true);
  }

  Future<List<Voice>> list() async {
    final folder = await _folder();
    final files = folder.listSync().whereType<File>().where(
      (file) => p.extension(file.path) == '.wav',
    );
    final voices = [for (final file in files) _voiceOf(file)];
    return voices..sort((a, b) => a.name.compareTo(b.name));
  }

  Future<Voice> save(Sound sample) async {
    final folder = await _folder();
    int number = 1;
    String path() =>
        p.join(folder.path, number == 1 ? '$_name.wav' : '$_name $number.wav');
    while (File(path()).existsSync()) {
      number++;
    }
    final draft = '${path()}.part';
    final writer = await WavWriter.open(draft, sample.rate);
    await writer.add(sample.samples);
    await writer.close();
    return _voiceOf(await File(draft).rename(path()));
  }

  Future<void> delete(Voice voice) => File(voice.samplePath).delete();

  Voice _voiceOf(File file) {
    final madeAt = file.lastModifiedSync();
    return Voice(
      id: 'own-${madeAt.millisecondsSinceEpoch}',
      name: p.basenameWithoutExtension(file.path),
      about: 'Made by you on ${DateFormat('d MMMM').format(madeAt)}',
      samplePath: file.path,
    );
  }
}
