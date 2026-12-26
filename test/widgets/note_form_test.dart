import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/notes/note_form.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('a long note still needs a title', (tester) async {
    final formKey = GlobalKey<FormState>();
    final description = TextEditingController(text: 'line\n' * 120);
    addTearDown(description.dispose);
    final title = TextEditingController();
    addTearDown(title.dispose);
    await pumpScreen(
      tester,
      Scaffold(
        body: Form(
          key: formKey,
          child: NoteForm(title: title, description: description),
        ),
      ),
    );

    await tester.drag(find.byType(NoteForm), const Offset(0, -2500));
    await tester.pump();

    expect(formKey.currentState!.validate(), isFalse);
  });
}
