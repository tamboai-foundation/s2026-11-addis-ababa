import 'package:test/test.dart';
import '../main.dart';

void main() {
  test('protéger puis déprotéger redonne le message', () {
    const message = 'BONJOUR';
    final protege = protegerTexte(message, a: 17, b: 42);
    final deprotecte = deprotecterTexte(protege, a: 17, b: 42);
    expect(deprotecte, message);
  });

  test('la fonction affine est une bijection sur 0..255', () {
    final octets = List<int>.generate(256, (i) => i);
    final protege = protegerOctets(octets, a: 17, b: 42);
    // Tous les octets protégés sont distincts
    expect(protege.toSet().length, 256);
  });

  test('tous les octets 0..255 sont protégés et déprotégés', () {
    final octets = List<int>.generate(256, (i) => i);
    final protege = protegerOctets(octets, a: 17, b: 42);
    final deprotecte = deprotecterOctets(protege, a: 17, b: 42);
    expect(deprotecte, octets);
  });

  test('un message avec accents et symboles est bien protégé/déprotégé', () {
    const message = 'Bonjour éàü !@#';
    final protege = protegerTexte(message, a: 17, b: 42);
    final deprotecte = deprotecterTexte(protege, a: 17, b: 42);
    expect(deprotecte, message);
  });

  test('paramètres différents → résultats différents', () {
    const message = 'BONJOUR';
    final p1 = protegerTexte(message, a: 17, b: 42);
    final p2 = protegerTexte(message, a: 17, b: 43);
    final p3 = protegerTexte(message, a: 19, b: 42);
    expect(p1, isNot(equals(p2)));
    expect(p1, isNot(equals(p3)));
  });

  test('a non premier avec m lève une erreur', () {
    expect(() => protegerOctets([65], a: 2, b: 0),
        throwsA(isA<ArgumentError>()));
  });

  test('inverseModulaire est correct', () {
    // 17 * 241 = 4097 ≡ 1 mod 256
    expect(inverseModulaire(17, 256), 241);
  });
}