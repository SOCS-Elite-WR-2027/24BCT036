import 'dart:math';

final Random _random = Random();

const String _alphabet = 'abcdefghijklmnopqrstuvwxyz0123456789';

/// Generates a short, collision-resistant local identifier.
String generateId([String prefix = 'pl']) {
  final time = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
  final buffer = StringBuffer('${prefix}_$time');
  for (var i = 0; i < 6; i++) {
    buffer.write(_alphabet[_random.nextInt(_alphabet.length)]);
  }
  return buffer.toString();
}
