import 'dart:math';
import 'cipher_interface.dart';

class OneTimePadCipher implements Cipher {
  @override
  String get id => 'otp';

  @override
  String get name => 'One-Time Pad';

  @override
  String get description =>
      'Unbreakable encryption provided key is random, same length as text, and never reused.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/000000/ffffff.png?text=OTP';

  @override
  String get howItWorks =>
      'The One-Time Pad (OTP) is an information-theoretically secure stream cipher. '
      'It requires a random key that is at least as long as the plaintext. '
      'Each character of the plaintext is combined (XOR) with the corresponding character of the key. '
      'Security relies on the key being truly random, kept secret, and used only once.';

  @override
  String get exampleKey => '';

  static String generateRandomKey(int length) {
    if (length <= 0) return '';
    final random = Random.secure();
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => random.nextInt(26) + 65,
      ),
    );
  }

  @override
  String encrypt(String plaintext, String key) {
    if (key.length != plaintext.length) {
      throw Exception(
        'Key length must be exactly equal to plaintext length (${plaintext.length}).',
      );
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < plaintext.length; i++) {
      int p = plaintext.codeUnitAt(i);
      int k = key.codeUnitAt(i);
      int c = p ^ k;
      result.write(c.toRadixString(16).padLeft(2, '0').toUpperCase());
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    if (ciphertext.length % 2 != 0) {
      throw Exception('Invalid ciphertext format (must be hex string).');
    }

    // Length check: key length must match actual message length
    if (key.length != ciphertext.length / 2) {
      throw Exception('Key length must match the encrypted data length.');
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < ciphertext.length; i += 2) {
      String hex = ciphertext.substring(i, i + 2);
      int c = int.parse(hex, radix: 16);
      int k = key.codeUnitAt(i ~/ 2);
      int p = c ^ k;
      result.write(String.fromCharCode(p));
    }
    return result.toString();
  }
}
