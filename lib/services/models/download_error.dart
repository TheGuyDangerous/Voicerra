import 'dart:io';

import 'package:background_downloader/background_downloader.dart';

String downloadError(Object? error) {
  if (error is FormatException) return error.message;
  if (error is TaskHttpException) {
    return 'The server answered with ${error.httpResponseCode}. '
        'Please try again later.';
  }
  if (error is TaskFileSystemException || error is FileSystemException) {
    return 'The model could not be saved. Free up some storage and try again.';
  }
  return 'The download was interrupted. What is there is kept for the next try.';
}
