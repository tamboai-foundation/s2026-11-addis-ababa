# CY-M01 – Exercice 5 : Protection avancée des octets (XOR + flux de clé)

## Principe

On protège les octets d'un message en les combinant (XOR) avec un **flux
de clé pseudo-aléatoire** généré à partir d'une clé secrète. Contrairement
à une simple addition d'une clé fixe, le flux change à chaque position,
ce qui rend la protection beaucoup plus robuste.

### Génération du flux de clé

À partir d'une clé (chaîne), on initialise un générateur pseudo-aléatoire
déterministe (LCG : `x = (a * x + c) mod 2^32`). On en extrait un octet
par étape pour former le flux de clé, aussi long que le message.

### Protection

Pour chaque octet `b[i]` du message :
1. On génère l'octet de flux `k[i]`.
2. On applique : `c[i] = b[i] XOR k[i]`.

### Déprotection

XOR est involutif (`(b XOR k) XOR k = b`). On régénère le même flux à
partir de la même clé et on applique la même opération :
`b[i] = c[i] XOR k[i]`.

## Règle d'or

La transformation `x -> x XOR k` est une **bijection** sur `0..255` pour
chaque octet de clé `k` fixé. Chaque octet protégé correspond donc à un
seul octet d'origine.

## Avantage par rapport à une simple addition

- L'opération est bit à bit (XOR), pas arithmétique.
- Le flux de clé varie à chaque position : deux octets identiques dans le
  message ne donnent pas le même octet protégé.
- La clé peut être arbitrairement longue.

## Exemple

- Message : `"BONJOUR"` → octets `[66, 79, 78, 74, 79, 85, 82]`
- Clé : `"maCleSecrete"`
- Protégé : octets XORés avec le flux généré
- Déprotégé : retour au message d'origine