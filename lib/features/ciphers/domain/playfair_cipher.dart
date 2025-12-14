import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Playfair Cipher
///
/// A digraph substitution cipher using a 5x5 matrix.
/// I and J are treated as the same letter.
class PlayfairCipher implements Cipher {
  @override
  String get id => 'playfair';

  @override
  String get name => 'Playfair Cipher';

  @override
  String get description =>
      'Encrypts pairs of letters (digraphs) using a 5x5 key square.';

  @override
  String get imageUrl =>
      'https://upload.wikimedia.org/wikipedia/commons/a/af/Playfair_Cipher_01_HI_to_BM_%28cropped%29.png';

  @override
  String get howItWorks =>
      'The Playfair Cipher is a manual symmetric encryption technique and was the first literal digraph substitution cipher. '
      'It encrypts pairs of letters (digraphs) instead of single letters, making it harder to break. '
      'It uses a 5x5 grid of letters constructed from a keyword.';

  @override
  String get exampleKey => 'MONARCHY';

  @override
  String encrypt(String plaintext, String key) {
    List<List<String>> matrix = _generateMatrix(key);
    String preparedText = _prepareText(plaintext);
    StringBuffer result = StringBuffer();

    for (int i = 0; i < preparedText.length; i += 2) {
      String a = preparedText[i];
      String b = preparedText[i + 1];
      var posA = _findPosition(matrix, a);
      var posB = _findPosition(matrix, b);

      if (posA.row == posB.row) {
        // Same row: shift right
        result.write(matrix[posA.row][(posA.col + 1) % 5]);
        result.write(matrix[posB.row][(posB.col + 1) % 5]);
      } else if (posA.col == posB.col) {
        // Same column: shift down
        result.write(matrix[(posA.row + 1) % 5][posA.col]);
        result.write(matrix[(posB.row + 1) % 5][posB.col]);
      } else {
        // Rectangle: swap columns
        result.write(matrix[posA.row][posB.col]);
        result.write(matrix[posB.row][posA.col]);
      }
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    List<List<String>> matrix = _generateMatrix(key);
    String normalizedText = CipherUtils.normalize(
      ciphertext,
    ).replaceAll('J', 'I');
    StringBuffer result = StringBuffer();

    for (int i = 0; i < normalizedText.length; i += 2) {
      if (i + 1 >= normalizedText.length) break; // Should be even length
      String a = normalizedText[i];
      String b = normalizedText[i + 1];
      var posA = _findPosition(matrix, a);
      var posB = _findPosition(matrix, b);

      if (posA.row == posB.row) {
        // Same row: shift left
        result.write(matrix[posA.row][(posA.col - 1 + 5) % 5]);
        result.write(matrix[posB.row][(posB.col - 1 + 5) % 5]);
      } else if (posA.col == posB.col) {
        // Same column: shift up
        result.write(matrix[(posA.row - 1 + 5) % 5][posA.col]);
        result.write(matrix[(posB.row - 1 + 5) % 5][posB.col]);
      } else {
        // Rectangle: swap columns
        result.write(matrix[posA.row][posB.col]);
        result.write(matrix[posB.row][posA.col]);
      }
    }
    return result.toString();
  }

  List<List<String>> _generateMatrix(String key) {
    String normalizedKey = CipherUtils.normalize(key).replaceAll('J', 'I');
    Set<String> used = {};
    List<List<String>> matrix = List.generate(5, (_) => List.filled(5, ''));
    int row = 0, col = 0;

    // Fill with key
    for (int i = 0; i < normalizedKey.length; i++) {
      String char = normalizedKey[i];
      if (!used.contains(char)) {
        matrix[row][col] = char;
        used.add(char);
        col++;
        if (col == 5) {
          col = 0;
          row++;
        }
      }
    }

    // Fill remaining alphabet
    String alphabet = "ABCDEFGHIKLMNOPQRSTUVWXYZ"; // No J
    for (int i = 0; i < alphabet.length; i++) {
      String char = alphabet[i];
      if (!used.contains(char)) {
        matrix[row][col] = char;
        used.add(char);
        col++;
        if (col == 5) {
          col = 0;
          row++;
        }
      }
    }
    return matrix;
  }

  String _prepareText(String text) {
    String normalized = CipherUtils.normalize(text).replaceAll('J', 'I');
    StringBuffer sb = StringBuffer();
    for (int i = 0; i < normalized.length; i++) {
      String char = normalized[i];
      sb.write(char);
      if (i + 1 < normalized.length) {
        if (normalized[i + 1] == char) {
          sb.write('X'); // Insert X between double letters
        }
      }
    }
    if (sb.length % 2 != 0) {
      sb.write('X'); // Pad with X if odd length
    }
    return sb.toString();
  }

  ({int row, int col}) _findPosition(List<List<String>> matrix, String char) {
    for (int r = 0; r < 5; r++) {
      for (int c = 0; c < 5; c++) {
        if (matrix[r][c] == char) {
          return (row: r, col: c);
        }
      }
    }
    return (row: 0, col: 0); // Should not happen
  }
}
