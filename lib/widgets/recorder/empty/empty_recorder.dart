import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/recorder/empty/calm_empty_recorder.dart';
import 'package:voicerra/widgets/recorder/empty/free_space.dart';
import 'package:voicerra/widgets/recorder/empty/record_hint.dart';
import 'package:voicerra/widgets/recorder/empty/recorder_motion.dart';
import 'package:voicerra/widgets/recorder/empty/studio_empty_recorder.dart';
import 'package:voicerra/widgets/recorder/record_button.dart';

class EmptyRecorder extends StatelessWidget {
  static const String _title = 'Nothing recorded yet';
  static const String _text = 'Record a talk and get its text too.';

  final VoidCallback onRecord;

  const EmptyRecorder({super.key, required this.onRecord});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Recorder',
      button: RecordButton(onTap: onRecord),
      sliver: FreeSpace(
        below: MediaQuery.paddingOf(context).bottom + 24,
        child: RecorderMotion(
          builder: (motion) => Column(
            children: [
              RecordHint(motion: motion),
              const SizedBox(height: 8),
              Expanded(
                child: ByLook(
                  calm: CalmEmptyRecorder(
                    motion: motion,
                    title: _title,
                    text: _text,
                  ),
                  studio: StudioEmptyRecorder(
                    motion: motion,
                    title: _title,
                    text: _text,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      children: const [],
    );
  }
}
