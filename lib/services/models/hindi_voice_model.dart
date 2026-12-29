import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';

const String _folder =
    'https://huggingface.co/saryps-labs/pocket-tts-hindi/'
    'resolve/6bff9c1e776bb90c68dd05c2467c62d1ecdf1b51/onnx';

const PhoneModel hindiVoiceModel = PhoneModel(
  id: 'pocket-tts-hindi',
  name: 'Pocket TTS Hindi',
  icon: Iconsax.microphone_2_copy,
  use: 'Your voice in Hindi',
  about: 'Pocket TTS Hindi, similar to your voice',
  purpose:
      'To read Hindi in your own voice, this device needs one more model. '
      'After that it works without internet. '
      'It runs best with more than 6 GB of memory.',
  files: [
    ModelFile(
      name: 'flow_lm_main_int8.onnx',
      url: '$_folder/flow_lm_main_int8.onnx',
      bytes: 151449987,
      sha256:
          'f7592dfc5c74bea1b8d6c8e2d6839806d44d833c4995f6da5bb5bddc20857002',
    ),
    ModelFile(
      name: 'flow_lm_flow_int8.onnx',
      url: '$_folder/flow_lm_flow_int8.onnx',
      bytes: 9935594,
      sha256:
          'a48edf56bafc9874e053700a990395691def264bad0eb6cf152fd520a082545d',
    ),
    ModelFile(
      name: 'mimi_encoder.onnx',
      url: '$_folder/mimi_encoder.onnx',
      bytes: 39259746,
      sha256:
          'f88ed9c97c61b7adf26c1f82a9468196dab5d67387e1332f3f08c720d86f11cd',
    ),
    ModelFile(
      name: 'mimi_decoder_int8.onnx',
      url: '$_folder/mimi_decoder_int8.onnx',
      bytes: 22616918,
      sha256:
          '62f6540215bba4bd1ef6a55423999e2a18fab0d179ead5573edaedf5c8ab5e33',
    ),
    ModelFile(
      name: 'text_conditioner.onnx',
      url: '$_folder/text_conditioner.onnx',
      bytes: 16388310,
      sha256:
          '3f3d7744da63d975ecaf04f131eec28aea1f91dacd9b06a975c863e3391523e2',
    ),
    ModelFile(
      name: 'tokenizer.model',
      url: '$_folder/tokenizer.model',
      bytes: 329232,
      sha256:
          '27e09a7096f9d4912e0642182d421458baeeddbf8f25018e77417bf260535326',
    ),
    ModelFile(
      name: 'bos_before_voice.npy',
      url: '$_folder/bos_before_voice.npy',
      bytes: 4224,
      sha256:
          'c8989f34dfe072c9faf96ce9f836873c7d09b27526187b6c58583260bbbb6aa4',
    ),
  ],
);
