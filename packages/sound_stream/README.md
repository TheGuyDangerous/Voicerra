# sound_stream

Streams PCM 16 bit mono audio from the microphone, without a file. This is a trimmed copy of [flutter-sound-stream](https://github.com/CasperPas/flutter-sound-stream) for Voicerra: only the recorder is left.

```dart
final microphone = microphoneStream(sampleRate: 16000).listen(socket.sink.add);
await microphone.cancel();
```

Listening opens the microphone, cancelling releases it. Ask for the microphone permission before listening. A failure arrives as a `PlatformException` on the stream.
