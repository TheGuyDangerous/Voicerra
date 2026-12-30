import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/old_speech_model.dart';
import 'package:voicerra/services/models/speech_model.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/installed_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final isReady in [true, false]) {
    final result = isReady ? 'leaves when the new one is here' : 'waits for it';
    test('the old speech model $result', () async {
      SharedPreferences.setMockInitialValues({});
      mockSupportFolder();
      await const ModelStore().folderOf(speechModel);

      await fakeModels(isReady: isReady).deleteOldSpeechModel();

      expect(await const ModelStore().hasFolder(speechModel), !isReady);
    });
  }
}
