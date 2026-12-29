import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';

const String _nemotron =
    'https://huggingface.co/csukuangfj2/'
    'sherpa-onnx-nemotron-3.5-asr-streaming-0.6b-560ms-int8-2026-06-11/'
    'resolve/ab43d895f5985b1bbab8b6eac8607fcdc05343f3';
const String _silero =
    'https://huggingface.co/csukuangfj/vad/'
    'resolve/fba88cd2e921609e7675c3aaf51e0b9b295da4bc';

const PhoneModel speechModel = PhoneModel(
  id: 'nemotron-3.5-streaming',
  name: 'Nemotron 3.5',
  icon: Iconsax.microphone_copy,
  use: 'Speech to text',
  about: 'Nemotron 3.5, 28 languages',
  purpose:
      'To write what you say, this device needs a speech model. '
      'After that it works without internet. '
      'It runs best with more than 6 GB of memory.',
  files: [
    ModelFile(
      name: 'encoder.int8.onnx',
      url: '$_nemotron/encoder.int8.onnx',
      bytes: 657601403,
      sha256:
          '012e9321373af99021415e0b0eb3ec827b4be3153be6f30d9b448fe65e896e68',
    ),
    ModelFile(
      name: 'decoder.int8.onnx',
      url: '$_nemotron/decoder.int8.onnx',
      bytes: 14978075,
      sha256:
          '19f9c98fc6d0a2c33a65a43b36fdb2e914c26c0aa9764be3aebc502a1e982fb0',
    ),
    ModelFile(
      name: 'joiner.int8.onnx',
      url: '$_nemotron/joiner.int8.onnx',
      bytes: 9504438,
      sha256:
          '4101c7c679a0bc30483794b27a059e34e79232aa2068d78d51231a22c8b0d7ce',
    ),
    ModelFile(
      name: 'tokens.txt',
      url: '$_nemotron/tokens.txt',
      bytes: 131440,
      sha256:
          '729cc103155bafa785f9cd45746cd41cabe97eab7182fc04d594129587958f8a',
    ),
    ModelFile(
      name: 'silero_vad.onnx',
      url: '$_silero/silero_vad.onnx',
      bytes: 1807522,
      sha256:
          'a35ebf52fd3ce5f1469b2a36158dba761bc47b973ea3382b3186ca15b1f5af28',
    ),
  ],
);
