import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/home/following_scroll.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';
import 'package:voicerra/widgets/notes/note_view.dart';

class NoteScreenState extends State<NoteScreen> {
  final FollowingScroll _scroll = FollowingScroll();
  late final NotesLibrary _library = widget.library ?? NotesLibrary.instance;
  late final AppLifecycleListener _lifecycle;
  late final NoteController _controller = NoteController(
    widget.note ?? Note.now(),
    library: _library,
    listening: widget.listening ?? _phoneListening(),
    onFailed: _say,
  );

  static ListeningController _phoneListening() => ListeningController(
    engine: phoneSpeech,
    microphone: Microphone(),
    library: TextLibrary.instance,
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(_followText);
    _lifecycle = AppLifecycleListener(onHide: _leave);
    if (!widget.startsListening) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _toggleListening());
  }

  @override
  void dispose() {
    _controller.removeListener(_followText);
    Future.microtask(_controller.close);
    _lifecycle.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _say(String message) {
    if (mounted) showMessage(context, message);
  }

  void _followText() {
    if (_controller.isListening) _scroll.follow();
  }

  void _leave() {
    _controller.listening.stop();
    _controller.save();
  }

  Future<void> _toggleListening() async {
    if (_controller.isListening) return _controller.listening.stop();
    FocusManager.instance.primaryFocus?.unfocus();
    if (!await askForSpeechModel(context, widget.downloads)) return;
    if (!mounted || isAppHidden) return;
    if (!await askForMicrophone(context) || !mounted || isAppHidden) return;
    await _controller.startListening();
  }

  Future<void> _delete() async {
    await attempt(context, () async {
      await _controller.delete();
      if (!mounted) return;
      final (library, note) = (_library, _controller.note);
      if (!note.isEmpty) {
        final undo = SnackBarAction(
          label: 'Undo',
          onPressed: () => library.save(note).ignore(),
        );
        showMessage(context, 'The note is deleted.', action: undo);
      }
      Navigator.pop(context);
    }, onError: 'The note could not be deleted.');
  }

  String get _text => _controller.words.text;

  @override
  Widget build(BuildContext context) {
    return NoteView(
      controller: _controller,
      scroll: _scroll,
      isNew: widget.note == null && !widget.startsListening,
      actions: NoteActions(
        onListen: _toggleListening,
        onCopy: () => copyToClipboard(_text),
        onShare: () => shareText(context, _text, title: _controller.title.text),
        onStar: _controller.toggleImportant,
        onDelete: _delete,
      ),
    );
  }
}
