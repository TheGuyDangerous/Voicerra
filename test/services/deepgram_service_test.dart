import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/deepgram_service.dart';

void main() {
  test('reads the first alternative of a message', () {
    const message =
        '{"channel": {"alternatives": [{"transcript": "hello there"}]}}';

    expect(DeepgramService.readTranscript(message), 'hello there');
  });

  test('other messages have no text', () {
    expect(DeepgramService.readTranscript('{"type": "Metadata"}'), isEmpty);
    expect(DeepgramService.readTranscript('[1]'), isEmpty);
    expect(DeepgramService.readTranscript([1, 2]), isEmpty);
    expect(
      DeepgramService.readTranscript('{"channel": {"alternatives": []}}'),
      isEmpty,
    );
  });
}
