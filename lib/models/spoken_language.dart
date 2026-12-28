class SpokenLanguage {
  final String code;
  final String name;
  final String ownName;

  const SpokenLanguage(this.code, this.name, this.ownName);

  String get shortCode => code.split('-').first.toUpperCase();

  bool matches(String search) {
    final words = search.trim().toLowerCase();
    return '$name $ownName'.toLowerCase().contains(words);
  }
}
