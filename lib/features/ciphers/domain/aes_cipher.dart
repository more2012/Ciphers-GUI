import 'package:encrypt/encrypt.dart' as enc;
import 'cipher_interface.dart';


class AESCipher implements Cipher {
  @override
  String get id => 'aes';

  @override
  String get name => 'AES Cipher';

  @override
  String get description =>
      'Advanced Encryption Standard. Requires 16/24/32-char key.';

  @override
  String get imageUrl =>
      'https://media.geeksforgeeks.org/wp-content/uploads/20250808153239565880/aes.webp';

  @override
  String get howItWorks =>
      'AES (Advanced Encryption Standard) is a symmetric block cipher chosen by the U.S. government to protect classified information. '
      'It operates on fixed-size blocks of data (128 bits) using a key of 128, 192, or 256 bits. '
      'The algorithm uses substitution, permutation, and mixing operations in multiple rounds.';

  @override
  String get exampleKey => '1234567890123456';

  @override
  String encrypt(String plaintext, String key) {
    if (![16, 24, 32].contains(key.length)) {
      throw Exception('AES key must be 16, 24, or 32 characters.');
    }

    final keyObj = enc.Key.fromUtf8(key);
    final iv = enc.IV.fromSecureRandom(16);

    final encrypter = enc.Encrypter(enc.AES(keyObj, mode: enc.AESMode.cbc));
    final encrypted = encrypter.encrypt(plaintext, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  @override
  String decrypt(String text, String key) {
    if (![16, 24, 32].contains(key.length)) {
      throw Exception('AES key must be 16, 24, or 32 characters.');
    }
    if (!text.contains(':')) {
      throw Exception('Please enter a valid encrypted text.');
    }

    final parts = text.split(':');
    if (parts.length != 2) {
      throw Exception('Invalid encrypted format.');
    }

    final keyObj = enc.Key.fromUtf8(key);
    final iv = enc.IV.fromBase64(parts[0]);
    final encryptedText = parts[1];

    final encrypter = enc.Encrypter(enc.AES(keyObj, mode: enc.AESMode.cbc));
    final decrypted = encrypter.decrypt64(encryptedText, iv: iv);

    return decrypted;
  }


}
