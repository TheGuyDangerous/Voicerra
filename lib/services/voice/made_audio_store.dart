import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/made_audio.dart';

class MadeAudioStore {
  const MadeAudioStore();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'made')).create(recursive: true);
  }

  Future<String> newPath() async {
    final folder = await _folder();
    return p.join(folder.path, '${DateTime.now().millisecondsSinceEpoch}.wav');
  }

  Future<List<MadeAudio>> list() async {
    final folder = await _folder();
    final audios = <MadeAudio>[];
    for (final file in folder.listSync().whereType<File>()) {
      if (p.extension(file.path) != '.json') continue;
      final audio = _read(file);
      if (audio != null) audios.add(audio);
    }
    return audios..sort((a, b) => b.madeAt.compareTo(a.madeAt));
  }

  Future<void> save(MadeAudio audio) =>
      _details(audio).writeAsString(jsonEncode(audio), flush: true);

  Future<void> delete(MadeAudio audio) async {
    await _details(audio).delete();
    await File(audio.path).delete();
  }

  File _details(MadeAudio audio) => File(p.setExtension(audio.path, '.json'));

  MadeAudio? _read(File details) {
    final path = p.setExtension(details.path, '.wav');
    if (!File(path).existsSync()) return null;
    try {
      final json = jsonDecode(details.readAsStringSync());
      return MadeAudio.fromJson(path, json as Map<String, Object?>);
    } on FormatException {
      return null;
    }
  }
}
