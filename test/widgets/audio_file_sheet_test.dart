import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/texts/audio_file_sheet.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('says when a file could not be opened', (tester) async {
    final sheet = AudioFileSheet(
      recordings: const [],
      pickAudio: () => throw Exception('not loaded from the cloud'),
    );
    await pumpScreen(tester, Scaffold(body: sheet));
    await tester.tap(find.text('From this device'));
    await tester.pumpAndSettle();
    expect(find.text('The file could not be opened.'), findsOneWidget);
  });
}
