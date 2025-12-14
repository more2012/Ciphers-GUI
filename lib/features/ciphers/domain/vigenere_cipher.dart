import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Vigenère Cipher
///
/// A polyalphabetic substitution cipher using a keyword.
/// Formula: C[i] = (P[i] + K[i % key_len]) mod 26
class VigenereCipher implements Cipher {
  @override
  String get id => 'vigenere';

  @override
  String get name => 'Vigenère Cipher';

  @override
  String get description => 'Polyalphabetic substitution using a keyword.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Vigenere+Cipher';

  @override
  String get howItWorks =>
      'The Vigenère Cipher is a method of encrypting alphabetic text by using a series of interwoven Caesar ciphers, based on the letters of a keyword. '
      'It is a form of polyalphabetic substitution.';

  @override
  String get exampleKey => 'LEMON';

  @override
  String encrypt(String plaintext, String key) {
    String normalizedKey = CipherUtils.normalize(key);
    if (normalizedKey.isEmpty) throw Exception('Key cannot be empty.');

    String normalizedText = CipherUtils.normalize(plaintext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalizedText.length; i++) {
      int p = CipherUtils.charToNum(normalizedText[i]);
      int k = CipherUtils.charToNum(normalizedKey[i % normalizedKey.length]);
      int c = (p + k) % 26;
      result.write(CipherUtils.numToChar(c));
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    String normalizedKey = CipherUtils.normalize(key);
    if (normalizedKey.isEmpty) throw Exception('Key cannot be empty.');

    String normalizedText = CipherUtils.normalize(ciphertext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalizedText.length; i++) {
      int c = CipherUtils.charToNum(normalizedText[i]);
      int k = CipherUtils.charToNum(normalizedKey[i % normalizedKey.length]);
      int p = (c - k) % 26;
      if (p < 0) p += 26;
      result.write(CipherUtils.numToChar(p));
    }
    return result.toString();
  }
}
