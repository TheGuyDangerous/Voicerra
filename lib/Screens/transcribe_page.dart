import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_speech/google_speech.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:iconsax/iconsax.dart';
import 'package:file_picker/file_picker.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:voicerra/Screens/cloud_credentials_page.dart';
import 'package:voicerra/services/cloud_credentials.dart';
import 'package:voicerra/widget/bar_indicator.dart';
import 'package:voicerra/widget/customappbar.dart';

/// Picks a WAV file and returns its bytes, or `null` if cancelled.
typedef AudioPicker = Future<List<int>?> Function();

Future<List<int>?> _pickWavFromStorage() async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: const ['wav'],
  );
  return file?.readAsBytes();
}

class TranscribePage extends StatefulWidget {
  final String title;
  final CloudCredentialsRepository credentials;
  final AudioPicker pickAudio;

  const TranscribePage({
    super.key,
    required this.title,
    this.credentials = const CloudCredentialsRepository(),
    this.pickAudio = _pickWavFromStorage,
  });

  @override
  State<TranscribePage> createState() => _TranscribePageState();
}

class _TranscribePageState extends State<TranscribePage> {
  static const _defaultContent = 'Select any audio from Storage';

  bool isTranscribing = false;
  bool _checkingCredentials = true;
  ServiceAccountKey? _key;
  String content = _defaultContent;

  @override
  void initState() {
    super.initState();
    _loadCredentials();
  }

  Future<void> _loadCredentials() async {
    final key = await widget.credentials.load();
    if (!mounted) return;
    setState(() {
      _key = key;
      _checkingCredentials = false;
      if (key == null) content = _defaultContent;
    });
  }

  Future<void> _openCredentialsSettings() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CloudCredentialsPage(repository: widget.credentials),
      ),
    );
    await _loadCredentials();
  }

  Future<void> transcribe() async {
    // The key may have been removed in Settings since the page was built.
    final key = await widget.credentials.load();
    if (!mounted) return;
    if (key == null) {
      setState(() => _key = null);
      return;
    }

    final audio = await widget.pickAudio();
    if (audio == null || !mounted) return;

    setState(() => isTranscribing = true);
    try {
      final speechToText = SpeechToText.viaServiceAccount(
        ServiceAccount.fromString(key.json),
      );
      final config = RecognitionConfig(
        encoding: AudioEncoding.LINEAR16,
        model: RecognitionModel.basic,
        enableAutomaticPunctuation: true,
        sampleRateHertz: 16000,
        languageCode: 'en-US',
      );
      final response = await speechToText.recognize(config, audio);
      final transcript = response.results
          .where((result) => result.alternatives.isNotEmpty)
          .map((result) => result.alternatives.first.transcript)
          .join('\n');
      if (!mounted) return;
      setState(() {
        content = transcript.isEmpty
            ? 'No speech was recognised in that file.'
            : transcript;
      });
    } catch (error) {
      // Only the type is logged: messages from the auth layer can quote input.
      debugPrint('Online transcription failed: ${error.runtimeType}');
      if (!mounted) return;
      setState(() {
        content =
            'Transcription failed. Check that the Speech-to-Text API is '
            'enabled for ${key.projectId ?? 'the key\'s project'} and that '
            'the key has not been revoked.';
      });
    } finally {
      if (mounted) setState(() => isTranscribing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final panelHeightClosed = MediaQuery.of(context).size.height * 0.3;
    final panelHeightOpen = MediaQuery.of(context).size.height * 0.7;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Stack(
          children: [
            MyAppBar(
              title:
                  "Online\n"
                  "Transcriber",
              onIconTap: _copy,
              iconName: Iconsax.copy,
            ),
            SlidingUpPanel(
              minHeight: panelHeightClosed,
              maxHeight: panelHeightOpen,
              backdropEnabled: true, //darken background if panel is open
              parallaxEnabled: true,
              color: Colors.transparent,
              panel: Container(
                decoration: BoxDecoration(
                  // background color of panel
                  color: Theme.of(context).colorScheme.onSecondary,
                  // rounded corners of panel
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24.0),
                    topRight: Radius.circular(24.0),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const BarIndicator(),
                    Text(
                      'Transcribed Text',
                      style: TextStyle(
                        fontSize: 24.0,
                        fontFamily: 'Raleway',
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        content,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Raleway',
                          fontSize: 24.0,
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              collapsed: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSecondary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24.0),
                    topRight: Radius.circular(24.0),
                  ),
                ),
                child: Column(
                  children: [
                    const BarIndicator(),
                    Center(
                      child: Text(
                        "Swipe Up for more",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontFamily: 'Raleway',
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        content,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Raleway',
                          fontSize: 24.0,
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              body: Column(
                children: [const SizedBox(height: 200), _buildAction(context)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAction(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    if (_checkingCredentials) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: CircularProgressIndicator(),
      );
    }
    if (_key == null) {
      return Padding(
        key: const Key('online-transcription-disabled'),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          color: const Color(0x1acabde4),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.cloud_off, size: 30, color: onSurface),
                const SizedBox(height: 12),
                Text(
                  'Online transcription is off',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontWeight: FontWeight.bold,
                    color: onSurface,
                    fontSize: 17.0,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Add your Google Cloud service-account key in Settings to '
                  'transcribe audio files. Offline transcription on the Home '
                  'tab still works without it.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Raleway', color: onSurface),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _openCredentialsSettings,
                  child: const Text('Add key'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    if (isTranscribing) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 150, vertical: 70),
        child: SizedBox(
          child: LoadingIndicator(
            indicatorType: Indicator.lineScalePulseOutRapid,
            colors: [
              Color(0xffcabde4),
              Colors.deepPurpleAccent,
              Color(0xFFFF0005),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextButton(
        onPressed: transcribe,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            color: const Color(0x1acabde4),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  const SizedBox(width: 35.0),
                  Icon(Iconsax.folder, size: 30, color: onSurface),
                  const SizedBox(width: 25.0),
                  // Flexible so narrow screens wrap instead of overflowing.
                  Flexible(
                    child: Text(
                      'Pick an audio file',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Raleway',
                        fontWeight: FontWeight.bold,
                        color: onSurface,
                        fontSize: 17.0,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _copy() async {
    await Clipboard.setData(ClipboardData(text: content));
    await Fluttertoast.showToast(
      msg: "✓   Copied to Clipboard",
      toastLength: Toast.LENGTH_SHORT,
    );
  }
}
