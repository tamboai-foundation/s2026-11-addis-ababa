import 'package:test/test.dart';
import '../main.dart';

void main() {
  late GenerateurReponse gen;

  setUp(() {
    gen = GenerateurReponse(seed: 42);
    gen.entrainerCorpus([
      'ça va bien merci',
      'ça va bien merci',
      'ça va bien merci',
      'ça va très bien',
      'ça va très bien',
      'ça va mal aujourd hui',
      'ça va mal',
    ]);
  });

  test('les réponses varient (10 appels → au moins 2 réponses différentes)', () {
    final reponses = <String>{};
    for (int i = 0; i < 10; i++) {
      reponses.add(gen.repondre(motDepart: 'ça'));
    }
    expect(reponses.length, greaterThanOrEqualTo(2));
  });

  test('sur 10 000 tirages, les proportions respectent les fréquences annoncées', () {
    // On teste la roulette sur les suites de "ça" : "va" a 100 % ici,
    // donc on teste plutôt sur "va" : "bien" (5/7), "très" (2/7), "mal" (2/7) ?
    // Utilisons un corpus plus contrôlé :
    final g = GenerateurReponse(seed: 1);
    // "a" est suivi de "b" 3 fois et de "c" 1 fois → 75 % / 25 %
    g.entrainerCorpus(['a b', 'a b', 'a b', 'a c']);
    final freqs = g.frequences('a');
    expect(freqs['b'], closeTo(0.75, 1e-9));
    expect(freqs['c'], closeTo(0.25, 1e-9));

    // On compte les tirages sur 10 000 réponses d'un seul pas.
    // On utilise repondre avec longueurMax=1 pour ne tirer qu'un mot après "a".
    int nbB = 0, nbC = 0;
    for (int i = 0; i < 10000; i++) {
      final r = g.repondre(motDepart: 'a', longueurMax: 1);
      final mots = r.split(' ');
      if (mots.length > 1) {
        if (mots[1] == 'b') nbB++;
        if (mots[1] == 'c') nbC++;
      }
    }
    final total = nbB + nbC;
    expect(total, 10000);
    expect(nbB / total, closeTo(0.75, 0.02));
    expect(nbC / total, closeTo(0.25, 0.02));
  });

  test('deux mots jamais vus à la suite ne se suivent jamais', () {
    // Dans le corpus, "bien" n'est jamais suivi de "mal".
    // On vérifie qu'aucune réponse générée ne contient "bien mal".
    for (int i = 0; i < 100; i++) {
      final r = gen.repondre(motDepart: 'ça');
      expect(r.contains('bien mal'), false);
    }
  });

  test('un mot de départ inconnu ne fait pas planter', () {
    expect(() => gen.repondre(motDepart: 'inconnu'), returnsNormally);
  });

  test('corpus vide → réponse vide', () {
    final g = GenerateurReponse(seed: 1);
    expect(g.repondre(), '');
  });
}