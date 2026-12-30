import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/home/following_scroll.dart';
import 'package:voicerra/screens/home/phone_listening.dart';
import 'package:voicerra/screens/notes/delete_note.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/notes/offer_to_save.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';
import 'package:voicerra/widgets/notes/note_view.dart';

class NoteScreenState extends State<NoteScreen> {
  final FollowingScroll _scroll = FollowingScroll();
  late final NotesLibrary _library = widget.library ?? NotesLibrary.instance;
  late final AppLifecycleListener _lifecycle;
  late OverlayState _overlay;
  late final NoteController _controller = NoteController(
    widget.note ?? Note.now(),
    library: _library,
    listening: widget.listening ?? phoneListening(),
    onFailed: _say,
    onLost: (note) => offerToSave(_overlay, _library, note),
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(_followText);
    _lifecycle = AppLifecycleListener(onHide: _controller.leave);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.startsListening) _toggleListening();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _overlay = Overlay.of(context, rootOverlay: true);
    if (!Visibility.of(context)) Future.microtask(_controller.leave);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) renameOpenEntry(context, _controller.note.id);
    });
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

  Future<void> _toggleListening() async {
    if (_controller.isListening) return _controller.listening.stop();
    FocusManager.instance.primaryFocus?.unfocus();
    if (!await askForSpeechModel(context, widget.downloads)) return;
    if (!mounted || isAppHidden) return;
    if (!await askForMicrophone(context) || !mounted || isAppHidden) return;
    await _controller.startListening();
  }

  String get _text => _controller.fields.words.text;

  @override
  Widget build(BuildContext context) {
    return NoteView(
      controller: _controller,
      scroll: _scroll,
      isNew: widget.note == null && !widget.startsListening,
      actions: NoteActions(
        onListen: _toggleListening,
        onRead: () => openVoice(context, _controller.fields.title.text, _text),
        onCopy: () => copyToClipboard(_text),
        onShare: () =>
            shareText(context, _text, title: _controller.fields.title.text),
        onStar: _controller.toggleImportant,
        onDelete: () => deleteNote(context, _controller),
      ),
    );
  }
}
