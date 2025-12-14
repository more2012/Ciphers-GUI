import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Permutation Cipher (Block)
///
/// Permutes characters within fixed-size blocks.
/// Key: A permutation of 1..N.
class PermutationCipher implements Cipher {
  @override
  String get id => 'permutation';

  @override
  String get name => 'Permutation Cipher';

  @override
  String get description => 'Reorders characters within blocks.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Permutation';

  @override
  String get howItWorks =>
      'A Permutation Cipher is a transposition cipher that rearranges the characters of the plaintext according to a fixed system. '
      'The text is divided into blocks, and the characters within each block are permuted based on the key.';

  @override
  String get exampleKey => '2 1 4 3';

  @override
  String encrypt(String plaintext, String key) {
    List<int> permutation = _parseKey(key);
    int blockSize = permutation.length;
    String normalized = CipherUtils.normalize(plaintext);

    // Pad
    while (normalized.length % blockSize != 0) {
      normalized += 'X';
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < normalized.length; i += blockSize) {
      String block = normalized.substring(i, i + blockSize);
      for (int j = 0; j < blockSize; j++) {
        int targetIndex = permutation[j] - 1; // 1-based to 0-based
        result.write(block[targetIndex]);
      }
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    List<int> permutation = _parseKey(key);
    int blockSize = permutation.length;
    String normalized = CipherUtils.normalize(ciphertext);

    StringBuffer result = StringBuffer();
    for (int i = 0; i < normalized.length; i += blockSize) {
      String block = normalized.substring(i, i + blockSize);
      List<String> decryptedBlock = List.filled(blockSize, '');

      for (int j = 0; j < blockSize; j++) {
        int targetIndex = permutation[j] - 1;
        decryptedBlock[targetIndex] = block[j];
      }
      result.write(decryptedBlock.join());
    }
    return result.toString();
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
        'Key must be space-separated numbers representing permutation.',
      );
    }
  }
}
