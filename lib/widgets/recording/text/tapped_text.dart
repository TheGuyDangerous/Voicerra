import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/text_direction.dart';

class TappedText extends StatefulWidget {
  final String text;
  final ValueChanged<int> onTap;

  const TappedText({super.key, required this.text, required this.onTap});

  @override
  State<TappedText> createState() => _TappedTextState();
}

class _TappedTextState extends State<TappedText> {
  final GlobalKey _words = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final direction = directionOf(widget.text);

    return Align(
      alignment: direction == TextDirection.rtl
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: GestureDetector(
        excludeFromSemantics: true,
        onTapUp: (tap) {
          final paragraph = _words.currentContext?.findRenderObject();
          if (paragraph is! RenderParagraph) return;
          final place = paragraph.globalToLocal(tap.globalPosition);
          final letter = min(
            paragraph.getPositionForOffset(place).offset,
            max(widget.text.length - 1, 0),
          );
          final word = paragraph.getWordBoundary(TextPosition(offset: letter));
          widget.onTap(word.start);
        },
        child: Text(widget.text, key: _words, textDirection: direction),
      ),
    );
  }
}
