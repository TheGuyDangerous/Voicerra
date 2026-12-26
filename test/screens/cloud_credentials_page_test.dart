import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/Screens/cloud_credentials_page.dart';
import 'package:voicerra/services/cloud_credentials.dart';

import '../helpers/fakes.dart';

void main() {
  late InMemorySecretStore store;
  late CloudCredentialsRepository repository;

  setUp(() {
    store = InMemorySecretStore();
    repository = CloudCredentialsRepository(store: store);
  });

  Future<void> pumpPage(
    WidgetTester tester, {
    KeyFilePicker? pickKeyFile,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: CloudCredentialsPage(
          repository: repository,
          pickKeyFile: pickKeyFile ?? () async => null,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final input = find.byKey(const Key('credentials-input'));
  final status = find.byKey(const Key('credentials-status'));

  testWidgets('shows that no key is configured', (tester) async {
    await pumpPage(tester);

    expect(
      find.descendant(of: status, matching: find.text('No key configured')),
      findsOneWidget,
    );
    expect(find.text('Remove'), findsNothing);
  });

  testWidgets('shows a validation error and stores nothing for bad input', (
    tester,
  ) async {
    await pumpPage(tester);

    await tester.enterText(input, '{"type": "authorized_user"}');
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();

    expect(find.textContaining('not a service-account key'), findsOneWidget);
    expect(store.values, isEmpty);
  });

  testWidgets('saves a valid key, clears the field and shows the account', (
    tester,
  ) async {
    await pumpPage(tester);

    await tester.enterText(input, jsonEncode(fakeServiceAccountJson()));
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();

    expect(store.values, contains(CloudCredentialsRepository.storageKey));
    expect(find.text('Key configured'), findsOneWidget);
    expect(
      find.textContaining('transcriber@voicerra-test.iam.gserviceaccount.com'),
      findsOneWidget,
    );
    expect(tester.widget<TextField>(input).controller!.text, isEmpty);
    expect(find.text('Key saved. Online transcription is on.'), findsOneWidget);
  });

  testWidgets('imports a key file without showing it in the field', (
    tester,
  ) async {
    await pumpPage(
      tester,
      pickKeyFile: () async => jsonEncode(fakeServiceAccountJson()),
    );

    await tester.tap(find.text('Import file'));
    await tester.pumpAndSettle();

    expect(find.text('Key configured'), findsOneWidget);
    expect(tester.widget<TextField>(input).controller!.text, isEmpty);
  });

  testWidgets('reports an imported file that is not UTF-8 text', (
    tester,
  ) async {
    await pumpPage(
      tester,
      pickKeyFile: () async => throw const FormatException('bad bytes'),
    );

    await tester.tap(find.text('Import file'));
    await tester.pumpAndSettle();

    expect(find.textContaining('not a UTF-8 text file'), findsOneWidget);
    expect(store.values, isEmpty);
  });

  testWidgets('removes a saved key', (tester) async {
    await repository.save(jsonEncode(fakeServiceAccountJson()));
    await pumpPage(tester);
    expect(find.text('Key configured'), findsOneWidget);

    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(store.values, isEmpty);
    expect(find.text('No key configured'), findsOneWidget);
  });
}
