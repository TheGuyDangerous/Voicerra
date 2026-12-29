import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/models/download_choice.dart';
import 'package:voicerra/widgets/models/loaded_part.dart';
import 'package:voicerra/widgets/models/wifi_switch.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';

class DownloadChoiceState extends State<DownloadChoice> {
  late bool _requiresWifi = widget.downloads.requiresWifi;
  int? _freeBytes;
  int _received = 0;

  @override
  void initState() {
    super.initState();
    _loadFreeSpace();
  }

  Future<void> _loadFreeSpace() async {
    final freeBytes = await widget.downloads.storage.freeBytes();
    final received = await widget.downloads.receivedOf(widget.model);
    if (!mounted) return;
    setState(() {
      _freeBytes = freeBytes;
      _received = received;
    });
  }

  Future<void> _forget() async {
    if (!await confirmDelete(context, question: loadedPartQuestion)) return;
    await widget.downloads.delete(widget.model);
    await _loadFreeSpace();
  }

  void _download() =>
      widget.downloads.start(widget.model, requiresWifi: _requiresWifi);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final freeBytes = _freeBytes;
    final size = formatFileSize(widget.model.bytes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WifiSwitch(
          value: _requiresWifi,
          subtitle: freeBytes == null
              ? 'It is loaded once.'
              : '${formatFileSize(freeBytes)} free on this device.',
          onChanged: (value) => setState(() => _requiresWifi = value),
        ),
        const SizedBox(height: 16),
        ButtonBox(
          child: FilledButton(
            onPressed: _download,
            child: Text(_received == 0 ? 'Download $size' : 'Continue'),
          ),
        ),
        const SizedBox(height: 4),
        if (_received > 0) LoadedPart(bytes: _received, onDelete: _forget),
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: Text('Not now', style: theme.textTheme.titleMedium),
        ),
      ],
    );
  }
}
