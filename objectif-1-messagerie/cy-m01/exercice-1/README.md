# CY-M01 – Exercice 1 : Permutation alphabétique avec clé

## Méthode

Chaque lettre de l'alphabet est remplacée par une autre lettre selon une
permutation fixe (une clé alphabétique).

**Clé utilisée** : `QWERTYUIOPASDFGHJKLZXCVBNM`

Correspondance :
- A → Q, B → W, C → E, D → R, E → T, F → Y, ...
- Q → A, W → B, E → C, R → D, T → E, Y → F, ... (inverse)

## Règle d'or

La permutation est une **bijection** : chaque lettre protégée correspond à
une seule lettre d'origine. Il n'y a jamais deux lettres différentes qui
donnent la même lettre protégée.

## Propriété

Protéger puis déprotéger redonne exactement le message d'origine.

## Exemple

- Message : `BONJOUR`
- Protégé : `WGFPGXK`
- Déprotégé : `BONJOUR`