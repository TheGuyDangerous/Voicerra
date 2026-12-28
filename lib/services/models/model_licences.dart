import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const String _supertonic = 'assets/licences/supertonic-3.txt';
const String _pocket =
    'Pocket TTS by Kyutai, https://huggingface.co/kyutai/pocket-tts\n\n'
    'Pocket TTS Hindi by Saryps Labs, '
    'https://huggingface.co/saryps-labs/pocket-tts-hindi\n\n'
    'Both models are used in ONNX format with smaller numbers (int8). '
    'Licence: Creative Commons Attribution 4.0 International (CC BY 4.0), '
    'https://creativecommons.org/licenses/by/4.0/\n\n'
    'Use a voice only with the consent of its speaker.';

Stream<LicenseEntry> modelLicences() async* {
  yield const LicenseEntryWithLineBreaks(['Voice model: Pocket TTS'], _pocket);
  yield LicenseEntryWithLineBreaks([
    'Voice model: Supertonic 3',
  ], await rootBundle.loadString(_supertonic));
}
