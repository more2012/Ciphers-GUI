import 'dart:typed_data';
import 'dart:convert';
import 'package:pointycastle/export.dart';
import 'cipher_interface.dart';

class DESCipher implements Cipher {
  @override
  String get id => 'des';

  @override
  String get name => 'DES Cipher';

  @override
  String get description =>
      'Data Encryption Standard (Legacy). Requires 8-char key.';

  @override
  String get imageUrl =>
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Data_Encription_Standard_Flow_Diagram.svg/500px-Data_Encription_Standard_Flow_Diagram.svg.png';

  @override
  String get howItWorks =>
      'DES is a symmetric-key block cipher using a Feistel structure with 16 rounds.';

  @override
  String get exampleKey => 'abcdefgh';

  Uint8List _deriveKey(String key) {
    final digest = Digest('SHA-256');
    final hash = digest.process(utf8.encode(key) as Uint8List);
    return Uint8List.fromList(hash.sublist(0, 8));
  }

  @override
  String encrypt(String plaintext, String key) {
    if (key.isEmpty) {
      throw Exception('Key is required.');
    }

    final keyBytes = _deriveKey(key);
    final iv = Uint8List.fromList(
      List<int>.generate(8, (_) => SecureRandom('Fortuna').nextUint8()),
    );

    final cipher = PaddedBlockCipher('DES/CBC/PKCS7');
    cipher.init(
      true,
      PaddedBlockCipherParameters(
        ParametersWithIV(KeyParameter(keyBytes), iv),
        null,
      ),
    );

    final input = Uint8List.fromList(utf8.encode(plaintext));
    final encrypted = cipher.process(input);

    return '${base64.encode(iv)}:${base64.encode(encrypted)}';
  }

  @override
  String decrypt(String text, String key) {
    if (key.isEmpty) {
      throw Exception('Key is required.');
    }

    if (!text.contains(':')) {
      throw Exception('Invalid encrypted text.');
    }

    final parts = text.split(':');
    if (parts.length != 2) {
      throw Exception('Invalid encrypted format.');
    }

    final keyBytes = _deriveKey(key);
    final iv = base64.decode(parts[0]);
    final encryptedText = base64.decode(parts[1]);

    final cipher = PaddedBlockCipher('DES/CBC/PKCS7');
    cipher.init(
      false,
      PaddedBlockCipherParameters(
        ParametersWithIV(KeyParameter(keyBytes), iv),
        null,
      ),
    );

    final decrypted = cipher.process(encryptedText);
    return utf8.decode(decrypted);
  }
}
