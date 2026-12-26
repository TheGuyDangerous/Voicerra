import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/cloud_key.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/cloud_key/cloud_key_actions.dart';
import 'package:voicerra/widgets/cloud_key/cloud_key_input.dart';
import 'package:voicerra/widgets/cloud_key/cloud_key_note.dart';
import 'package:voicerra/widgets/cloud_key/cloud_key_status.dart';

class CloudKeyScreenState extends State<CloudKeyScreen> {
  static const CloudKeyService _service = CloudKeyService();

  final TextEditingController _controller = TextEditingController();
  CloudKey? _key;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadKey();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadKey() async {
    final key = await _service.load();
    if (mounted) setState(() => _key = key);
  }

  Future<void> _save(String input) async {
    try {
      final key = await _service.save(input);
      if (!mounted) return;
      _controller.clear();
      setState(() {
        _key = key;
        _error = null;
      });
      showMessage(context, 'Key saved. Online transcription is on.');
    } on FormatException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }

  Future<void> _import() async {
    final bytes = await widget.pickKeyFile();
    if (bytes != null) await _save(utf8.decode(bytes, allowMalformed: true));
  }

  Future<void> _remove() async {
    await _service.clear();
    if (!mounted) return;
    setState(() => _key = null);
    showMessage(context, 'Key removed. Online transcription is off.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Online transcription')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          const CloudKeyNote(
            'Online transcription sends audio to Google Cloud Speech-to-Text '
            'using your own service-account key. The key is stored encrypted '
            'on this device and is only used to sign in to Google. Offline '
            'transcription on the Home tab works without it.',
          ),
          CloudKeyStatus(cloudKey: _key, onRemove: _remove),
          CloudKeyInput(controller: _controller, error: _error),
          CloudKeyActions(
            onImport: _import,
            onSave: () => _save(_controller.text),
          ),
          const CloudKeyNote(
            'Create a key in the Google Cloud console under IAM & Admin > '
            'Service accounts > Keys, with the Speech-to-Text API enabled for '
            'the project. Use a dedicated account you can revoke at any time.',
          ),
        ],
      ),
    );
  }
}
