import 'package:background_downloader/background_downloader.dart';
import 'package:voicerra/services/models/download_task.dart';
import 'package:voicerra/services/models/file_parts.dart';

@pragma('vm:entry-point')
LogicalTaskHandler downloadHandler() => DownloadHandler();

class DownloadHandler extends LogicalTaskHandler {
  @override
  Future<LogicalTaskResponse> onStart(LogicalTaskContext context) async {
    final files = _files(context);
    if (files.every((file) => file.isComplete)) {
      return LogicalTaskResponse.complete(context.task);
    }
    final received = files.fold(0, (sum, file) => sum + file.receivedBytes);
    return LogicalTaskResponse(
      tasksToEnqueue: [
        for (final (index, file) in files.indexed)
          for (final part in file.missing()) _request(context, index, part),
      ],
      progress: received / _totalBytes(files),
    );
  }

  @override
  Future<LogicalTaskResponse> onSubTaskStatusUpdate(
    LogicalTaskContext context,
    TaskStatusUpdate update,
  ) async {
    final ids = update.task.taskId.split(':');
    final file = int.parse(ids[ids.length - 2]);
    final part = int.parse(ids.last);
    final files = _files(context);
    switch (update.status) {
      case TaskStatus.complete:
        if (files.every((file) => file.isComplete)) {
          return LogicalTaskResponse.complete(context.task);
        }
        if (!files[file].missing().contains(part)) break;
        final error = TaskException('A part has a wrong size');
        return LogicalTaskResponse.fail(context.task, error);
      case TaskStatus.paused:
        return LogicalTaskResponse(taskIdsToResume: [update.task.taskId]);
      case TaskStatus.canceled:
        final request = _request(context, file, part);
        return LogicalTaskResponse(tasksToEnqueue: [request]);
      case TaskStatus.failed || TaskStatus.notFound:
        final error = update.exception ?? TaskHttpException('Not found', 404);
        return LogicalTaskResponse.fail(context.task, error);
      default:
        break;
    }
    return const LogicalTaskResponse();
  }

  List<Map<Object?, Object?>> _data(LogicalTaskContext context) =>
      (context.task.protocolData['files'] as List).cast();

  List<FileParts> _files(LogicalTaskContext context) {
    final folder = context.filePath(context.task);
    return [
      for (final file in _data(context))
        FileParts('$folder/${file['name']}', bytes: file['bytes'] as int),
    ];
  }

  int _totalBytes(List<FileParts> files) =>
      files.fold(0, (sum, file) => sum + file.bytes);

  LogicalSubTaskRequest _request(
    LogicalTaskContext context,
    int file,
    int part,
  ) {
    final files = _files(context);
    return partRequest(
      context.task,
      file: file,
      url: _data(context)[file]['url'] as String,
      parts: files[file],
      part: part,
      totalBytes: _totalBytes(files),
    );
  }
}
