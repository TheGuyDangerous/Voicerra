import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/cloud_key_service.dart';

import '../helpers/cloud_key_json.dart';

void main() {
  const service = CloudKeyService();

  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('there is no key until one is saved, and none after clearing', () async {
    expect(await service.load(), isNull);

    await service.save(cloudKeyJson());
    expect((await service.load())?.projectId, 'voicerra-test');

    await service.clear();
    expect(await service.load(), isNull);
  });

  test('a wrong key is refused and the saved one stays', () async {
    await service.save(cloudKeyJson());

    await expectLater(service.save('not json'), throwsFormatException);

    expect(await service.load(), isNotNull);
  });

  test('a damaged stored value counts as no key', () async {
    FlutterSecureStorage.setMockInitialValues({
      'google_cloud_service_account_json': '{broken',
    });

    expect(await service.load(), isNull);
  });
}
