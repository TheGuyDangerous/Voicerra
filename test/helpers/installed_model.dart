import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/model_store.dart';

class FakeStore extends ModelStore {
  bool isReady;

  FakeStore({required this.isReady});

  @override
  Future<bool> isInstalled(PhoneModel model) async => isReady;
}

ModelDownloads fakeModels({required bool isReady}) =>
    ModelDownloads(store: FakeStore(isReady: isReady));
