enum AudioFormat {
  m4a('M4A', 'm4a', 'audio/mp4', 'Small file, plays everywhere'),
  wav('WAV', 'wav', 'audio/wav', 'Large file, nothing is lost');

  static const int _m4aBytesPerSecond = 8300;

  final String label;
  final String ending;
  final String mimeType;
  final String about;

  const AudioFormat(this.label, this.ending, this.mimeType, this.about);

  int sizeOf({required Duration length, required int wavBytes}) =>
      switch (this) {
        m4a => length.inMilliseconds * _m4aBytesPerSecond ~/ 1000,
        wav => wavBytes,
      };
}
