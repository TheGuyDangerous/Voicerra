import 'package:flutter/foundation.dart';

class MessageAction {
  final String label;
  final VoidCallback onPressed;

  const MessageAction({required this.label, required this.onPressed});
}
