import 'package:flutter/foundation.dart';

class TranslateActions {
  final VoidCallback onTranslate;
  final VoidCallback onStop;
  final VoidCallback onLanguage;
  final VoidCallback onPaste;
  final VoidCallback onRead;
  final VoidCallback onShare;

  const TranslateActions({
    required this.onTranslate,
    required this.onStop,
    required this.onLanguage,
    required this.onPaste,
    required this.onRead,
    required this.onShare,
  });
}
