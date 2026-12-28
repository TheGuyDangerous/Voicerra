import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/recording/trim_range.dart';
import 'package:voicerra/widgets/recording/trim_sheet.dart';

class TrimSheetState extends State<TrimSheet> {
  static const Duration _shortest = Duration(seconds: 1);

  late final Duration _length = widget.player.length;
  RangeValues _part = const RangeValues(0, 1);

  Duration get _start => _length * _part.start;
  Duration get _end => _length * _part.end;
  bool get _canCut => _end - _start >= _shortest && _end - _start < _length;

  @override
  void initState() {
    super.initState();
    widget.player.addListener(_stopAtEnd);
  }

  @override
  void dispose() {
    widget.player.removeListener(_stopAtEnd);
    widget.player.pause();
    super.dispose();
  }

  void _stopAtEnd() {
    if (widget.player.isPlaying && widget.player.position >= _end) {
      widget.player.pause();
    }
  }

  Future<void> _listen() async {
    final player = widget.player;
    if (player.isPlaying) return player.pause();
    await attempt(context, () async {
      await player.jumpTo(_start);
      await player.toggle();
    }, onError: 'This audio could not be played.');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppSheet(
      title: 'Trim',
      subtitle: 'Choose the part to keep. The rest is deleted for good.',
      children: [
        TrimRange(
          player: widget.player,
          part: _part,
          onChanged: (part) => setState(() => _part = part),
        ),
        Text(
          '${formatTime(_start)} to ${formatTime(_end)}, '
          '${formatTime(_end - _start)} stays',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: widget.player,
          builder: (context, _) => ButtonBox(
            child: OutlinedButton(
              onPressed: _listen,
              child: Text(widget.player.isPlaying ? 'Pause' : 'Listen to it'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ButtonBox(
          child: FilledButton(
            onPressed: _canCut
                ? () => Navigator.pop(context, (_start, _end))
                : null,
            child: const Text('Keep this part'),
          ),
        ),
      ],
    );
  }
}
