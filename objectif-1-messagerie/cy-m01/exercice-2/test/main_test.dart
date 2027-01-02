import 'package:test/test.dart';
import '../main.dart';

void main() {
  const cle = 'QWERTYUIOPASDFGHJKLZXCVBNM';

  test('protéger puis déprotéger redonne le message', () {
    const message = 'BONJOUR';
    final protege = proteger(message, cle: cle, decalage: 3);
    expect(deprotecter(protege, cle: cle, decalage: 3), message);
  });

  test('la méthode est une bijection', () {
    // Vérifie que pour chaque lettre protégée, la déprotection redonne
    // exactement la lettre d'origine.
    for (int d = 0; d < 26; d++) {
      for (final c in alphabet.split('')) {
        final p = proteger(c, cle: cle, decalage: d);
        expect(deprotecter(p, cle: cle, decalage: d), c);
      }
    }
  });

  test('un message complexe est bien protégé et déprotégé', () {
    const message = 'HELLO WORLD';
    final protege = proteger(message, cle: cle, decalage: 7);
    expect(deprotecter(protege, cle: cle, decalage: 7), message);
  });

  test('les caractères non alphabétiques sont conservés', () {
    const message = 'A-B 12!';
    final protege = proteger(message, cle: cle, decalage: 5);
    expect(deprotecter(protege, cle: cle, decalage: 5), message);
  });

  test('la méthode est paramétrable : décalages différents → résultats différents', () {
    const message = 'BONJOUR';
    final p1 = proteger(message, cle: cle, decalage: 1);
    final p2 = proteger(message, cle: cle, decalage: 5);
    expect(p1, isNot(equals(p2)));
  });
}