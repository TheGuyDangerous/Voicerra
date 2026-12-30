import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/texts/delete_text.dart';
import 'package:voicerra/screens/texts/save_as_note.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translation/choose_translation.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';
import 'package:voicerra/widgets/texts/text_view.dart';

class TextScreenState extends State<TextScreen> {
  TextTranslation? _translation;
  bool _isOpened = false;

  @override
  void initState() {
    super.initState();
    widget.job?.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    widget.job?.removeListener(_load);
    _translation?.dispose();
    super.dispose();
  }

  SavedText get _text => widget.job?.writer.text ?? widget.text;
  List<SpeechPiece> get _written =>
      widget.job?.writer.transcript.allPieces ?? [];
  List<SpeechPiece> get _pieces => _translation?.pieces ?? _written;

  Future<void> _load() async {
    if (_isOpened || (widget.job?.isRunning ?? false)) return;
    _isOpened = true;
    await attempt(context, () async {
      final translation = await widget.live.open(_text);
      final isSaved = translation.original.length >= _written.length;
      if (!mounted || !isSaved) return translation.dispose();
      setState(() => _translation = translation);
    }, onError: 'The text could not be opened.');
  }

  void _use(ValueChanged<String> action) {
    final words = plainText(_pieces);
    if (words.isEmpty) return showMessage(context, 'There is no text yet.');
    action(words);
  }

  void _delete() {
    _translation?.cancel();
    deleteText(
      context,
      _text,
      widget.live.library,
      written: _translation?.original ?? _written,
      onDeleted: () => Navigator.pop(context),
    );
  }

  void _translate([SpokenLanguage? language]) =>
      translateText(context, _translation!, widget.live.downloads, language);

  @override
  Widget build(BuildContext context) {
    final translation = _translation;
    final actions = TextActions(
      onRead: () => _use((words) => openVoice(context, _text.heading, words)),
      onCopy: () => _use(copyToClipboard),
      onShare: () =>
          _use((words) => shareText(context, words, title: _text.heading)),
      onSaveAsNote: () => _use((words) => saveAsNote(context, _text, words)),
      onDelete: _delete,
      onReadingLanguage: canTranslate(translation) ? _translate : null,
      onTranslate: () => _translate(translation!.language),
    );

    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.job ?? widget.live.library,
        translation,
      ]),
      builder: (context, _) => TextView(
        text: _text,
        pieces: _pieces,
        job: widget.job,
        translation: translation,
        actions: actions,
      ),
    );
  }
}
