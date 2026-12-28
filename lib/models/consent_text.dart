import 'dart:math';

enum ConsentText {
  english(
    'English',
    'en-US',
    'This is my own voice, and I allow Voicerra to read texts with it. '
        'The sample stays on this device until I delete it.',
    [
      'The morning train was late, so we drank tea.',
      'The blue boat came home before the rain.',
      'My neighbour grows lemons behind the old school.',
      'A small bird sat on the kitchen window today.',
    ],
  ),
  hindi(
    'Hindi',
    'hi-IN',
    'यह मेरी अपनी आवाज़ है, और मेरी अनुमति है कि यह ऐप इससे मेरे लेख पढ़े। '
        'यह नमूना इसी फ़ोन पर रहेगा, जब तक मैं इसे न हटाऊँ।',
    [
      'सुबह की ट्रेन देर से आई, इसलिए हमने चाय पी।',
      'नीली नाव बारिश से पहले घर लौट आई।',
      'पुराने स्कूल के पीछे नींबू के पेड़ लगे हैं।',
      'आज एक छोटी चिड़िया रसोई की खिड़की पर बैठी थी।',
    ],
  );

  final String label;
  final String language;
  final String consent;
  final List<String> endings;

  const ConsentText(this.label, this.language, this.consent, this.endings);

  static ConsentText withLabel(String label) =>
      values.firstWhere((text) => text.label == label);

  String sentence([Random? random]) =>
      '$consent ${endings[(random ?? Random()).nextInt(endings.length)]}';
}
