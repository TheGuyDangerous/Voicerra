![Voicerra in its two looks, Calm and Studio](docs/pictures/voicerra.png)

# Voicerra

Voicerra writes down what you say, reads texts aloud and keeps your notes. Speech, voices and translation work on the device, without internet and without an account.

![Release](https://img.shields.io/github/v/release/TheGuyDangerous/Voicerra) ![Downloads](https://img.shields.io/github/downloads/TheGuyDangerous/Voicerra/total) [![Build](https://github.com/TheGuyDangerous/Voicerra/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/TheGuyDangerous/Voicerra/actions/workflows/flutter-ci.yml) [![GitHub stars](https://img.shields.io/github/stars/TheGuyDangerous/Voicerra.svg?style=social&label=Star)](https://github.com/TheGuyDangerous/Voicerra)

## Listen

Tap and talk. Choose one of 77 languages or Hinglish, and it listens until you stop it. It also writes the text of an audio file, and it turns every text into one of 102 languages if you want.

![Home, listening and a transcript](docs/pictures/listen.png)

## Voice and notes

- **Voice** reads any text in 31 languages and saves it as an audio file. You can also make a voice of your own, by reading a short text aloud.
- **Notes** can be typed or spoken. They save by themselves, and you can search, star and lock them.
- **Translate** turns a text that you type or paste into one of 102 languages, on the device.
- **Recorder** records in high quality, also with the screen locked, and writes the text by itself. You can set marks, trim, search every word and read a recording in another language.
- **You read** turns a spoken text or the text of an audio file into the language you choose. It starts when you stop talking, and the original is one tap away.

![Voice, notes and one note](docs/pictures/voice-and-notes.png)

![The Recorder: empty, the recordings and one recording](docs/pictures/recorder.png)

## On a tablet

The list stays on the left and what you open stands beside it. The bar moves to the side. [More pictures](docs/TABLET.md)

![Recorder and Home on an iPad, in both looks](docs/pictures/tablet.png)

## Two looks, six colours

Calm puts one sentence at the top of each page. Studio puts everything on cards. Both come in six colours, dark or light. On iOS 26 and later the buttons, the bar and the sheets are made of Liquid Glass.

![The colours](docs/pictures/colours.png)

![Settings and the choice of looks](docs/pictures/settings.png)

## Install

**Android:** take the APK from the [releases](https://github.com/TheGuyDangerous/Voicerra/releases) and open it on the device.

**iPhone and iPad:** there is no version in the App Store. Build it from the source, see below, or sign the unsigned IPA of a release yourself.

You need
- Android 7 or later, or iOS 16.4 or later
- About 40 MB of free storage for each group of spoken languages, and 600 MB for translation. It runs best with more than 6 GB of memory.
- Internet once, to download a model

## Models

Voicerra asks before it downloads a model. After that the model works on the device.

### Speech to text

You choose the language before you talk. Languages come in groups, and the app downloads the group of your language once (30 to 40 MB). A language of another group needs its own download. After that speech becomes text on the device and no audio leaves it.

- [Tiny ASR](https://github.com/dkaraush/tinyasr) by Telegram, Apache 2.0. It writes 77 languages. For Hinglish the app writes its Hindi text in Latin letters.
- [Nemotron 3.5 ASR Streaming](https://huggingface.co/nvidia/nemotron-3.5-asr-streaming-0.6b) by NVIDIA, OpenMDW-1.1, only on old Android phones with a 32-bit system, where Tiny ASR does not run.
- [Silero VAD](https://github.com/snakers4/silero-vad), MIT, finds the pauses.

### Text to voice

The Voice tab reads a text aloud. It asks for a model when you need it, and then works on the device.

- [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) by Supertone (139 MB), OpenRAIL-M with rules for its use. 10 voices and 31 languages, Hindi and English too. No Chinese yet.
- [Pocket TTS](https://huggingface.co/kyutai/pocket-tts) by Kyutai (189 MB), CC BY 4.0. It reads English in your own voice.
- [Pocket TTS Hindi](https://huggingface.co/saryps-labs/pocket-tts-hindi) by Saryps Labs (229 MB), CC BY 4.0. It reads Hindi in your own voice, on Android only for now.

You make your own voice by reading a shown text aloud in the app. The app checks that you said it, and it never takes a file. Every made file carries a tag that a machine made the voice.

### Translation

The app asks for this model when you choose a language to read. Without it every text stays as spoken.

- [Hy-MT3 1.8B](https://huggingface.co/tencent/Hy-MT3-1.8B) by Tencent (578 MB), Apache-2.0. It knows 102 languages. On Android it needs a 64-bit device with Android 9 or later.

### Engines

- [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx), Apache-2.0, runs the speech and voice models with ONNX Runtime, MIT.
- [llama.cpp](https://github.com/ggml-org/llama.cpp), MIT, runs the translation model through [llamadart](https://github.com/leehack/llamadart), MIT.

## Build it yourself

You need [Flutter](https://flutter.dev/) 3.50 or newer.

```
git clone https://github.com/TheGuyDangerous/Voicerra.git
cd Voicerra
flutter pub get
flutter run
```

`tool/speech_check.dart` tries the speech engine on a Mac without a phone, `tool/translation_check.dart` the translation. `python3 tool/generate_icons.py` makes the app icons from the drawings in `tool/icons` (it needs `rsvg-convert` and Pillow).

## Help

Something does not work? Look at the [common issues](https://github.com/TheGuyDangerous/Voicerra/wiki/Common-Issues) or open a [new issue](https://github.com/TheGuyDangerous/Voicerra/issues). To help with the code, read the [contributing guidelines](CONTRIBUTING.md) first.

## License

```
Copyright © 2021 Sannidhya Dubey

Voicerra is a free software licensed under GPL v3.0
It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
```

```
Being Open Source doesn't mean you can just make a copy of the app and upload it on playstore or sell
a closed source copy of the same.
Read the following carefully:
1. Any copy of a software under GPL must be under same license. So you can't upload the app on a closed source
  app repository like PlayStore/AppStore without distributing the source code.
2. You can't sell any copied/modified version of the app under any "non-free" license.
   You must provide the copy with the original software or with instructions on how to obtain original software,
   should clearly state all changes, should clearly disclose full source code, should include same license
   and all copyrights should be retained.

In simple words, You can ONLY use the source code of this app for `Open Source` Project under `GPL v3.0` or later
with all your source code CLEARLY DISCLOSED on any code hosting platform like GitHub, with clear INSTRUCTIONS on
how to obtain the original software, should clearly STATE ALL CHANGES made and should RETAIN all copyrights.
Use of this software under any "non-free" license is NOT permitted.
```

See the [GNU General Public License](https://github.com/TheGuyDangerous/Voicerra/blob/master/LICENSE) for more details.
