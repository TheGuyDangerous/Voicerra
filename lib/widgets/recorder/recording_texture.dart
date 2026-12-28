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

  String get _key => '${widget.recording.file.path} ${widget.recording.bytes}';

  @override
  void initState() {
    super.initState();
    if (!_known.containsKey(_key)) _load().ignore();
  }

  Future<void> _load() async {
    final key = _key;
    _known[key] = await levelsOfFile(widget.recording.file.path);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: const LinearGradient(
        colors: [Color(0x26000000), Color(0xff000000), Color(0x40000000)],
        stops: [0.2, 0.7, 0.9],
      ).createShader,
      child: Wave(
        levels: _known[_key] ?? const [],
        height: double.infinity,
        progress: widget.progress,
        color: color.withValues(alpha: 0.5),
        restColor: color.withValues(alpha: 0.2),
      ),
    );
  }
}
