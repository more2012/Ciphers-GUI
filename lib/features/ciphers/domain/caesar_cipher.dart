import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Caesar Cipher
///
/// A substitution cipher where each letter in the plaintext is shifted
/// by a fixed number of places down the alphabet.
///
/// Formula: C = (P + k) mod 26
class CaesarCipher implements Cipher {
  @override
  String get id => 'caesar';

  @override
  String get name => 'Caesar Cipher';

  @override
  String get description => 'Shift letters by a fixed amount.';

  @override
  String get imageUrl =>
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/Caesar_cipher_left_shift_of_3.svg/2560px-Caesar_cipher_left_shift_of_3.svg.png';

  @override
  String get howItWorks =>
      'The Caesar Cipher is one of the simplest and most widely known encryption techniques. '
      'It is a type of substitution cipher in which each letter in the plaintext is replaced by a letter some fixed number of positions down the alphabet. '
      'For example, with a left shift of 3, D would be replaced by A, E would become B, and so on.';

  @override
  String get exampleKey => '3';

  @override
  String encrypt(String plaintext, String key) {
    int shift = int.tryParse(key) ?? 0;
    String normalized = CipherUtils.normalize(plaintext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalized.length; i++) {
      int p = CipherUtils.charToNum(normalized[i]);
      int c = (p + shift) % 26;
      result.write(CipherUtils.numToChar(c));
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    int shift = int.tryParse(key) ?? 0;
    String normalized = CipherUtils.normalize(ciphertext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalized.length; i++) {
      int c = CipherUtils.charToNum(normalized[i]);
      int p = (c - shift) % 26;
      if (p < 0) p += 26;
      result.write(CipherUtils.numToChar(p));
    }
    return result.toString();
  }
}
