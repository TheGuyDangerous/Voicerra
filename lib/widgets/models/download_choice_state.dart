import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/models/download_choice.dart';

class DownloadChoiceState extends State<DownloadChoice> {
  bool _requiresWifi = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Only on Wi-Fi'),
          value: _requiresWifi,
          onChanged: (value) => setState(() => _requiresWifi = value),
        ),
        const SizedBox(height: 8),
        Row(
          spacing: 20,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Not now'),
              ),
            ),
            Expanded(
              child: FilledButton(
                onPressed: () => widget.onDownload(_requiresWifi),
                child: const Text('Download'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
