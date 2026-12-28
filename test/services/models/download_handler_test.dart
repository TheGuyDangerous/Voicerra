import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/download_handler.dart';
import 'package:voicerra/services/models/download_task.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  final handler = downloadHandler();
  late Directory support;
  late LogicalTaskContext context;

  setUp(() {
    support = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => support.deleteSync(recursive: true));
    context = LogicalTaskContext(
      task: modelTask(tinyModel, requiresWifi: true),
      state: const {},
      activeSubTaskIds: const [],
      workingDirectoryRelativePath: 'work',
      baseDirectories: {BaseDirectory.applicationSupport: support.path},
    );
  });

  void writePart(String file, int bytes) {
    File('${support.path}/models/tiny/$file.parts/0')
      ..createSync(recursive: true)
      ..writeAsBytesSync(List.filled(bytes, 1));
  }

  Future<LogicalTaskResponse> report(int file, TaskStatus status) {
    final task = DownloadTask(
      taskId: 'tiny:$file:0',
      url: 'https://example.com',
    );
    return handler.onSubTaskStatusUpdate(
      context,
      TaskStatusUpdate(task, status),
    );
  }

  test('asks only for what is missing', () async {
    writePart('words.onnx', 2000);

    final response = await handler.onStart(context);

    final task = response.tasksToEnqueue!.single.task;
    expect(task.url, 'https://example.com/voice.onnx');
    expect(task.headers['Range'], 'bytes=0-1999');
    expect(task.directory, 'models/tiny/voice.onnx.parts');
    expect(task.requiresWiFi, isTrue);
    expect(response.progress, 0.5);
  });

  test('is done after the last file', () async {
    writePart('words.onnx', 2000);
    var response = await report(0, TaskStatus.complete);
    expect(response.statusUpdate, isNull);

    writePart('voice.onnx', 2000);
    response = await report(1, TaskStatus.complete);
    expect(response.statusUpdate!.status, TaskStatus.complete);
  });

  test('refuses a part of another size and repeats a stopped one', () async {
    writePart('words.onnx', 100);

    final wrong = await report(0, TaskStatus.complete);
    final stopped = await report(1, TaskStatus.canceled);

    expect(wrong.statusUpdate!.status, TaskStatus.failed);
    expect(stopped.tasksToEnqueue!.single.task.taskId, 'tiny:1:0');
  });
}
