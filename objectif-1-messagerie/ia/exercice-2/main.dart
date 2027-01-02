/// IA-M01 – Exercice 2 : l'ami qui ne récite pas.
///
/// Générateur de réponses mot après mot, avec un hasard contrôlé (roulette)
/// basé sur les fréquences des bigrammes observés dans le corpus.

import 'dart:math';

/// Générateur de réponses avec apprentissage incrémental et roulette.
class GenerateurReponse {
  /// compteurs[word][next] = nombre d'occurrences de `next` après `word`.
  final Map<String, Map<String, int>> _compteurs = {};
  final Map<String, int> _totaux = {};
  final Set<String> _motsDeFin = {};

  final Random _rng;

  GenerateurReponse({int? seed}) : _rng = Random(seed);

  List<String> _decouper(String phrase) {
    return phrase
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
  }

  /// Entraîne le modèle sur une réponse.
  void entrainer(String reponse) {
    final mots = _decouper(reponse);
    if (mots.isEmpty) return;
    for (int i = 0; i < mots.length - 1; i++) {
      final w = mots[i];
      final next = mots[i + 1];
      final map = _compteurs.putIfAbsent(w, () => {});
      map[next] = (map[next] ?? 0) + 1;
      _totaux[w] = (_totaux[w] ?? 0) + 1;
    }
    _motsDeFin.add(mots.last);
  }

  /// Entraîne sur plusieurs réponses.
  void entrainerCorpus(List<String> reponses) {
    for (final r in reponses) {
      entrainer(r);
    }
  }

  /// Tire un mot au sort selon une roulette pondérée par [poids].
  /// [poids] est une liste de couples (mot, poids > 0).
  String _roulette(List<MapEntry<String, int>> poids) {
    final total = poids.fold<int>(0, (s, e) => s + e.value);
    var tirage = _rng.nextInt(total);
    for (final e in poids) {
      tirage -= e.value;
      if (tirage < 0) return e.key;
    }
    return poids.last.key;
  }

  /// Génère une réponse à partir de [motDepart] (ou d'un mot aléatoire du corpus).
  /// [longueurMax] limite le nombre de mots générés.
  String repondre({String? motDepart, int longueurMax = 20}) {
    if (_compteurs.isEmpty) return '';
    String courant;
    if (motDepart != null && _compteurs.containsKey(motDepart.toLowerCase())) {
      courant = motDepart.toLowerCase();
    } else {
      // Mot de départ aléatoire parmi les mots connus
      final mots = _compteurs.keys.toList();
      courant = mots[_rng.nextInt(mots.length)];
    }
    final resultat = <String>[courant];
    for (int i = 0; i < longueurMax; i++) {
      if (_motsDeFin.contains(courant)) break;
      final map = _compteurs[courant];
      if (map == null || map.isEmpty) break;
      final poids = map.entries.toList();
      courant = _roulette(poids);
      resultat.add(courant);
    }
    return resultat.join(' ');
  }

  /// Renvoie les fréquences des suites de [mot] (pour les tests).
  Map<String, double> frequences(String mot) {
    final w = mot.toLowerCase();
    final map = _compteurs[w];
    final total = _totaux[w] ?? 0;
    if (map == null || total == 0) return {};
    return map.map((k, v) => MapEntry(k, v / total));
  }

  /// Nombre de mots distincts connus.
  int get tailleVocabulaire => _compteurs.length;
}