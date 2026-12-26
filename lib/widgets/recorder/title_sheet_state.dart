import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class TitleSheetState extends State<TitleSheet> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return SafeArea(
      minimum: EdgeInsets.fromLTRB(24, 0, 24, 24 + keyboardHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.heading, style: theme.textTheme.titleLarge),
          TextField(
            controller: _controller,
            maxLength: 30,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'[\p{L}\p{M}\p{N} ]', unicode: true),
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
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
