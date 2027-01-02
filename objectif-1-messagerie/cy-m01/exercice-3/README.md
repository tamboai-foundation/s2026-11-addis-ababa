# CY-M01 – Exercice 3 : Protection de l'ASCII étendu (256 caractères)

## Méthode

On travaille sur les **octets** (valeurs 0 à 255) plutôt que sur les lettres.
La méthode est paramétrable par :

1. **Une clé** (chaîne de caractères) qui sert à construire une permutation de 256 octets.
2. **Un décalage** `d` (entier de 0 à 255) appliqué circulairement.

### Construction de la permutation à partir de la clé

1. On initialise un tableau `perm` de 256 octets : `perm[i] = i`.
2. On mélange `perm` de façon déterministe en utilisant les octets de la clé
   (algorithme de Fisher-Yates avec un générateur pseudo-aléatoire initialisé par la clé).
3. La permutation obtenue est une bijection sur `0..255`.

### Protection

Pour chaque octet `b` du message :
1. On applique la permutation : `b1 = perm[b]`.
2. On applique le décalage circulaire : `b2 = (b1 + d) mod 256`.
3. On écrit `b2`.

### Déprotection

On applique les opérations inverses dans l'ordre inverse :
1. Décalage inverse : `b1 = (b2 - d + 256) mod 256`.
2. Permutation inverse : `b = invPerm[b1]`.

## Règle d'or

La méthode est une **bijection** sur `0..255` : chaque octet protégé correspond
à un seul octet d'origine. Il n'y a jamais deux octets différents qui donnent
le même octet protégé.

## Nombre de possibilités

Avec une permutation de 256 octets (256! possibilités) et un décalage (256 valeurs),
la méthode offre **256! × 256** combinaisons, ce qui permet de gérer une
quantité énorme de conversations.

## Exemple

- Message : `"Bonjour éàü"` (encodé en UTF-8 / Latin-1)
- Clé : `"maCleSecrete"`
- Décalage : `42`
- Protégé : (voir test)