# IA-M01 – Exercice 2 : l'ami qui ne récite pas

## Principe

On construit un générateur de réponses qui écrit **mot après mot** en
utilisant un modèle de bigrammes et un **hasard contrôlé** (roulette).

### Entraînement

- On découpe chaque réponse en mots.
- Pour chaque paire consécutive `(mot1, mot2)`, on incrémente le compteur.
- On mémorise aussi les mots de fin (dernier mot d'une réponse).

### Génération d'une réponse

1. On part d'un mot de départ (ex. `bonjour` ou un mot aléatoire du corpus).
2. À chaque étape, on regarde les suites possibles du mot courant.
3. On tire au sort la suite suivante selon une **roulette** : la probabilité
   de chaque suite est proportionnelle à sa fréquence observée.
4. On s'arrête quand on atteint un mot de fin ou une longueur maximale.

### Hasard contrôlé

La roulette garantit que :
- Les réponses **varient** (aléatoire).
- Sur un grand nombre de tirages, les mots sortent dans les **proportions
  annoncées** (fréquences observées).
- Deux mots jamais vus à la suite **ne se suivent jamais** (transition
  impossible si le compteur est 0).

## Tests

- Les réponses varient (10 appels donnent au moins 2 réponses différentes).
- Sur 10 000 tirages, les proportions respectent les fréquences annoncées.
- Deux mots jamais vus à la suite ne se suivent jamais.