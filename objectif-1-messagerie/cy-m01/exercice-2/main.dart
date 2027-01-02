/// CY-M01 – Exercice 2 : méthode paramétrable (permutation + décalage).

const String alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

/// Protège un texte alphabétique avec une clé et un décalage.
String proteger(String texte, {required String cle, required int decalage}) {
  final buffer = StringBuffer();
  final d = decalage % 26;
  for (final c in texte.toUpperCase().split('')) {
    final index = alphabet.indexOf(c);
    if (index == -1) {
      buffer.write(c);
    } else {
      // 1. permutation de base : la lettre à l'index `index` est remplacée
      //    par `cle[index]`.
      final permutee = cle[index];
      // 2. décalage circulaire de `d` positions sur la lettre permutée.
      final indexPermute = alphabet.indexOf(permutee);
      final decale = (indexPermute + d) % 26;
      buffer.write(alphabet[decale]);
    }
  }
  return buffer.toString();
}

/// Déprotège un texte protégé par [proteger].
String deprotecter(String texte, {required String cle, required int decalage}) {
  final buffer = StringBuffer();
  final d = decalage % 26;
  for (final c in texte.toUpperCase().split('')) {
    final index = alphabet.indexOf(c);
    if (index == -1) {
      buffer.write(c);
    } else {
      // 1. décalage inverse
      final indexDecale = (index - d + 26) % 26;
      final lettreDecalee = alphabet[indexDecale];
      // 2. permutation inverse : on cherche l'index dans la clé
      final indexOrigine = cle.indexOf(lettreDecalee);
      buffer.write(alphabet[indexOrigine]);
    }
  }
  return buffer.toString();
}