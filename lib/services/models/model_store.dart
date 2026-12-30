import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/file_parts.dart';

class ModelStore {
  static const String folderName = 'models';
  static const FormatException damaged = FormatException(
    'The download was damaged. Please try again.',
  );

  const ModelStore();

  Future<String> folder() async {
    final support = await getApplicationSupportDirectory();
    return p.join(support.path, folderName);
  }

  Future<String> folderOf(PhoneModel model) async {
    final own = Directory(p.join(await folder(), model.id));
    return (await own.create(recursive: true)).path;
  }

  Future<bool> hasFolder(PhoneModel model) async =>
      Directory(p.join(await folder(), model.id)).existsSync();

  Future<List<FileParts>> partsOf(PhoneModel model) async {
    final folder = await folderOf(model);
    return [
      for (final file in model.files)
        FileParts(p.join(folder, file.name), bytes: file.bytes),
    ];
  }

  Future<bool> isInstalled(PhoneModel model) async =>
      await hasFolder(model) &&
      (await partsOf(model)).every((parts) => parts.isInstalled);

  Future<void> install(PhoneModel model) async {
    final parts = await partsOf(model);
    for (final (index, file) in model.files.indexed) {
      if (parts[index].isInstalled) continue;
      await _installFile(file, parts[index]);
    }
  }

  Future<void> delete(PhoneModel model) async {
    final folder = Directory(await folderOf(model));
    await folder.delete(recursive: true);
  }

  static Future<void> _installFile(ModelFile file, FileParts parts) {
    return Isolate.run(() async {
      await parts.join();
      final digest = await sha256.bind(parts.joined.openRead()).first;
      if (parts.joined.lengthSync() != file.bytes || '$digest' != file.sha256) {
        await parts.delete();
        throw damaged;
      }
      await parts.joined.rename(parts.path);
    });
  }
}
