import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/voice/sound_levels.dart';
import 'package:voicerra/widgets/common/wave.dart';

class SmallWave extends StatefulWidget {
  final String path;
  final double progress;

  const SmallWave({super.key, required this.path, required this.progress});

  @override
  State<SmallWave> createState() => _SmallWaveState();
}

class _SmallWaveState extends State<SmallWave> {
  List<double> _levels = const [0];

  @override
  void initState() {
    super.initState();
    _load().ignore();
  }

  Future<void> _load() async {
    final levels = await levelsOfFile(widget.path);
    if (mounted && levels.isNotEmpty) setState(() => _levels = levels);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 69,
      child: Wave(levels: _levels, height: 28, progress: widget.progress),
    );
  }
}
