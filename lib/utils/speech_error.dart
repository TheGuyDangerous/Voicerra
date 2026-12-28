String speechError(Object error) {
  if ('$error'.contains('not a WAV file')) {
    return 'Transcription failed. Only WAV files can be read.';
  }
  return 'Transcription failed. Please try again.';
}
