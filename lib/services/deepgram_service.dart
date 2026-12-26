import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:sound_stream/sound_stream.dart';
import 'package:web_socket_channel/io.dart';

class DeepgramService {
  static const String _url =
      'wss://api.deepgram.com/v1/listen'
      '?encoding=linear16&sample_rate=16000&language=en-GB';
  static const String _key = String.fromEnvironment('DEEPGRAM_API_KEY');

  IOWebSocketChannel? _socket;
  StreamSubscription<Uint8List>? _microphone;

  bool get hasKey => _key.isNotEmpty;

  Future<void> start({
    required ValueChanged<String> onText,
    required VoidCallback onFailed,
  }) async {
    final socket = IOWebSocketChannel.connect(
      Uri.parse(_url),
      headers: {'Authorization': 'Token $_key'},
    );
    _socket = socket;
    socket.stream.listen(
      (message) {
        final text = readTranscript(message);
        if (text.isNotEmpty) onText(text);
      },
      onError: (_) => onFailed(),
      onDone: () {
        if (_socket == socket) onFailed();
      },
    );
    try {
      await socket.ready;
    } on Exception {
      return;
    }
    if (_socket != socket) return;
    _microphone = microphoneStream().listen(
      socket.sink.add,
      onError: (_) => onFailed(),
    );
  }

  Future<void> stop() async {
    final socket = _socket;
    _socket = null;
    await _microphone?.cancel();
    _microphone = null;
    await socket?.sink.close();
  }

  static String readTranscript(Object? message) {
    if (message is! String) return '';
    final Object? json = jsonDecode(message);
    if (json is! Map<String, dynamic>) return '';
    final channel = json['channel'];
    if (channel is! Map<String, dynamic>) return '';
    final alternatives = channel['alternatives'];
    if (alternatives is! List || alternatives.isEmpty) return '';
    final first = alternatives.first;
    return first is Map ? '${first['transcript'] ?? ''}' : '';
  }
}
