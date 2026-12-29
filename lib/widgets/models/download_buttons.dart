import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/download_wifi.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/widgets/models/wifi_switch.dart';

class DownloadButtons extends StatelessWidget {
  final PhoneModel model;
  final DownloadState state;
  final ModelDownloads downloads;

  const DownloadButtons({
    super.key,
    required this.model,
    required this.state,
    required this.downloads,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WifiSwitch(
          value: state.requiresWifi,
          subtitle: state.requiresWifi
              ? 'Turn it off to go on with mobile data.'
              : 'Mobile data is used when there is no Wi-Fi.',
          onChanged: (value) => downloads.setRequiresWifi(model, value),
        ),
        const SizedBox(height: 12),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => downloads.delete(model),
                child: const Text('Cancel'),
              ),
            ),
            Expanded(
              child: FilledButton(
                onPressed: () => state.isPaused
                    ? downloads.resume(model)
                    : downloads.pause(model),
                child: Text(state.isPaused ? 'Continue' : 'Pause'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: Text(
            'Close, the download stays',
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
