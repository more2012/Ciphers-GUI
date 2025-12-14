import 'cipher_interface.dart';


class VernamCipher implements Cipher {
  @override
  String get id => 'vernam';

  @override
  String get name => 'Vernam Cipher';

  @override
  String get description =>
      'XOR-based stream cipher. Key is repeated if shorter than input.';

  @override
  String get imageUrl =>
      'https://placehold.co/600x400/008080/ffffff.png?text=Vernam+Cipher';

  @override
  String get howItWorks =>
      'The Vernam Cipher (often used synonymously with OTP, but practically distinct when key reuse occurs) combines the plaintext with a key using the XOR operation. '
      'If the key is shorter than the plaintext, it is repeated (looped) to match the length. '
      'Note: If the key is random and as long as the message (and never reused), it becomes a One-Time Pad.';

  @override
  String get exampleKey => 'Key';

  @override
  String encrypt(String plaintext, String key) {
    if (key.isEmpty) {
      throw Exception('Key cannot be empty.');
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < plaintext.length; i++) {
      int p = plaintext.codeUnitAt(i);
      int k = key.codeUnitAt(i % key.length);
      int c = p ^ k;
      result.write(c.toRadixString(16).padLeft(2, '0').toUpperCase());
    }
    return result.toString();
  }

  @override
  String decrypt(String ciphertext, String key) {
    if (key.isEmpty) {
      throw Exception('Key cannot be empty.');
    }
    // Ciphertext is expected to be Hex string
    if (ciphertext.length % 2 != 0) {
      throw Exception('Invalid ciphertext format (must be hex string).');
    }

    StringBuffer result = StringBuffer();
    for (int i = 0; i < ciphertext.length; i += 2) {
      String hex = ciphertext.substring(i, i + 2);
      int c = int.parse(hex, radix: 16);
      // Loop the key using modulo, considering each 2 chars in hex = 1 char in key
      int k = key.codeUnitAt((i ~/ 2) % key.length);
      int p = c ^ k;
      result.write(String.fromCharCode(p));
    }
    return result.toString();
  }
}
