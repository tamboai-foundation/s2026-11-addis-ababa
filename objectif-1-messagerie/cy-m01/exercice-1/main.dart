/// CY-M01 – Exercice 1 : permutation alphabétique avec clé.
///
/// Méthode : chaque lettre est remplacée par une autre selon une permutation
/// fixe de l'alphabet (une bijection). Protéger puis déprotéger redonne
/// exactement le message d'origine.

const String alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
const String cle = 'QWERTYUIOPASDFGHJKLZXCVBNM';

/// Protège un texte alphabétique en appliquant la permutation.
String proteger(String texte) {
  final buffer = StringBuffer();
  for (final c in texte.toUpperCase().split('')) {
    final index = alphabet.indexOf(c);
    if (index == -1) {
      buffer.write(c); // caractère non alphabétique : inchangé
    } else {
      buffer.write(cle[index]);
    }
  }
  return buffer.toString();
}

/// Déprotège un texte protégé par [proteger].
String deprotecter(String texte) {
  final buffer = StringBuffer();
  for (final c in texte.toUpperCase().split('')) {
    final index = cle.indexOf(c);
    if (index == -1) {
      buffer.write(c);
    } else {
      buffer.write(alphabet[index]);
    }
  }
  return buffer.toString();
}