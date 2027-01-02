# IA-M01 – Exercice 1 : le clavier de votre messagerie

## Principe

On construit un modèle de **bigrammes** (suites de 2 mots) à partir d'un
corpus de phrases. Pour chaque mot, on mémorise les mots qui le suivent
et leur fréquence.

### Entraînement

- On découpe chaque phrase en mots (séparés par des espaces, ponctuation retirée).
- Pour chaque paire consécutive `(mot1, mot2)`, on incrémente le compteur
  de `mot2` après `mot1`.
- L'entraînement se fait **phrase par phrase** (incrémental) : ajouter une
  nouvelle phrase ne relit pas tout le corpus.

### Prédiction

Après un mot `w`, on regarde les suites possibles et leurs fréquences.
On renvoie les **3 suites les plus probables** avec leur fréquence
(proportion sur le total des suites de `w`).

### Cas d'un mot jamais vu

Si `w` n'a jamais été vu, on renvoie une liste vide (ou les mots les plus
fréquents du corpus) — le clavier ne plante pas.

### Apprentissage continu

Chaque nouveau message envoyé est ajouté au modèle (incrémental), ce qui
change les propositions suivantes sans tout recalculer.

## Tests

- Les fréquences des suites d'un mot font 100 % au total.
- Un mot jamais vu ne fait pas planter le clavier.
- Un nouveau message change les propositions.