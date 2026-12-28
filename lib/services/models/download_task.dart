import 'package:background_downloader/background_downloader.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/file_parts.dart';
import 'package:voicerra/services/models/model_store.dart';

const String modelGroup = 'models';
const String _partGroup = 'model-parts';

LogicalTask modelTask(PhoneModel model, {bool requiresWifi = false}) {
  return LogicalTask(
    protocol: modelGroup,
    group: modelGroup,
    taskId: model.id,
    displayName: model.name,
    url: model.files.first.url,
    filename: model.id,
    directory: ModelStore.folderName,
    baseDirectory: BaseDirectory.applicationSupport,
    protocolData: {
      'files': [
        for (final file in model.files)
          {'name': file.name, 'url': file.url, 'bytes': file.bytes},
      ],
    },
    updates: Updates.statusAndProgress,
    requiresWiFi: requiresWifi,
    allowPause: true,
    priority: 0,
  );
}

LogicalSubTaskRequest partRequest(
  LogicalTask task, {
  required int file,
  required String url,
  required FileParts parts,
  required int part,
  required int totalBytes,
}) {
  final name = parts.path.split('/').last;
  return LogicalSubTaskRequest(
    DownloadTask(
      group: _partGroup,
      taskId: '${task.taskId}:$file:$part',
      url: url,
      headers: {'Range': 'bytes=${parts.start(part)}-${parts.end(part) - 1}'},
      filename: '$part',
      directory: '${task.directory}/${task.filename}/$name$partsSuffix',
      baseDirectory: task.baseDirectory,
      updates: Updates.statusAndProgress,
      requiresWiFi: task.requiresWiFi,
      allowPause: true,
      priority: 0,
      retries: 8,
    ),
    progressWeight: parts.bytesOf(part) / totalBytes,
  );
}
