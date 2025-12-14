import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Hill Cipher
///
/// A polygraphic substitution cipher based on linear algebra.
/// Uses a key matrix (2x2 or 3x3) to encrypt blocks of text.
///
/// Key format: Space-separated integers forming the matrix row by row.
/// Example 2x2: "3 3 2 5"
class HillCipher implements Cipher {
  @override
  String get id => 'hill';

  @override
  String get name => 'Hill Cipher';

  @override
  String get description =>
      'Encrypts blocks of letters using matrix multiplication.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Hill+Cipher';

  @override
  String get howItWorks =>
      'The Hill Cipher is a polygraphic substitution cipher based on linear algebra. '
      'It allows for multiple letters to be encrypted at the same time in blocks. '
      'Each letter is represented by a number (A=0, B=1, ...), and the block is multiplied by a square matrix (the key) modulo 26.';

  @override
  String get exampleKey => '3 3 2 5';

  @override
  String encrypt(String plaintext, String key) {
    final m = _parseKey(key);
    final det = _determinant(m);
    if (_modInverse(det, 26) == -1) {
      throw Exception('Key matrix is not invertible.');
    }

    String text = CipherUtils.normalize(plaintext);
    if (text.length % 2 != 0) {
      text += 'X';
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < text.length; i += 2) {
      int a = CipherUtils.charToNum(text[i]);
      int b = CipherUtils.charToNum(text[i + 1]);

      int c1 = (m[0] * a + m[1] * b) % 26;
      int c2 = (m[2] * a + m[3] * b) % 26;

      result
        ..write(CipherUtils.numToChar(c1))
        ..write(CipherUtils.numToChar(c2));
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    final m = _parseKey(key);
    final det = _determinant(m);
    final detInv = _modInverse(det, 26);
    if (detInv == -1) {
      throw Exception('Key matrix is not invertible.');
    }

    final inv = [
      (m[3] * detInv) % 26,
      (-m[1] * detInv) % 26,
      (-m[2] * detInv) % 26,
      (m[0] * detInv) % 26,
    ].map((e) => e < 0 ? e + 26 : e).toList();

    String text = CipherUtils.normalize(ciphertext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < text.length; i += 2) {
      int a = CipherUtils.charToNum(text[i]);
      int b = CipherUtils.charToNum(text[i + 1]);

      int p1 = (inv[0] * a + inv[1] * b) % 26;
      int p2 = (inv[2] * a + inv[3] * b) % 26;

      result
        ..write(CipherUtils.numToChar(p1))
        ..write(CipherUtils.numToChar(p2));
    }
    return result.toString();
  }

  List<int> _parseKey(String key) {
    final parts = key.trim().split(RegExp(r'\s+|,'));
    if (parts.length != 4) {
      throw Exception('Key must contain 4 numbers.');
    }
    return parts.map((e) => int.parse(e)).toList();
  }

  int _determinant(List<int> m) {
    int det = (m[0] * m[3] - m[1] * m[2]) % 26;
    return det < 0 ? det + 26 : det;
  }

  int _modInverse(int a, int m) {
    for (int x = 1; x < m; x++) {
      if ((a * x) % m == 1) return x;
    }
    return -1;
  }
}
