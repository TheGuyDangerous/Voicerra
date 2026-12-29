import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';

const String _folder =
    'https://huggingface.co/csukuangfj2/'
    'sherpa-onnx-pocket-tts-int8-2026-01-26/'
    'resolve/4145e1e8ec6c81dc73a28641c6ab031ab57ea5b3';
const String _wholeSampleEncoder =
    'https://huggingface.co/KevinAHM/pocket-tts-onnx/'
    'resolve/58a6d00cf13d239b6748cb0769f35c580a8f606c/onnx/mimi_encoder.onnx';

const PhoneModel englishVoiceModel = PhoneModel(
  id: 'pocket-tts-english',
  name: 'Pocket TTS',
  icon: Iconsax.microphone_2_copy,
  use: 'Your voice in English',
  about: 'Pocket TTS, similar to your voice',
  purpose:
      'To read English in your own voice, this device needs one more model. '
      'After that it works without internet.',
  files: [
    ModelFile(
      name: 'lm_main.int8.onnx',
      url: '$_folder/lm_main.int8.onnx',
      bytes: 76341079,
      sha256:
          'bfc0c7e7e3d72864fa3bb2ee499f62f21ddc1474b885f5f3ca570f8be73e787e',
    ),
    ModelFile(
      name: 'lm_flow.int8.onnx',
      url: '$_folder/lm_flow.int8.onnx',
      bytes: 9962530,
      sha256:
          '8d627d235c44a597da908e1085ebe241cbbe358964c502c5a5063d18851a5529',
    ),
    ModelFile(
      name: 'encoder.onnx',
      url: _wholeSampleEncoder,
      bytes: 73165554,
      sha256:
          '360f050cd0b1e1c9e92e25584391a2214cb7574ba16c67ac5f471f9dce8588e4',
    ),
    ModelFile(
      name: 'decoder.int8.onnx',
      url: '$_folder/decoder.int8.onnx',
      bytes: 22693618,
      sha256:
          '12b0857402d31aead94df19d6783b4350d1f740e811f3a3202c70ad89ae11eea',
    ),
    ModelFile(
      name: 'text_conditioner.onnx',
      url: '$_folder/text_conditioner.onnx',
      bytes: 16388343,
      sha256:
          '0b84e837d7bfaf2c896627b03e3f080320309f37f4fc7df7698c644f7ba5e6b1',
    ),
    ModelFile(
      name: 'vocab.json',
      url: '$_folder/vocab.json',
      bytes: 69478,
      sha256:
          '6fb646346cf931016f70c4921aab0900ce7a304b893cb02135c74e294abfea01',
    ),
    ModelFile(
      name: 'token_scores.json',
      url: '$_folder/token_scores.json',
      bytes: 123616,
      sha256:
          '5be2f278caf9b9800741f0fd82bff677f4943ec764c356f907213434b622d958',
    ),
  ],
);
