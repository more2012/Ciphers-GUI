class CipherUtils {
  /// Normalizes text to uppercase A-Z, removing all other characters.
  static String normalize(String input) {
    return input.toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');
  }

  /// Converts a letter (A-Z) to its 0-25 index.
  static int charToNum(String char) {
    if (char.isEmpty) return 0;
    return char.codeUnitAt(0) - 'A'.codeUnitAt(0);
  }

  /// Converts a 0-25 index to its letter (A-Z).
  static String numToChar(int num) {
    return String.fromCharCode((num % 26) + 'A'.codeUnitAt(0));
  }
}
