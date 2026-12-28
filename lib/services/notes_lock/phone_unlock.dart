import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

class PhoneUnlock {
  const PhoneUnlock();

  Future<UnlockResult> ask(String reason) async {
    try {
      final isOwner = await LocalAuthentication().authenticate(
        localizedReason: reason,
      );
      return isOwner ? UnlockResult.opened : UnlockResult.failed;
    } on LocalAuthException catch (error) {
      return switch (error.code) {
        LocalAuthExceptionCode.noCredentialsSet => UnlockResult.noPhoneLock,
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.timeout => UnlockResult.cancelled,
        _ => UnlockResult.failed,
      };
    } on PlatformException {
      return UnlockResult.failed;
    } on MissingPluginException {
      return UnlockResult.failed;
    }
  }
}
