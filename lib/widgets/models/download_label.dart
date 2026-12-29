import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/utils/format.dart';

class DownloadLabel extends StatefulWidget {
  static const Duration patience = Duration(seconds: 20);

  final PhoneModel model;
  final DownloadState state;

  const DownloadLabel({super.key, required this.model, required this.state});

  @override
  State<DownloadLabel> createState() => _DownloadLabelState();
}

class _DownloadLabelState extends State<DownloadLabel> {
  Timer? _timer;
  bool _isStill = false;

  @override
  void initState() {
    super.initState();
    _watch();
  }

  @override
  void didUpdateWidget(DownloadLabel oldWidget) {
    super.didUpdateWidget(oldWidget);
    final (old, now) = (oldWidget.state, widget.state);
    if (old.receivedBytes == now.receivedBytes && old.step == now.step) return;
    _isStill = false;
    _watch();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _watch() {
    _timer?.cancel();
    _timer = Timer(
      DownloadLabel.patience,
      () => setState(() => _isStill = true),
    );
  }

  String get _label {
    final state = widget.state;
    if (state.isChecking) return 'Checking the files';
    if (state.isPaused) return 'Paused';
    if (_isStill) {
      final wanted = state.requiresWifi ? 'Wi-Fi' : 'the internet';
      return 'Waiting for $wanted. It goes on by itself.';
    }
    if (state.receivedBytes == 0) {
      return state.requiresWifi ? 'Waiting for Wi-Fi' : 'Starting';
    }
    return '${formatFileSize(state.receivedBytes)} of '
        '${formatFileSize(widget.model.bytes)}';
  }

  @override
  Widget build(BuildContext context) {
    return Text(_label, style: Theme.of(context).textTheme.titleSmall);
  }
}
