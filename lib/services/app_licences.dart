import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const Map<String, String> _files = {
  'Speech model: Nemotron 3.5': 'nemotron-3.5',
  'Speech model: Tiny ASR': 'tiny-asr',
  'Speech model: Silero VAD': 'silero-vad',
  'Voice model: Supertonic 3': 'supertonic-3',
  'Translation model: Hy-MT3 1.8B': 'hy-mt3',
  'Translation engine: llama.cpp': 'llama-cpp',
  'Fonts: Bebas Neue and Raleway': 'fonts',
};
const String _pocket =
    'Pocket TTS by Kyutai, https://huggingface.co/kyutai/pocket-tts\n\n'
    'Pocket TTS Hindi by Saryps Labs, '
    'https://huggingface.co/saryps-labs/pocket-tts-hindi\n\n'
    'English encoder exported by KevinAHM, '
    'https://huggingface.co/KevinAHM/pocket-tts-onnx\n\n'
    'Both models are used in ONNX format with smaller numbers (int8). '
    'Licence: Creative Commons Attribution 4.0 International (CC BY 4.0), '
    'https://creativecommons.org/licenses/by/4.0/\n\n'
    'Use a voice only with the consent of its speaker.';

Stream<LicenseEntry> appLicences() async* {
  yield const LicenseEntryWithLineBreaks(['Voice model: Pocket TTS'], _pocket);
  for (final MapEntry(key: name, value: file) in _files.entries) {
    final text = await rootBundle.loadString('assets/licences/$file.txt');
    yield LicenseEntryWithLineBreaks([name], text);
  }
}

Future<Map<String, List<LicenseEntry>>> licencesByName() async {
  final found = <String, List<LicenseEntry>>{};
  await for (final licence in LicenseRegistry.licenses) {
    for (final name in licence.packages) {
      found.putIfAbsent(name, () => []).add(licence);
    }
  }
  return {for (final name in found.keys.toList()..sort()) name: found[name]!};
}
