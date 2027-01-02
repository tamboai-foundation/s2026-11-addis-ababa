import 'package:test/test.dart';
import '../main.dart';

void main() {
  test('protéger puis déprotéger redonne le message', () {
    const message = 'BONJOUR';
    final protege = proteger(message);
    expect(deprotecter(protege), message);
  });

  test('la permutation est une bijection (règle d\'or)', () {
    final protege = cle.split('');
    expect(protege.toSet().length, alphabet.length);
  });

  test('un message complexe est bien protégé et déprotégé', () {
    const message = 'HELLO WORLD';
    final protege = proteger(message);
    expect(deprotecter(protege), message);
  });

  test('les caractères non alphabétiques sont conservés', () {
    const message = 'A-B 12!';
    final protege = proteger(message);
    expect(deprotecter(protege), message);
  });

    test('exemple concret', () {
    expect(proteger('BONJOUR'), 'WGFPGXK');
    expect(deprotecter('WGFPGXK'), 'BONJOUR');
  });
}