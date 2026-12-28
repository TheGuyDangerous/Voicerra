enum AudioTagKind {
  title('INAM', 'nam'),
  artist('IART', 'ART'),
  comment('ICMT', 'cmt'),
  tool('ISFT', 'too'),
  date('ICRD', 'day');

  final String wavName;
  final String m4aName;

  const AudioTagKind(this.wavName, this.m4aName);
}

class AudioTag {
  final AudioTagKind kind;
  final String text;

  const AudioTag(this.kind, this.text);
}
