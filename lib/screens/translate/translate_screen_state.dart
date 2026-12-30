import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_controller.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/services/models/translation_model.dart';
import 'package:voicerra/services/translation/phone_translation.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/languages/translation_language.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/translate/translate_actions.dart';
import 'package:voicerra/widgets/translate/translate_view.dart';

class TranslateScreenState extends State<TranslateScreen> {
  late final TranslateController _controller = TranslateController(
    widget.engine ?? phoneTranslation,
  );

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _translate() async {
    if (_controller.isEmpty) return showMessage(context, 'Write a text first.');
    FocusManager.instance.primaryFocus?.unfocus();
    if (!await askForModel(context, translationModel, widget.downloads)) return;
    if (mounted) await _controller.translate();
  }

  Future<void> _chooseLanguage() async {
    final hadWords = _controller.translation != null;
    final next = await pickTranslationLanguage(context, _controller.language);
    if (next == null || next == _controller.language) return;
    await _controller.chooseLanguage(next);
    if (hadWords && mounted) await _translate();
  }

  @override
  Widget build(BuildContext context) {
    return TranslateView(
      controller: _controller,
      actions: TranslateActions(
        onTranslate: _translate,
        onStop: () => _controller.translation?.cancel(),
        onLanguage: _chooseLanguage,
        onPaste: _controller.paste,
        onRead: () => openVoice(context, '', _controller.translated),
        onShare: () =>
            shareText(context, _controller.translated, title: 'Translation'),
      ),
    );
  }
}
