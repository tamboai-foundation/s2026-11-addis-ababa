# CY-M01 – Exercice 2 : Méthode paramétrable (permutation + décalage)

## Méthode

La méthode combine deux paramètres :

1. **Une clé alphabétique** (permutation fixe de l'alphabet) : `QWERTYUIOPASDFGHJKLZXCVBNM`
2. **Un décalage** `d` (entier de 0 à 25) appliqué circulairement.

### Protection

Pour chaque lettre du message :
1. On trouve son index dans l'alphabet (A=0, B=1, ..., Z=25).
2. On applique d'abord la permutation de base (clé) → nouvelle lettre.
3. On applique ensuite le décalage `d` → lettre finale protégée.

### Déprotection

On applique les opérations inverses dans l'ordre inverse :
1. Décalage inverse (`-d`).
2. Permutation inverse (clé).

## Nombre de possibilités

Avec une clé (26! permutations possibles) et un décalage (26 valeurs),
la méthode offre **26! × 26** combinaisons, bien plus que les 25 du
décalage de César.

## Règle d'or

La méthode reste une **bijection** : chaque lettre protégée correspond à
une seule lettre d'origine (permutation + décalage circulaire = bijection).

## Exemple

- Message : `BONJOUR`
- Clé : `QWERTYUIOPASDFGHJKLZXCVBNM`
- Décalage : `3`
- Protégé : (voir test)