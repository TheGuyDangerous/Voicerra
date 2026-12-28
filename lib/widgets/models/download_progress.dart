import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/utils/format.dart';

class DownloadProgress extends StatelessWidget {
  final PhoneModel model;
  final DownloadState state;
  final ModelDownloads downloads;

  const DownloadProgress({
    super.key,
    required this.model,
    required this.state,
    required this.downloads,
  });

  String get _label {
    if (state.isChecking) return 'Checking the files';
    if (state.isPaused) return 'Paused';
    if (state.receivedBytes == 0) {
      return state.requiresWifi ? 'Waiting for Wi-Fi' : 'Starting';
    }
    return '${formatFileSize(state.receivedBytes)} of '
        '${formatFileSize(model.bytes)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fraction = state.receivedBytes / model.bytes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
          backgroundColor: theme.colorScheme.outlineVariant,
          value: state.isChecking ? null : fraction,
        ),
        const SizedBox(height: 12),
        Text(_label, style: theme.textTheme.titleSmall),
        const SizedBox(height: 16),
        if (!state.isChecking)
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
      ],
    );
  }
}
