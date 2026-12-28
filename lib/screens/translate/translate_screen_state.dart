import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:translator/translator.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/translate/translate_input.dart';

class TranslateScreenState extends State<TranslateScreen> {
  static const String _placeholder = 'Translate';

  final TextEditingController _controller = TextEditingController();
  String _translated = _placeholder;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _translate(String text) async {
    String translated = _placeholder;
    if (text.trim().isNotEmpty) {
      try {
        translated = (await text.translate()).text;
      } on Exception {
        translated = 'Translation failed. Check your connection.';
      }
    }
    if (!mounted || text != _controller.text) return;
    setState(() => _translated = translated);
  }

  void _copy() {
    if (_translated != _placeholder) copyToClipboard(_translated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: 'Translation',
              trailing: HeaderButton(
                icon: Iconsax.copy_copy,
                tooltip: 'Copy translation',
                onTap: _copy,
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  TranslateInput(
                    controller: _controller,
                    onChanged: _translate,
                  ),
                  const Divider(height: 32),
                  SelectableText(
                    _translated,
                    style: theme.textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
