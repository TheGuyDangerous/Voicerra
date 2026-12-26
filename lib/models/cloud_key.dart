import 'dart:convert';

class CloudKey {
  static const int maxLength = 64 * 1024;

  final String clientEmail;
  final String? projectId;
  final String json;

  const CloudKey({
    required this.clientEmail,
    required this.projectId,
    required this.json,
  });

  factory CloudKey.parse(String input) {
    final Map<String, dynamic> fields = _decode(input.trim());
    if (fields['type'] != 'service_account') {
      throw const FormatException(
        'This is not a service-account key. Create a JSON key for a service '
        'account in the Google Cloud console.',
      );
    }
    final clientEmail = _textOf(fields['client_email']);
    if (!clientEmail.contains('@')) {
      throw const FormatException('The key is missing a valid "client_email".');
    }
    if (_textOf(fields['client_id']).isEmpty) {
      throw const FormatException('The key is missing "client_id".');
    }
    if (!_isPrivateKey(_textOf(fields['private_key']))) {
      throw const FormatException('The key is missing a PEM "private_key".');
    }
    final projectId = _textOf(fields['project_id']);
    return CloudKey(
      clientEmail: clientEmail,
      projectId: projectId.isEmpty ? null : projectId,
      json: jsonEncode(fields),
    );
  }

  static Map<String, dynamic> _decode(String text) {
    if (text.isEmpty) {
      throw const FormatException('Paste the contents of the key file.');
    }
    if (text.length > maxLength) {
      throw const FormatException('That is too large to be a key file.');
    }
    try {
      return jsonDecode(text) as Map<String, dynamic>;
    } catch (_) {
      throw const FormatException(
        'That is not valid JSON. Paste the whole key file, including the '
        'braces.',
      );
    }
  }

  static String _textOf(Object? value) => value is String ? value.trim() : '';

  static bool _isPrivateKey(String text) {
    return text.contains('-----BEGIN PRIVATE KEY-----') &&
        text.contains('-----END PRIVATE KEY-----');
  }
}
