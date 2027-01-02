import 'package:test/test.dart';
import '../main.dart';

void main() {
  const cle = 'maCleSecrete';

  test('protéger puis déprotéger redonne le message', () {
    const message = 'Bonjour éàü';
    final protege = protegerTexte(message, cle: cle, decalage: 42);
    final deprotecte = deprotecterTexte(protege, cle: cle, decalage: 42);
    expect(deprotecte, message);
  });

  test('la permutation est une bijection sur 256 octets', () {
    final perm = construirePermutation(cle);
    expect(perm.toSet().length, 256);
    for (int i = 0; i < 256; i++) {
      expect(perm[i] >= 0 && perm[i] < 256, true);
    }
  });

  test('tous les octets 0..255 sont protégés et déprotégés', () {
    final octets = List<int>.generate(256, (i) => i);
    final protege = protegerOctets(octets, cle: cle, decalage: 7);
    final deprotecte = deprotecterOctets(protege, cle: cle, decalage: 7);
    expect(deprotecte, octets);
  });

  test('la méthode est paramétrable : décalages différents → résultats différents', () {
    final octets = List<int>.generate(256, (i) => i);
    final p1 = protegerOctets(octets, cle: cle, decalage: 1);
    final p2 = protegerOctets(octets, cle: cle, decalage: 5);
    expect(p1, isNot(equals(p2)));
  });

  test('clés différentes → résultats différents', () {
    final octets = List<int>.generate(256, (i) => i);
    final p1 = protegerOctets(octets, cle: 'cle1', decalage: 0);
    final p2 = protegerOctets(octets, cle: 'cle2', decalage: 0);
    expect(p1, isNot(equals(p2)));
  });

  test('les octets protégés restent dans 0..255', () {
    final octets = List<int>.generate(256, (i) => i);
    final protege = protegerOctets(octets, cle: cle, decalage: 123);
    for (final b in protege) {
      expect(b >= 0 && b < 256, true);
    }
  });
}