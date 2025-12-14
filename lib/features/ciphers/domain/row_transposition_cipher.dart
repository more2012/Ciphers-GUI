import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Row Transposition Cipher
///
/// Writes message in rows of fixed length, then reads out columns
/// in an order specified by the key.
/// Key: A permutation of numbers (e.g., "3 1 4 2").
class RowTranspositionCipher implements Cipher {
  @override
  String get id => 'row_transposition';

  @override
  String get name => 'Row Transposition Cipher';

  @override
  String get description => 'Reorders columns based on a key.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Row+Transposition';

  @override
  String get howItWorks =>
      'The Row Transposition Cipher involves writing the plaintext out in rows of a fixed length, and then reading out the columns in a specific order defined by the key. '
      'The key determines the permutation of the columns.';

  @override
  String get exampleKey => '3 1 4 2';

  @override
  String encrypt(String plaintext, String key) {
    List<int> keyOrder = _parseKey(key);
    int cols = keyOrder.length;
    String normalized = CipherUtils.normalize(plaintext);

    // Pad with X
    int rows = (normalized.length / cols).ceil();
    int totalLen = rows * cols;
    normalized = normalized.padRight(totalLen, 'X');

    StringBuffer result = StringBuffer();
    for (int k = 0; k < cols; k++) {
      int colIndex = keyOrder[k] - 1; // 1-based to 0-based
      if (colIndex < 0 || colIndex >= cols) {
        throw Exception('Key indices must be 1..N');
      }

      for (int r = 0; r < rows; r++) {
        result.write(normalized[r * cols + colIndex]);
      }
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    List<int> keyOrder = _parseKey(key);
    int cols = keyOrder.length;
    String normalized = CipherUtils.normalize(ciphertext);
    int rows = (normalized.length / cols).ceil();

    List<String> grid = List.filled(rows * cols, '');

    int currentIndex = 0;
    for (int k = 0; k < cols; k++) {
      int colIndex = keyOrder[k] - 1;
      for (int r = 0; r < rows; r++) {
        if (currentIndex < normalized.length) {
          grid[r * cols + colIndex] = normalized[currentIndex++];
        }
      }
    }

    return grid.join('');
  }

  List<int> _parseKey(String key) {
    try {
      return key
          .trim()
          .split(RegExp(r'\s+|,'))
          .map((e) => int.parse(e))
          .toList();
    } catch (e) {
      throw Exception(
        'Key must be space-separated numbers representing column order.',
      );
    }
  }
}
