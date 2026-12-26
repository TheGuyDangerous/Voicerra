import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/Screens/cloud_credentials_page.dart';
import 'package:voicerra/Screens/transcribe_page.dart';
import 'package:voicerra/services/cloud_credentials.dart';

import '../helpers/fakes.dart';

void main() {
  late InMemorySecretStore store;
  late CloudCredentialsRepository repository;
  late int pickerCalls;

  setUp(() {
    store = InMemorySecretStore();
    repository = CloudCredentialsRepository(store: store);
    pickerCalls = 0;
  });

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: TranscribePage(
          title: 'Transcribe',
          credentials: repository,
          pickAudio: () async {
            pickerCalls++;
            return null;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final disabledNotice = find.byKey(const Key('online-transcription-disabled'));

  testWidgets('without a key, online transcription is off and explained', (
    tester,
  ) async {
    await pumpPage(tester);

    expect(disabledNotice, findsOneWidget);
    expect(find.text('Online transcription is off'), findsOneWidget);
    expect(find.textContaining('Offline transcription'), findsOneWidget);
    expect(find.text('Pick an audio file'), findsNothing);
  });

  testWidgets('the notice opens the key settings and picks up a new key', (
    tester,
  ) async {
    await pumpPage(tester);

    await tester.tap(find.text('Add key'));
    await tester.pumpAndSettle();
    expect(find.byType(CloudCredentialsPage), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('credentials-input')),
      jsonEncode(fakeServiceAccountJson()),
    );
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(disabledNotice, findsNothing);
    expect(find.text('Pick an audio file'), findsOneWidget);
  });

  testWidgets('with a key, a file can be picked; cancelling changes nothing', (
    tester,
  ) async {
    await repository.save(jsonEncode(fakeServiceAccountJson()));
    await pumpPage(tester);

    expect(disabledNotice, findsNothing);
    await tester.tap(find.text('Pick an audio file'));
    await tester.pumpAndSettle();

    expect(pickerCalls, 1);
    expect(find.text('Select any audio from Storage'), findsWidgets);
  });

  testWidgets('a key removed elsewhere turns online transcription off', (
    tester,
  ) async {
    await repository.save(jsonEncode(fakeServiceAccountJson()));
    await pumpPage(tester);

    await repository.clear();
    await tester.tap(find.text('Pick an audio file'));
    await tester.pumpAndSettle();

    expect(pickerCalls, 0);
    expect(disabledNotice, findsOneWidget);
  });
}
