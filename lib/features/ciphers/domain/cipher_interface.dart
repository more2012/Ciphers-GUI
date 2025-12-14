abstract class Cipher {
  String get id;
  String get name;
  String get description;
  String get imageUrl;
  String get howItWorks;
  String get exampleKey;

  /// Encrypts the plaintext using the given key.
  /// Throws an exception if the key is invalid or input is malformed.
  String encrypt(String plaintext, String key);

  /// Decrypts the ciphertext using the given key.
  /// Throws an exception if the key is invalid or input is malformed.
  String decrypt(String ciphertext, String key);
}
