/// CY-M01 – Exercice 5 : protection avancée des octets (XOR + flux de clé).
///
/// On génère un flux d'octets pseudo-aléatoires à partir d'une clé, puis on
/// XOR chaque octet du message avec l'octet correspondant du flux.
/// XOR étant involutif, la déprotection utilise la même opération.

import 'dart:convert';

/// Génère un flux de [longueur] octets à partir de [cle] (LCG déterministe).
List<int> genererFlux(String cle, int longueur) {
  // Initialisation du générateur à partir de la clé.
  int etat = 0x9E3779B9; // graine arbitraire
  for (final code in utf8.encode(cle)) {
    etat = ((etat * 31) + code) & 0xFFFFFFFF;
  }
  // LCG : x = (a * x + c) mod 2^32
  const a = 1664525;
  const c = 1013904223;
  final flux = <int>[];
  for (int i = 0; i < longueur; i++) {
    etat = (a * etat + c) & 0xFFFFFFFF;
    // On prend l'octet de poids fort (ou n'importe quel octet) du générateur.
    flux.add((etat >> 16) & 0xFF);
  }
  return flux;
}

/// Protège une liste d'octets avec la clé [cle] (XOR avec flux de clé).
List<int> protegerOctets(List<int> octets, {required String cle}) {
  final flux = genererFlux(cle, octets.length);
  final resultat = <int>[];
  for (int i = 0; i < octets.length; i++) {
    resultat.add((octets[i] & 0xFF) ^ flux[i]);
  }
  return resultat;
}

/// Déprotège une liste d'octets protégée par [protegerOctets].
List<int> deprotecterOctets(List<int> octets, {required String cle}) {
  // XOR est involutif : la même opération déprotège.
  return protegerOctets(octets, cle: cle);
}

/// Protège une chaîne (UTF-8) et renvoie les octets protégés.
List<int> protegerTexte(String texte, {required String cle}) {
  return protegerOctets(utf8.encode(texte), cle: cle);
}

/// Déprotège des octets et renvoie la chaîne d'origine.
String deprotecterTexte(List<int> octets, {required String cle}) {
  return utf8.decode(deprotecterOctets(octets, cle: cle));
}