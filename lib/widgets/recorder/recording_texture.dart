import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/services/voice/sound_levels.dart';
import 'package:voicerra/widgets/common/wave.dart';

class RecordingTexture extends StatefulWidget {
  final Recording recording;
  final double progress;

  const RecordingTexture({
    super.key,
    required this.recording,
    this.progress = 0,
  });

  @override
  State<RecordingTexture> createState() => _RecordingTextureState();
}

class _RecordingTextureState extends State<RecordingTexture> {
  static final Map<String, List<double>> _known = {};
  static Future<void> _last = Future.value();

  String get _key => '${widget.recording.file.path} ${widget.recording.bytes}';

  @override
  void initState() {
    super.initState();
    if (!_known.containsKey(_key)) _load().ignore();
  }

  Future<void> _load() async {
    final key = _key;
    final before = _last;
    final done = Completer<void>();
    _last = done.future;
    await before;
    try {
      if (mounted) {
        _known[key] = await levelsOfFile(widget.recording.file.path);
      }
    } finally {
      done.complete();
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return RepaintBoundary(
      child: Wave(
        levels: _known[_key] ?? const [],
        height: double.infinity,
        progress: widget.progress,
        color: color.withValues(alpha: 0.5),
        restColor: color.withValues(alpha: 0.2),
        isFading: true,
      ),
    );
  }
}
