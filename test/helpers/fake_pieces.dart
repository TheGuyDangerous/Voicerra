import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_driver.dart';

class FakePieces {
  final List<String> calls = [];
  late MockStreamHandlerEventSink _events;

  FakePieces() {
    mockChannel('com.ryanheise.audio_session');
    mockChannel('com.ryanheise.just_audio.methods', (call) {
      if (call.method == 'init') {
        _connect((call.arguments as Map)['id'] as String);
      }
      return const <Object?, Object?>{};
    });
  }

  int get loads => calls.where((name) => name == 'load').length;

  Future<void> untilLoaded(int count) async {
    while (loads < count) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    await pumpEventQueue();
  }

  Future<void> end() async {
    _tell(4);
    await pumpEventQueue();
  }

  void _connect(String id) {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final name in ['events', 'data']) {
      messenger.setMockStreamHandler(
        EventChannel('com.ryanheise.just_audio.$name.$id'),
        MockStreamHandler.inline(
          onListen: (_, events) {
            if (name == 'events') _events = events;
          },
        ),
      );
    }
    mockChannel('com.ryanheise.just_audio.methods.$id', (call) {
      calls.add(call.method);
      if (call.method != 'load') return const <Object?, Object?>{};
      _tell(3);
      return {'duration': 1250000};
    });
  }

  void _tell(int state) => _events.success({
    'processingState': state,
    'updateTime': DateTime.now().millisecondsSinceEpoch,
    'updatePosition': state == 4 ? 1250000 : 0,
    'bufferedPosition': 1250000,
    'duration': 1250000,
    'currentIndex': 0,
  });
}
