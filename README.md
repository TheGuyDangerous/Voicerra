![VOICERRA BG](https://user-images.githubusercontent.com/78858516/200359107-34edd439-895b-48db-a1fe-4ac618bc7647.png)

# Voicerra
An all-in-one Open-Source Notes App that deals with your problems, so you don't have to!

[![made-with-flutter](https://img.shields.io/badge/Made%20with-Flutter-1f425f.svg)](https://flutter.dev/) ![Release](https://img.shields.io/github/v/release/TheGuyDangerous/Voicerra) ![Downloads](https://img.shields.io/github/downloads/TheGuyDangerous/Voicerra/total)
[![Build](https://github.com/TheGuyDangerous/Voicerra/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/TheGuyDangerous/Voicerra/actions/workflows/flutter-ci.yml)

### Don't forget to :star: the repo

[![GitHub stars](https://img.shields.io/github/stars/TheGuyDangerous/Voicerra.svg?style=social&label=Star)](https://github.com//TheGuyDangerous/Voicerra) ![GitHub forks](https://img.shields.io/github/forks/TheGuyDangerous/Voicerra.svg?style=social&label=Forks) ![GitHub followers](https://img.shields.io/github/followers/TheGuyDangerous.svg?style=social&label=Follow)



## Download

[<img src="https://img.shields.io/badge/GitHub-181717?logo=github&logoColor=white"
     alt="Download from GitHub"
     height="60">](https://github.com/TheGuyDangerous/Voicerra/releases)
     
[<img src="https://img.shields.io/badge/Google%20Drive-4285F4?style=for-the-badge&logo=googledrive&logoColor=white"
     alt="Download from Google Drive"
     height="40">](https://drive.google.com/drive/folders/1MdVPcMMjAOEnjj0p5Q-xle--GgGQMcTE?usp=share_link)
     
 ---
 ## Features
 
 - A Fully functional stand-alone notes app.
 - A Fully feature-rich Audio recorder.
 - store audio in highest quality in wav format.
 - Turns speech into text on the phone. It listens until you stop it and needs no internet and no key.
 - Writes the text of your recordings and of WAV files too.
 - A full fledged Translator app in itself.
 - Made for students with low multitasking skills who want to make notes quickly while focusing on the teaching itself.
 - Made of foreign students to better translate in different countries.
 - Made for deaf students who are weak at ASL (sign language).
 - Can help in General meeting and group discussions.
 - Ability to directly save the transcriptions within the app in the notes section.
 - Two looks, Calm and Studio, in six colours, dark or light.
 - Impeller engine support for better performance.
 - No Ads


and much more...
Check it yourself :)

## Screenshots



<img src="https://user-images.githubusercontent.com/78858516/200367367-c1ead8a4-32ab-496c-af26-b937217f9492.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200367631-5c48aa06-9bdf-4e05-9c11-605ace81cd31.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200367735-e78d432b-ed69-4c1d-9950-c0d60b6e60d5.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200367927-2d3c8191-37b2-4e1a-8031-c0293e051d54.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200367941-d42b42ae-0b28-4f75-92c4-3fb2ee1a2fc0.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200367973-8d6b50a6-6280-4029-a27f-62646c454c01.png?raw=true" width="32%"><img src="https://user-images.githubusercontent.com/78858516/200368015-4bfcd032-fca3-412d-9be4-acf51af87b37.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200368042-6848f7de-c330-42b0-b09d-f069f6f126c7.png?raw=true" width="32%"> <img src="https://user-images.githubusercontent.com/78858516/200368072-b1952edb-1ecb-40d3-b97f-c96ee1f79b3e.png?raw=true" width="32%"> 


## Building from Source

1. If you don't have Flutter SDK installed, please visit official [Flutter](https://flutter.dev/) site.
2. Fetch latest source code from master branch.

```
git clone https://github.com/TheGuyDangerous/Voicerra.git
```

3. Run the app with Android Studio or VS Code. Or the command line:

```
flutter pub get
flutter run
```

Voicerra needs Flutter 3.50 or newer.

### Speech model

The app downloads its speech model (about 650 MB) once, when you first need it. After that speech becomes text on the phone and no audio leaves it.

- [Nemotron 3.5 ASR Streaming](https://huggingface.co/nvidia/nemotron-3.5-asr-streaming-0.6b) by NVIDIA, OpenMDW-1.1. It writes 28 languages, such as English, Hindi, Chinese, Vietnamese and Spanish.
- [Silero VAD](https://github.com/snakers4/silero-vad), MIT, finds the pauses.

### Voice models

The Voice tab reads a text aloud. It asks for a model when you need it, and then works on the phone.

- [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) by Supertone (139 MB), OpenRAIL-M with rules for its use. 10 voices and 31 languages, Hindi and English too. No Chinese yet.
- [Pocket TTS](https://huggingface.co/kyutai/pocket-tts) by Kyutai (189 MB), CC BY 4.0. It reads English in your own voice.
- [Pocket TTS Hindi](https://huggingface.co/saryps-labs/pocket-tts-hindi) by Saryps Labs (229 MB), CC BY 4.0. It reads Hindi in your own voice, on Android only for now.

You make your own voice by reading a shown text aloud in the app. The app checks that you said it, and it never takes a file. Every made file carries a tag that a machine made the voice.
- [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx), Apache-2.0, runs both with ONNX Runtime, MIT.

To try the engine on a Mac without a phone, see `tool/speech_check.dart`.

The app icons for Android and iOS are generated from `assets/images/icon.png` with `python3 tool/generate_icons.py`.


---

### Domains Used

1. Flutter
2. NLP(Natural Language Processing)
3. Neutral Network
4. Passing Tree
---


# Requirements
- Android 7 (sdk 24) and above, or iOS 15 and above
- About 1 GB of free storage for the speech model. It runs best with more than 6 GB of memory.
- Connectivity : Internet for the first download of the speech model and for the translator
- Device permission :
                      1. Microphone🎙
                      2. Bluetooth

Logic
---

![Image](assets/images/readme2.png)

---
### Refer this
[BEHIND THE SCENES][link]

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

See the [GNU General Public License](https://github.com/TheGuyDangerous/Voicerra/blob/main/LICENSE) for more details.

## Contribute

Contributions are welcome. Please read our [contributing guidelines](https://github.com/TheGuyDangerous/Voicerra/blob/main/CONTRIBUTING.md) before contributing.

## Facing any Issue?

Have a look at some [common Issues](https://github.com/TheGuyDangerous/Voicerra/wiki/Common-Issues) that you might face. If your problem is not there, feel free to open an Issue :)

## What's New

To read full changelog visit the [project page](https://github.com/TheGuyDangerous/projects/1)

[link]: https://www.canva.com/design/DAFL7VmlLGM/Qyu6yU-HWp938SKF7U_48Q/view?utm_content=DAFL7VmlLGM&utm_campaign=designshare&utm_medium=link2&utm_source=sharebutton


