import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/cloud_key.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/transcription_error.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';
import 'package:voicerra/widgets/common/transcript_text.dart';
import 'package:voicerra/widgets/transcribe/transcribe_actions.dart';

class TranscribeScreenState extends State<TranscribeScreen> {
  CloudKey? _key;
  bool _isReady = false;
  bool _isTranscribing = false;
  String _text = 'Select any audio from Storage';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Visibility.of(context)) _loadKey();
  }

  Future<void> _loadKey() async {
    final key = await const CloudKeyService().load();
    if (!mounted) return;
    setState(() {
      _key = key;
      _isReady = true;
    });
  }

  Future<void> _pickFile() async => _transcribe(await widget.pickAudio());

  Future<void> _transcribe(File? recording) async {
    await _loadKey();
    final key = _key;
    if (recording == null || key == null || !mounted) return;
    setState(() => _isTranscribing = true);
    final lines = <String>[];
    try {
      await for (final text in widget.speech.transcribe(key, recording)) {
        if (!mounted) return;
        if (text.isNotEmpty) lines.add(text);
        if (lines.isNotEmpty) setState(() => _text = lines.join('\n'));
      }
      if (lines.isEmpty) lines.add('No speech was recognised in that file.');
    } catch (error) {
      lines.add(transcriptionError(error));
    }
    if (!mounted) return;
    setState(() {
      _text = lines.join('\n');
      _isTranscribing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SlidingPanel(
        body: Column(
          children: [
            PageHeader(
              title: 'Online\nTranscriber',
              trailing: HeaderButton(
                icon: Iconsax.copy_copy,
                tooltip: 'Copy text',
                onTap: () => copyToClipboard(_text),
              ),
            ),
            if (_isReady)
              Expanded(
                child: TranscribeActions(
                  hasKey: _key != null,
                  isTranscribing: _isTranscribing,
                  onKeyChanged: _loadKey,
                  onPickFile: _pickFile,
                  onRecordingPicked: _transcribe,
                ),
              ),
          ],
        ),
        children: [
          TranscriptHeader(text: _text),
          TranscriptText(text: _text),
        ],
      ),
    );
  }
}
