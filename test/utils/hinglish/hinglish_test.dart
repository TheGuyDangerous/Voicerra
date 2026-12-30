import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/hinglish/hinglish.dart';

void main() {
  const sentences = {
    'मैं कल office में meeting के लिए जा रहा हूँ, please presentation तैयार रखना.':
        'Main kal office mein meeting ke liye ja raha hoon, '
        'please presentation taiyar rakhna.',
    'यार ये ऐप बहुत अच्छा है लेकिन settings में language change नहीं हो रही।':
        'Yaar ye app bahut accha hai lekin settings mein language change '
        'nahi ho rahi.',
    'तुम्हारे घर पर कौन आया था? मुझे बताओ।':
        'Tumhare ghar par kaun aaya tha? Mujhe batao.',
    'दूध वाला भी ३ बजे आ गया था': 'Doodh wala bhi 3 baje aa gaya tha',
    'लड़का समझना चाहता है': 'Ladka samajhna chahta hai',
    'मित्र और कार्य': 'Mitra aur karya',
    'This is only English.': 'This is only English.',
  };

  for (final MapEntry(key: hindi, value: latin) in sentences.entries) {
    test('writes "$latin"', () => expect(hinglish(hindi), latin));
  }

  test('letters with a dot are the same in both spellings', () {
    expect(hinglish('\u092c\u0921\u093c\u093e'), 'Bada');
    expect(hinglish('\u092c\u095c\u093e'), 'Bada');
  });
}
