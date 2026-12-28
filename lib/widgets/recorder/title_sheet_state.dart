import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class TitleSheetState extends State<TitleSheet> {
  late final int _mostLetters = max(30, widget.initial.characters.length);
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: widget.heading,
      children: [
        TextField(
          controller: _controller,
          maxLength: _mostLetters,
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'[\p{L}\p{M}\p{N} _,()-]', unicode: true),
            ),
          ],
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _save(),
          decoration: InputDecoration(labelText: widget.label),
        ),
        const SizedBox(height: 16),
        Row(
          spacing: 20,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ),
            Expanded(
              child: FilledButton(onPressed: _save, child: const Text('Save')),
            ),
          ],
        ),
      ],
    );
  }
}
