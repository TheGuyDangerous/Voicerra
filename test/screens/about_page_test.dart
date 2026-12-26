import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:voicerra/Screens/about_page.dart';
import 'package:voicerra/Screens/cloud_credentials_page.dart';
import 'package:voicerra/services/cloud_credentials.dart';

import '../helpers/fakes.dart';

void main() {
  setUp(() {
    PackageInfo.setMockInitialValues(
      appName: 'Voicerra',
      packageName: 'com.voicerra',
      version: '5.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
  });

  Future<void> pumpPage(
    WidgetTester tester,
    CloudCredentialsRepository repository,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(home: AboutPage(credentials: repository)),
    );
    await tester.pumpAndSettle();
  }

  final tile = find.byKey(const Key('settings-online-transcription'));

  testWidgets('settings offer to add a Google Cloud key', (tester) async {
    await pumpPage(
      tester,
      CloudCredentialsRepository(store: InMemorySecretStore()),
    );

    expect(
      find.descendant(
        of: tile,
        matching: find.text('Add a Google Cloud key to turn it on'),
      ),
      findsOneWidget,
    );
    expect(find.text('5.0.0'), findsOneWidget);
  });

  testWidgets('settings show a configured key and open its page', (
    tester,
  ) async {
    final repository = CloudCredentialsRepository(store: InMemorySecretStore());
    await repository.save(jsonEncode(fakeServiceAccountJson()));
    await pumpPage(tester, repository);

    expect(
      find.descendant(
        of: tile,
        matching: find.text('Google Cloud key configured'),
      ),
      findsOneWidget,
    );

    await tester.tap(tile);
    await tester.pumpAndSettle();

    expect(find.byType(CloudCredentialsPage), findsOneWidget);
    expect(find.text('Key configured'), findsOneWidget);
  });
}
