import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/models/download_choice.dart';

class DownloadChoiceState extends State<DownloadChoice> {
  bool _requiresWifi = true;
  int? _freeBytes;

  @override
  void initState() {
    super.initState();
    _loadFreeSpace();
  }

  Future<void> _loadFreeSpace() async {
    final freeBytes = await widget.downloads.storage.freeBytes();
    if (mounted) setState(() => _freeBytes = freeBytes);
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
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text('Only on Wi-Fi', style: theme.textTheme.titleMedium),
          subtitle: Text(
            freeBytes == null
                ? 'It is loaded once.'
                : '${formatFileSize(freeBytes)} free on this device.',
            style: theme.textTheme.bodyMedium,
          ),
          value: _requiresWifi,
          onChanged: (value) => setState(() => _requiresWifi = value),
        ),
        const SizedBox(height: 16),
        ButtonBox(
          child: FilledButton(
            onPressed: _download,
            child: Text('Download $size'),
          ),
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: Text('Not now', style: theme.textTheme.titleMedium),
        ),
      ],
    );
  }
}
