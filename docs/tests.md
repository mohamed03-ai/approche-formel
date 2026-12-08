# Scénarios de vérification

**État : à exécuter.** Aucun résultat n'a encore été observé.

## Atelier B

| Vérification | Résultat |
|---|---|
| Type-check de `hospitalisation.mch` | à faire |
| Génération des obligations de preuve | à faire |
| Prouveur automatique (prouvées / total) | à faire |

## ProB (maxLit = 2, trois patients P1, P2, P3)

| # | Action | Attendu | Résultat |
|---|---|---|---|
| 1 | `hospitaliser(P1)` puis `hospitaliser(P2)` | `hospitalise`, deux lits différents | à faire |
| 2 | `hospitaliser(P3)` | `lt = 0`, `res = attente` | à faire |
| 3 | `prescrire` pour P3 | opération non activable | à faire |
| 4 | `sortir(P1)` | lit de P1 rendu et attribué à P3, P1 archivé | à faire |
| 5 | Model checking | aucune violation d'invariant | à faire |
