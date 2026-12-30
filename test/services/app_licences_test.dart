import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/app_licences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every model and font has a licence with its text', () async {
    final licences = await appLicences().toList();

    expect(
      [for (final licence in licences) licence.packages.single],
      [
        'Voice model: Pocket TTS',
        'Speech model: Nemotron 3.5',
        'Speech model: Tiny ASR',
        'Speech model: Silero VAD',
        'Voice model: Supertonic 3',
        'Translation model: Hy-MT3 1.8B',
        'Translation engine: llama.cpp',
        'Fonts: Bebas Neue and Raleway',
      ],
    );
    for (final licence in licences) {
      expect(licence.paragraphs, isNotEmpty);
    }
  });
}
