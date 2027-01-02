/// IA-M01 – Exercice 1 : clavier de messagerie (modèle de bigrammes).
///
/// Apprentissage incrémental : chaque phrase ajoutée met à jour les compteurs
/// sans relire tout le corpus.

/// Modèle de bigrammes : pour chaque mot, associe les mots suivants à leur fréquence.
class Clavier {
  /// compteurs[word][next] = nombre d'occurrences de `next` après `word`.
  final Map<String, Map<String, int>> _compteurs = {};

  /// Nombre total de suites observées après chaque mot.
  final Map<String, int> _totaux = {};

  /// Découpe une phrase en mots (séparés par des espaces, ponctuation retirée).
  List<String> _decouper(String phrase) {
    return phrase
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
  }

  /// Entraîne le modèle sur une phrase (incrémental).
  void entrainer(String phrase) {
    final mots = _decouper(phrase);
    for (int i = 0; i < mots.length - 1; i++) {
      final w = mots[i];
      final next = mots[i + 1];
      final map = _compteurs.putIfAbsent(w, () => {});
      map[next] = (map[next] ?? 0) + 1;
      _totaux[w] = (_totaux[w] ?? 0) + 1;
    }
  }

  /// Entraîne le modèle sur plusieurs phrases.
  void entrainerCorpus(List<String> phrases) {
    for (final p in phrases) {
      entrainer(p);
    }
  }

  /// Renvoie les 3 suites les plus probables après [mot], avec leur fréquence
  /// (proportion sur le total des suites de [mot]). Liste vide si [mot] inconnu.
  List<MapEntry<String, double>> proposer(String mot) {
    final w = mot.toLowerCase();
    final map = _compteurs[w];
    final total = _totaux[w] ?? 0;
    if (map == null || total == 0) return [];
    final entries = map.entries
        .map((e) => MapEntry(e.key, e.value / total))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(3).toList();
  }

  /// Renvoie toutes les suites et leur fréquence pour [mot] (pour les tests).
  Map<String, double> frequences(String mot) {
    final w = mot.toLowerCase();
    final map = _compteurs[w];
    final total = _totaux[w] ?? 0;
    if (map == null || total == 0) return {};
    return map.map((k, v) => MapEntry(k, v / total));
  }

  /// Nombre de mots distincts connus.
  int get tailleVocabulaire => _compteurs.length;

  /// Réinitialise le modèle.
  void reinitialiser() {
    _compteurs.clear();
    _totaux.clear();
  }
}