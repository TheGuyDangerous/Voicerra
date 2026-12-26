import 'package:flutter/services.dart';

const EventChannel _channel = EventChannel('vn.casperpas.sound_stream');

Stream<Uint8List> microphoneStream({int sampleRate = 16000}) {
  return _channel.receiveBroadcastStream(sampleRate).map((chunk) {
    return chunk as Uint8List;
  });
}
