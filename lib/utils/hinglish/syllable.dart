class Syllable {
  final String consonant;
  String? vowel;
  bool isNasal = false;

  Syllable(this.consonant, [this.vowel]);

  bool get isSilent => vowel == '';
  bool get canLoseVowel => vowel == null && !isNasal;
}
