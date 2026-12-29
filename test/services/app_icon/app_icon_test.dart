import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';

void main() {
  test('every icon exists in the app, on Android and on iOS', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    const catalog = 'ios/Runner/Assets.xcassets';

    for (final icon in AppIcon.values) {
      final name = icon == AppIcon.main ? 'AppIcon' : icon.name;
      expect(File(icon.picture).existsSync(), isTrue);
      expect(manifest, contains('".icon.${icon.name}"'));
      expect(Directory('$catalog/$name.appiconset').existsSync(), isTrue);
    }
  });
}
