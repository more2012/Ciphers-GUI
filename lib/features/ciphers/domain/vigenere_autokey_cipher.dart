import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Vigenère Autokey Cipher
///
/// Uses the plaintext (for encryption) or decrypted text (for decryption)
/// to extend the key.
class VigenereAutokeyCipher implements Cipher {
  @override
  String get id => 'vigenere_autokey';

  @override
  String get name => 'Vigenère Autokey Cipher';

  @override
  String get description => 'Uses the plaintext itself to extend the key.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Autokey+Cipher';

  @override
  String get howItWorks =>
      'The Vigenère Autokey Cipher is a variation of the Vigenère cipher that avoids the repetition of the key by using the plaintext itself to extend the key. '
      'The key starts with a keyword, and then the plaintext (or ciphertext during decryption) is appended to form the running key.';

  @override
  String get exampleKey => 'FORTIFICATION';

  @override
  String encrypt(String plaintext, String key) {
    String normalizedKey = CipherUtils.normalize(key);
    if (normalizedKey.isEmpty) throw Exception('Key cannot be empty.');

    String normalizedText = CipherUtils.normalize(plaintext);
    StringBuffer result = StringBuffer();

    // The running key starts with the keyword, then appends the plaintext
    String currentKey = normalizedKey + normalizedText;

    for (int i = 0; i < normalizedText.length; i++) {
      int p = CipherUtils.charToNum(normalizedText[i]);
      int k = CipherUtils.charToNum(currentKey[i]); // Use extended key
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
    StringBuffer recoveredPlaintext = StringBuffer();

    // For decryption, we need to recover plaintext characters one by one
    // to extend the key dynamically.

    // Initial key stream comes from the keyword

    for (int i = 0; i < normalizedText.length; i++) {
      int c = CipherUtils.charToNum(normalizedText[i]);

      // Get key character. If we ran out of keyword, use recovered plaintext.
      int k;
      if (i < normalizedKey.length) {
        k = CipherUtils.charToNum(normalizedKey[i]);
      } else {
        // The key character is the plaintext character from (i - keyLen)
        // But since we are building it, we can just access recoveredPlaintext
        k = CipherUtils.charToNum(
          recoveredPlaintext.toString()[i - normalizedKey.length],
        );
      }

      int p = (c - k) % 26;
      if (p < 0) p += 26;

      String pChar = CipherUtils.numToChar(p);
      result.write(pChar);
      recoveredPlaintext.write(pChar);
    }
    return result.toString();
  }
}
