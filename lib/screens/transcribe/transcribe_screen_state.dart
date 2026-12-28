import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/file_transcriber.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';
import 'package:voicerra/widgets/common/transcript_text.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/transcribe/transcribe_actions.dart';

class TranscribeScreenState extends State<TranscribeScreen> {
  late final FileTranscriber _transcriber = FileTranscriber(
    widget.engine ?? phoneSpeech,
  );

  @override
  void dispose() {
    _transcriber.dispose();
    super.dispose();
  }

  Future<void> _transcribe(File? recording) async {
    if (recording == null || !mounted) return;
    if (!await askForSpeechModel(context, widget.downloads)) return;
    await _transcriber.start(recording);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: ListenableBuilder(
        listenable: _transcriber,
        builder: (context, _) => SlidingPanel(
          body: Column(
            children: [
              PageHeader(
                title: 'Audio\nTranscriber',
                trailing: HeaderButton(
                  icon: Iconsax.copy_copy,
                  tooltip: 'Copy text',
                  onTap: () => copyToClipboard(_transcriber.text),
                ),
              ),
              Expanded(
                child: TranscribeActions(
                  progress: _transcriber.progress,
                  onStop: _transcriber.stop,
                  onPickFile: () async => _transcribe(await widget.pickAudio()),
                  onRecordingPicked: _transcribe,
                ),
              ),
            ],
          ),
          children: [
            TranscriptHeader(text: _transcriber.text),
            for (final paragraph in _transcriber.paragraphs)
              TranscriptText(text: paragraph),
          ],
        ),
      ),
    );
  }
}
