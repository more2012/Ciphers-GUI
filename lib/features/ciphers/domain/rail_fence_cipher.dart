import '../../../../core/utils.dart';
import 'cipher_interface.dart';

/// Rail Fence Cipher
///
/// A transposition cipher that writes message in a zig-zag pattern.
class RailFenceCipher implements Cipher {
  @override
  String get id => 'rail_fence';

  @override
  String get name => 'Rail Fence Cipher';

  @override
  String get description =>
      'Writes text in a zig-zag pattern across multiple rails.';

  @override
  String get imageUrl =>
      'https://media.geeksforgeeks.org/wp-content/uploads/Untitled1.jpg';

  @override
  String get howItWorks =>
      'The Rail Fence Cipher is a transposition cipher that writes the message in a zig-zag pattern across a number of "rails" (rows). '
      'The message is then read off row by row to create the ciphertext.';

  @override
  String get exampleKey => '3';

  @override
  String encrypt(String plaintext, String key) {
    int rails = int.tryParse(key) ?? 2;
    if (rails < 2) throw Exception('Rails must be at least 2.');

    String normalized = CipherUtils.normalize(plaintext);
    if (normalized.isEmpty) return '';

    List<StringBuffer> fence = List.generate(rails, (_) => StringBuffer());
    int rail = 0;
    bool down = true;

    for (int i = 0; i < normalized.length; i++) {
      fence[rail].write(normalized[i]);

      if (rail == 0) {
        down = true;
      } else if (rail == rails - 1) {
        down = false;
      }

      rail += down ? 1 : -1;
    }

    return fence.map((sb) => sb.toString()).join();
  }

  @override
  String decrypt(String ciphertext, String key) {
    int rails = int.tryParse(key) ?? 2;
    if (rails < 2) throw Exception('Rails must be at least 2.');

    String normalized = CipherUtils.normalize(ciphertext);
    if (normalized.isEmpty) return '';

    // Create a matrix to mark the positions
    List<List<String?>> fence = List.generate(
      rails,
      (_) => List.filled(normalized.length, null),
    );

    // Mark the path with a placeholder
    int rail = 0;
    bool down = true;
    for (int i = 0; i < normalized.length; i++) {
      fence[rail][i] = '*';
      if (rail == 0) {
        down = true;
      } else if (rail == rails - 1) {
        down = false;
      }
      rail += down ? 1 : -1;
    }

    // Fill the fence with ciphertext characters
    int index = 0;
    for (int r = 0; r < rails; r++) {
      for (int c = 0; c < normalized.length; c++) {
        if (fence[r][c] == '*' && index < normalized.length) {
          fence[r][c] = normalized[index++];
        }
      }
    }

    // Read the zig-zag path
    StringBuffer result = StringBuffer();
    rail = 0;
    down = true;
    for (int i = 0; i < normalized.length; i++) {
      if (fence[rail][i] != null) {
        result.write(fence[rail][i]);
      }

      if (rail == 0) {
        down = true;
      } else if (rail == rails - 1) {
        down = false;
      }
      rail += down ? 1 : -1;
    }

    return result.toString();
  }
}
