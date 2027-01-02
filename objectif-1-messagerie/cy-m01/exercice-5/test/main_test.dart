import 'package:test/test.dart';
import '../main.dart';

void main() {
  const cle = 'maCleSecrete';

  test('protéger puis déprotéger redonne le message', () {
    const message = 'BONJOUR';
    final protege = protegerTexte(message, cle: cle);
    final deprotecte = deprotecterTexte(protege, cle: cle);
    expect(deprotecte, message);
  });

  test('XOR est involutif : deux fois la même clé redonne le message', () {
    final octets = List<int>.generate(256, (i) => i);
    final p1 = protegerOctets(octets, cle: cle);
    final p2 = protegerOctets(p1, cle: cle);
    expect(p2, octets);
  });

  test('le flux de clé change à chaque position', () {
    final flux = genererFlux(cle, 100);
    // Vérifie que le flux n'est pas constant
    expect(flux.toSet().length, greaterThan(1));
  });

  test('deux octets identiques donnent des résultats différents', () {
    final octets = [65, 65, 65, 65, 65];
    final protege = protegerOctets(octets, cle: cle);
    // Grâce au flux de clé, les octets protégés sont différents
    expect(protege.toSet().length, greaterThan(1));
  });

  test('clés différentes → résultats différents', () {
    const message = 'BONJOUR';
    final p1 = protegerTexte(message, cle: 'cle1');
    final p2 = protegerTexte(message, cle: 'cle2');
    expect(p1, isNot(equals(p2)));
  });

  test('un message avec accents et symboles est bien protégé/déprotégé', () {
    const message = 'Bonjour éàü !@#';
    final protege = protegerTexte(message, cle: cle);
    final deprotecte = deprotecterTexte(protege, cle: cle);
    expect(deprotecte, message);
  });

  test('les octets protégés restent dans 0..255', () {
    final octets = List<int>.generate(256, (i) => i);
    final protege = protegerOctets(octets, cle: cle);
    for (final b in protege) {
      expect(b >= 0 && b < 256, true);
    }
  });
}