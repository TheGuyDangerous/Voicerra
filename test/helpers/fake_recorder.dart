import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_driver.dart';
import 'wav_bytes.dart';

class FakeRecorder {
  final Directory folder = Directory.systemTemp.createTempSync('voicerra');
  final Set<String> failing = {};
  late final List<MethodCall> _calls;
  MockStreamHandlerEventSink? _events;
  bool isRunning = false;

  FakeRecorder() {
    addTearDown(() => folder.deleteSync(recursive: true));
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 1});
    mockChannel('plugins.flutter.io/path_provider', (_) => folder.path);
    _allowWakelock();
    _calls = mockChannel('com.llfbandit.record/messages', _answer);
  }

  File get draft => File('${folder.path}/draft.wav');
  Directory get saved => Directory('${folder.path}/audios');
  Iterable<String> get calls => _calls.map((call) => call.method);
  Map<Object?, Object?> get config =>
      _calls.firstWhere((call) => call.method == 'start').arguments as Map;

  void pauseBySystem() => _events?.success(0);

  void endBySystem() {
    _events?.success({'state': 2, 'reason': 'error', 'path': draft.path});
  }

  Object? _answer(MethodCall call) {
    if (failing.contains(call.method)) throw PlatformException(code: 'record');
    switch (call.method) {
      case 'create':
        _listenTo((call.arguments as Map)['recorderId'] as String);
      case 'start':
        draft.writeAsBytesSync(List.filled(44, 0) + List.filled(100, 7));
        _events?.success(1);
      case 'pause':
        _events?.success(0);
      case 'resume':
        _events?.success(1);
      case 'cancel':
        draft.deleteSync();
        _events?.success({'state': 2, 'reason': 'stop'});
      case 'stop':
        draft.writeAsBytesSync(wavBytes(100));
        _events?.success({'state': 2, 'reason': 'stop', 'path': draft.path});
      case 'isRecording':
        return isRunning;
      case 'getAmplitude':
        return {'current': -20.0, 'max': -10.0};
    }
    return null;
  }

  void _allowWakelock() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
          'dev.flutter.pigeon.wakelock_plus_platform_interface'
          '.WakelockPlusApi.toggle',
          (_) async => const StandardMessageCodec().encodeMessage([null]),
        );
  }

  void _listenTo(String recorderId) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockStreamHandler(
          EventChannel('com.llfbandit.record/events/$recorderId'),
          MockStreamHandler.inline(
            onListen: (_, events) {
              _events = events;
            },
          ),
        );
  }
}
