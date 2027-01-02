/// CY-M01 – Exercice 3 : protection de l'ASCII étendu (256 caractères).
///
/// Méthode paramétrable :
/// - une clé (chaîne) construit une permutation de 256 octets ;
/// - un décalage circulaire de 0 à 255 est appliqué après la permutation.
///
/// La méthode est une bijection sur 0..255 : protéger puis déprotéger
/// redonne exactement le message d'origine.

import 'dart:convert';

/// Construit une permutation de 256 octets à partir d'une clé.
List<int> construirePermutation(String cle) {
  final perm = List<int>.generate(256, (i) => i);
  // Générateur pseudo-aléatoire simple et déterministe basé sur la clé.
  var seed = 0;
  for (final code in utf8.encode(cle)) {
    seed = (seed * 31 + code) & 0xFFFFFFFF;
  }
  // Fisher-Yates avec un PRNG déterministe (LCG).
  int nextRandom() {
    seed = (seed * 1664525 + 1013904223) & 0xFFFFFFFF;
    return seed;
  }

  for (int i = 255; i > 0; i--) {
    final j = nextRandom() % (i + 1);
    final tmp = perm[i];
    perm[i] = perm[j];
    perm[j] = tmp;
  }
  return perm;
}

/// Construit la permutation inverse de [perm].
List<int> construireInverse(List<int> perm) {
  final inv = List<int>.filled(256, 0);
  for (int i = 0; i < 256; i++) {
    inv[perm[i]] = i;
  }
  return inv;
}

/// Protège une liste d'octets avec une clé et un décalage.
List<int> protegerOctets(List<int> octets, {required String cle, required int decalage}) {
  final perm = construirePermutation(cle);
  final d = decalage % 256;
  final resultat = <int>[];
  for (final b in octets) {
    final permute = perm[b & 0xFF];
    resultat.add((permute + d) % 256);
  }
  return resultat;
}

/// Déprotège une liste d'octets protégée par [protegerOctets].
List<int> deprotecterOctets(List<int> octets, {required String cle, required int decalage}) {
  final perm = construirePermutation(cle);
  final inv = construireInverse(perm);
  final d = decalage % 256;
  final resultat = <int>[];
  for (final b in octets) {
    final decale = (b - d + 256) % 256;
    resultat.add(inv[decale]);
  }
  return resultat;
}

/// Protège une chaîne (encodée en UTF-8) et renvoie les octets protégés.
List<int> protegerTexte(String texte, {required String cle, required int decalage}) {
  return protegerOctets(utf8.encode(texte), cle: cle, decalage: decalage);
}

/// Déprotège des octets et renvoie la chaîne d'origine.
String deprotecterTexte(List<int> octets, {required String cle, required int decalage}) {
  return utf8.decode(deprotecterOctets(octets, cle: cle, decalage: decalage));
}