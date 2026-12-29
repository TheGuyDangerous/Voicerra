import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:voicerra/models/model_file.dart';
import 'package:voicerra/models/phone_model.dart';

const PhoneModel translationModel = PhoneModel(
  id: 'hy-mt3',
  name: 'Hy-MT3',
  icon: Iconsax.translate_copy,
  use: 'Translation',
  about: 'Hy-MT3, 102 languages',
  purpose:
      'To translate a text, this device needs one more model. '
      'After that it works without internet. '
      'It runs best with 6 GB of memory or more.',
  files: [
    ModelFile(
      name: 'Hy-MT3-1.8B-TQ2_0.gguf',
      url:
          'https://github.com/TheGuyDangerous/Voicerra/releases/download/'
          'models-1/Hy-MT3-1.8B-TQ2_0.gguf',
      bytes: 606564448,
      sha256:
          '22620b059bb0dd1c8a36ed2726ea08b4bf81819a7c507c180c7c27a1982c38ac',
    ),
  ],
);
