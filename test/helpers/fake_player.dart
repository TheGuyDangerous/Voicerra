import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_driver.dart';

class FakePlayer {
  final bool canPlay;
  final List<int> jumps = [];
  int pauses = 0;
  final Completer<Map<Object?, Object?>> _playback = Completer();
  MockStreamHandlerEventSink? _events;

  FakePlayer({required this.canPlay}) {
    mockChannel('com.ryanheise.audio_session');
    mockChannel('com.ryanheise.just_audio.methods', (call) {
      if (call.method != 'init') return const <Object?, Object?>{};
      _connect((call.arguments as Map)['id'] as String);
      return null;
    });
  }

  void finish() => _playback.complete(const {});

  void _connect(String id) {
    for (final name in ['events', 'data']) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockStreamHandler(
            EventChannel('com.ryanheise.just_audio.$name.$id'),
            MockStreamHandler.inline(
              onListen: (_, events) {
                if (name == 'events') _events = events;
              },
            ),
          );
    }
    mockChannel('com.ryanheise.just_audio.methods.$id', (call) {
      if (call.method == 'load') return _load();
      if (call.method == 'play') return _playback.future;
      if (call.method == 'pause') pauses++;
      if (call.method == 'seek') {
        jumps.add((call.arguments as Map)['position'] as int);
      }
      return const <Object?, Object?>{};
    });
  }

  Map<Object?, Object?> _load() {
    if (!canPlay) throw PlatformException(code: '1', message: 'no audio');
    _events?.success({
      'processingState': 3,
      'updateTime': 0,
      'updatePosition': 0,
      'bufferedPosition': 0,
      'duration': 3000000,
      'currentIndex': 0,
    });
    return {'duration': 3000000};
  }
}
