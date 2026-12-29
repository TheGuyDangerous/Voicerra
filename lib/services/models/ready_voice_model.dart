import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';

const String _folder =
    'https://huggingface.co/csukuangfj2/'
    'sherpa-onnx-supertonic-3-tts-int8-2026-05-11/'
    'resolve/cca5a0e6c96e1d2c720986bf7e75fcc81dee3ae4';

const PhoneModel readyVoiceModel = PhoneModel(
  id: 'supertonic-3',
  name: 'Supertonic 3',
  icon: Iconsax.volume_high_copy,
  use: 'Text to voice',
  about: 'Supertonic 3, 10 voices, 31 languages',
  purpose:
      'To read a text aloud, this device needs a voice model. '
      'After that it works without internet.',
  files: [
    ModelFile(
      name: 'duration_predictor.int8.onnx',
      url: '$_folder/duration_predictor.int8.onnx',
      bytes: 3700147,
      sha256:
          'c3eb91414d5ff8a7a239b7fe9e34e7e2bf8a8140d8375ffb14718b1c639325db',
    ),
    ModelFile(
      name: 'text_encoder.int8.onnx',
      url: '$_folder/text_encoder.int8.onnx',
      bytes: 36416150,
      sha256:
          'c7befd5ea8c3119769e8a6c1486c4edc6a3bc8365c67621c881bbb774b9902ff',
    ),
    ModelFile(
      name: 'vector_estimator.int8.onnx',
      url: '$_folder/vector_estimator.int8.onnx',
      bytes: 78400833,
      sha256:
          '20cd86fa5c6effedfda0e7cffe5b0569ca401c440a0c3a1d72bf39286c0db3fd',
    ),
    ModelFile(
      name: 'vocoder.int8.onnx',
      url: '$_folder/vocoder.int8.onnx',
      bytes: 25991073,
      sha256:
          'e923d60f53f95eb1ce235f1dc33ec56d9c057823c96fa6f8acf98f32b0da6152',
    ),
    ModelFile(
      name: 'tts.json',
      url: '$_folder/tts.json',
      bytes: 8253,
      sha256:
          '42078d3aef1cd43ab43021f3c54f47d2d75ceb4e75f627f118890128b06a0d09',
    ),
    ModelFile(
      name: 'unicode_indexer.bin',
      url: '$_folder/unicode_indexer.bin',
      bytes: 262144,
      sha256:
          '8402ca48e5189a8950138580b0fff64db6f072f24ac07cd54ba8b2fbb9883b30',
    ),
    ModelFile(
      name: 'voice.bin',
      url: '$_folder/voice.bin',
      bytes: 517168,
      sha256:
          '67d5209b0ee8ce6c74105ffbe12fe6a7628aea3b4ba2fcb308a4a67938a93ce8',
    ),
  ],
);
