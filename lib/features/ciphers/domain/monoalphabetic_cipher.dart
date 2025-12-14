import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Monoalphabetic Substitution Cipher
///
/// A substitution cipher where each letter in the plaintext is replaced
/// by a letter from a fixed substitution alphabet (the key).
///
/// Key should be a 26-letter permutation of the alphabet.
class MonoalphabeticCipher implements Cipher {
  @override
  String get id => 'monoalphabetic';

  @override
  String get name => 'Monoalphabetic Cipher';

  @override
  String get description =>
      'Substitute each letter with a corresponding letter from a key alphabet.';

  @override
  String get imageUrl =>
      'https://media.geeksforgeeks.org/wp-content/uploads/20240502163355/Monoalphabetic-Cipher-Work.png';

  @override
  String get howItWorks =>
      'A Monoalphabetic Substitution Cipher replaces each letter in the plaintext with a corresponding letter from a fixed substitution alphabet. '
      'The key is a permutation of the 26 letters of the alphabet, defining the mapping for each letter.';

  @override
  String get exampleKey => 'QWERTYUIOPASDFGHJKLZXCVBNM';

  @override
  String encrypt(String plaintext, String key) {
    String normalizedKey = CipherUtils.normalize(key);
    if (normalizedKey.length != 26) {
      throw Exception('Key must be a 26-letter permutation of the alphabet.');
    }

    // Check for duplicate letters in key
    if (normalizedKey.split('').toSet().length != 26) {
      throw Exception('Key must contain unique letters.');
    }

    String normalizedText = CipherUtils.normalize(plaintext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalizedText.length; i++) {
      int p = CipherUtils.charToNum(normalizedText[i]);
      result.write(normalizedKey[p]);
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    String normalizedKey = CipherUtils.normalize(key);
    if (normalizedKey.length != 26) {
      throw Exception('Key must be a 26-letter permutation of the alphabet.');
    }

    String normalizedText = CipherUtils.normalize(ciphertext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalizedText.length; i++) {
      String char = normalizedText[i];
      int index = normalizedKey.indexOf(char);
      if (index != -1) {
        result.write(CipherUtils.numToChar(index));
      } else {
        // Should not happen if normalized correctly
        result.write(char);
      }
    }
    return result.toString();
  }
}
