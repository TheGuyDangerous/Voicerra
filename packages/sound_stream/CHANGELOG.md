## 0.5.0
* One call, `microphoneStream`, replaces `SoundStream`, `RecorderStream` and `PlayerStream`
* iOS: cancelling stops the audio engine, so the microphone is really released
* iOS: Swift Package Manager instead of CocoaPods
* Android: Gradle Kotlin DSL, AGP 9
* The app asks for the microphone permission, not the plugin

## 0.4.0
* Vendored copy updated for Dart 3 / Flutter 3.44
* Android: v2 embedding only (removed `Registrar`), AGP 8 namespace, Java/Kotlin 17
* Android: guard against failed `AudioRecord.read` calls

## 0.3.0
* Migrate to null-safety

## 0.2.0
* Recorder & Player can work simultaneously
* Minor code refactor

## 0.1.0+1
Refactor to match pub.dev's Health suggestions
* Add a dispose method

## 0.1.0

Cross-platform support
* Audio data can be sent from Android to iOS and vice versa.
* Player that receive stream of PCM 16bit sound data in a (Uint8List).
* Added new example: Send data via **WebSocket**
* Fixed some bugs.

## 0.0.1

Initial release
* Provides stream of data from mic (Uint8List).
* Player that receive stream of raw sound data (Uint8List).
* Support both Android and iOS.