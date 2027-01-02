/// CY-M01 – Exercice 4 : fonction sur les nombres (transformation affine modulaire).
///
/// Chaque caractère est converti en son code (octet), puis transformé par :
///   y = (a * x + b) mod m
/// avec `a` premier avec `m` pour que la transformation soit inversible.
///
/// La déprotection utilise l'inverse modulaire de `a` :
///   x = a⁻¹ * (y - b) mod m

import 'dart:convert';

/// Calcule l'inverse modulaire de [a] modulo [m] (algorithme d'Euclide étendu).
/// Renvoie -1 si l'inverse n'existe pas (a et m non premiers entre eux).
int inverseModulaire(int a, int m) {
  int t = 0, newT = 1;
  int r = m, newR = a % m;
  while (newR != 0) {
    final q = r ~/ newR;
    final tmpT = t - q * newT;
    t = newT;
    newT = tmpT;
    final tmpR = r - q * newR;
    r = newR;
    newR = tmpR;
  }
  if (r > 1) return -1; // pas d'inverse
  if (t < 0) t += m;
  return t;
}

/// Vérifie que [a] et [m] sont premiers entre eux.
bool sontPremiersEntreEux(int a, int m) {
  int x = a.abs(), y = m.abs();
  while (y != 0) {
    final tmp = y;
    y = x % y;
    x = tmp;
  }
  return x == 1;
}

/// Protège une liste d'octets par transformation affine modulaire.
List<int> protegerOctets(
  List<int> octets, {
  required int a,
  required int b,
  int m = 256,
}) {
  if (!sontPremiersEntreEux(a, m)) {
    throw ArgumentError('a ($a) et m ($m) doivent être premiers entre eux');
  }
  final bb = b % m;
  return octets.map((x) => (a * (x % m) + bb) % m).toList();
}

/// Déprotège une liste d'octets protégée par [protegerOctets].
List<int> deprotecterOctets(
  List<int> octets, {
  required int a,
  required int b,
  int m = 256,
}) {
  final inv = inverseModulaire(a, m);
  if (inv == -1) {
    throw ArgumentError('a ($a) n\'est pas inversible modulo $m');
  }
  final bb = b % m;
  return octets.map((y) => ((inv * (y - bb)) % m + m) % m).toList();
}

/// Protège une chaîne (UTF-8) et renvoie les octets protégés.
List<int> protegerTexte(
  String texte, {
  required int a,
  required int b,
  int m = 256,
}) {
  return protegerOctets(utf8.encode(texte), a: a, b: b, m: m);
}

/// Déprotège des octets et renvoie la chaîne d'origine.
String deprotecterTexte(
  List<int> octets, {
  required int a,
  required int b,
  int m = 256,
}) {
  return utf8.decode(deprotecterOctets(octets, a: a, b: b, m: m));
}