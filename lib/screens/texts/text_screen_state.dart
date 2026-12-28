import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';
import 'package:voicerra/widgets/texts/text_view.dart';

class TextScreenState extends State<TextScreen> {
  List<SpeechPiece> _saved = [];

  @override
  void initState() {
    super.initState();
    if (widget.job == null) _load();
  }

  SavedText get _text => widget.job?.writer.text ?? widget.text;
  List<SpeechPiece> get _pieces =>
      widget.job?.writer.transcript.allPieces ?? _saved;

  Future<void> _load() async {
    await attempt(context, () async {
      final pieces = await widget.library.piecesOf(widget.text);
      if (mounted) setState(() => _saved = pieces);
    }, onError: 'The text could not be opened.');
  }

  Future<void> _share() async {
    final box = context.findRenderObject()! as RenderBox;
    await SharePlus.instance.share(
      ShareParams(
        text: plainText(_pieces),
        subject: _text.heading,
        sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  }

  Future<void> _saveAsNote() async {
    await attempt(context, () async {
      await NotesDatabase.instance.create(
        Note(
          title: _text.heading,
          description: plainText(_pieces),
          createdTime: DateTime.now(),
        ),
      );
      if (mounted) showMessage(context, 'The text is saved in Notes.');
    }, onError: 'The note could not be saved.');
  }

  Future<void> _delete() async {
    final (library, text, pieces) = (widget.library, _text, _pieces);
    await attempt(context, () async {
      await library.delete(text);
      if (!mounted) return;
      showMessage(
        context,
        'The text is deleted.',
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => library.save(text, pieces).ignore(),
        ),
      );
      Navigator.pop(context);
    }, onError: 'The text could not be deleted.');
  }

  @override
  Widget build(BuildContext context) {
    final actions = TextActions(
      onCopy: () => copyToClipboard(plainText(_pieces)),
      onShare: _share,
      onSaveAsNote: _saveAsNote,
      onDelete: _delete,
    );

    return ListenableBuilder(
      listenable: widget.job ?? widget.library,
      builder: (context, _) => TextView(
        text: _text,
        pieces: _pieces,
        job: widget.job,
        actions: actions,
      ),
    );
  }
}
