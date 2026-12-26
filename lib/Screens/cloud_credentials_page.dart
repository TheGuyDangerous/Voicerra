import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:voicerra/services/cloud_credentials.dart';

/// Reads a key file picked by the user, or returns `null` if cancelled.
typedef KeyFilePicker = Future<String?> Function();

Future<String?> _pickKeyFileFromStorage() async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: const ['json'],
  );
  if (file == null) return null;
  return utf8.decode(await file.readAsBytes());
}

/// Settings screen where the user supplies the Google Cloud service-account
/// key used for online transcription.
class CloudCredentialsPage extends StatefulWidget {
  const CloudCredentialsPage({
    super.key,
    this.repository = const CloudCredentialsRepository(),
    this.pickKeyFile = _pickKeyFileFromStorage,
  });

  final CloudCredentialsRepository repository;
  final KeyFilePicker pickKeyFile;

  @override
  State<CloudCredentialsPage> createState() => _CloudCredentialsPageState();
}

class _CloudCredentialsPageState extends State<CloudCredentialsPage> {
  final _controller = TextEditingController();
  ServiceAccountKey? _current;
  String? _error;
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final key = await widget.repository.load();
    if (!mounted) return;
    setState(() {
      _current = key;
      _loading = false;
    });
  }

  Future<void> _save(String input) async {
    setState(() => _busy = true);
    final result = await widget.repository.save(input);
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (result) {
        case ValidServiceAccountKey(:final key):
          _current = key;
          _error = null;
          // Do not leave the private key on screen.
          _controller.clear();
        case InvalidServiceAccountKey(:final message):
          _error = message;
      }
    });
    if (result is ValidServiceAccountKey) {
      _showSnackBar('Key saved. Online transcription is on.');
    }
  }

  Future<void> _import() async {
    final String? contents;
    try {
      contents = await widget.pickKeyFile();
    } on FormatException {
      setState(() => _error = 'That file is not a UTF-8 text file.');
      return;
    }
    if (contents == null || !mounted) return;
    await _save(contents);
  }

  Future<void> _remove() async {
    setState(() => _busy = true);
    await widget.repository.clear();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _current = null;
    });
    _showSnackBar('Key removed. Online transcription is off.');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = TextStyle(color: colors.onSurface, fontFamily: 'Raleway');

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        title: const Text('Online transcription'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Online transcription sends audio to Google Cloud '
                  'Speech-to-Text using your own service-account key. The key '
                  'is stored encrypted on this device and is only used to sign '
                  'in to Google. Offline transcription on the Home tab works '
                  'without it.',
                  style: textStyle,
                ),
                const SizedBox(height: 20),
                Card(
                  child: ListTile(
                    key: const Key('credentials-status'),
                    leading: Icon(
                      _current == null ? Icons.cloud_off : Icons.cloud_done,
                    ),
                    title: Text(
                      _current == null ? 'No key configured' : 'Key configured',
                    ),
                    subtitle: _current == null
                        ? const Text('Online transcription is off.')
                        : Text(
                            [
                              _current!.clientEmail,
                              if (_current!.projectId != null)
                                'Project: ${_current!.projectId}',
                            ].join('\n'),
                          ),
                    trailing: _current == null
                        ? null
                        : TextButton(
                            onPressed: _busy ? null : _remove,
                            child: const Text('Remove'),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  key: const Key('credentials-input'),
                  controller: _controller,
                  minLines: 4,
                  maxLines: 8,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.multiline,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: _current == null
                        ? 'Service-account key (JSON)'
                        : 'Replace key (JSON)',
                    hintText: '{"type": "service_account", ...}',
                    errorText: _error,
                    errorMaxLines: 4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : _import,
                        icon: const Icon(Icons.file_open_outlined),
                        label: const Text('Import file'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _busy ? null : () => _save(_controller.text),
                        child: const Text('Save key'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Create a key in the Google Cloud console under IAM & Admin '
                  '> Service accounts > Keys, with the Speech-to-Text API '
                  'enabled for the project. Use a dedicated account you can '
                  'revoke at any time.',
                  style: textStyle.copyWith(fontSize: 12),
                ),
              ],
            ),
    );
  }
}
