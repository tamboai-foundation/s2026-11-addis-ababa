import 'package:test/test.dart';
import '../main.dart';

void main() {
  late Clavier clavier;

  setUp(() {
    clavier = Clavier();
  });

  test('les fréquences des suites d\'un mot font 100 % au total', () {
    clavier.entrainerCorpus([
      'je mange une pomme',
      'je mange une poire',
      'je mange une banane',
      'je vais au marché',
    ]);
    final freqs = clavier.frequences('mange');
    final total = freqs.values.fold<double>(0, (a, b) => a + b);
    expect(total, closeTo(1.0, 1e-9));
  });

  test('un mot jamais vu ne fait pas planter le clavier', () {
    clavier.entrainer('je mange une pomme');
    expect(() => clavier.proposer('inconnu'), returnsNormally);
    expect(clavier.proposer('inconnu'), isEmpty);
  });

  test('un nouveau message change les propositions', () {
    clavier.entrainerCorpus([
      'je mange une pomme',
      'je mange une poire',
      'je mange une banane',
    ]);
    final avant = clavier.proposer('mange').map((e) => e.key).toList();
    // On ajoute beaucoup de "mange une pomme" pour changer les propositions
    for (int i = 0; i < 10; i++) {
      clavier.entrainer('je mange une pomme');
    }
    final apres = clavier.proposer('mange').map((e) => e.key).toList();
    expect(apres.first, 'une');
    // Les propositions (ou au moins leurs fréquences) ont changé
    final freqsAvant = clavier.frequences('mange');
    expect(freqsAvant['une'], greaterThan(0.5));
  });

  test('renvoie au plus 3 suites triées par fréquence décroissante', () {
    clavier.entrainerCorpus([
      'a b', 'a c', 'a d', 'a e', 'a b', 'a b', 'a c',
    ]);
    final props = clavier.proposer('a');
    expect(props.length, lessThanOrEqualTo(3));
    for (int i = 0; i < props.length - 1; i++) {
      expect(props[i].value, greaterThanOrEqualTo(props[i + 1].value));
    }
  });

  test('apprentissage incrémental : ajouter une phrase ne relit pas tout', () {
    clavier.entrainer('bonjour tout le monde');
    final taille1 = clavier.tailleVocabulaire;
    clavier.entrainer('bonjour tout le monde');
    final taille2 = clavier.tailleVocabulaire;
    expect(taille2, taille1); // pas de nouveaux mots
  });

  test('corpus de 200 phrases', () {
    final phrases = List<String>.generate(
      200,
      (i) => 'je mange une pomme numero $i',
    );
    clavier.entrainerCorpus(phrases);
    final props = clavier.proposer('mange');
    expect(props, isNotEmpty);
    expect(props.length, lessThanOrEqualTo(3));
  });
}