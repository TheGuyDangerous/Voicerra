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
    final fraction = state.receivedBytes / model.bytes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(value: state.isChecking ? null : fraction),
        const SizedBox(height: 12),
        Text(_label),
        if (!state.isChecking)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => downloads.delete(model),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => state.isPaused
                    ? downloads.resume(model)
                    : downloads.pause(model),
                child: Text(state.isPaused ? 'Continue' : 'Pause'),
              ),
            ],
          ),
      ],
    );
  }
}
