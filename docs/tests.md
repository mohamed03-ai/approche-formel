# Scénarios de vérification

**État :** Atelier B exécuté le 8 décembre 2026 ; scénarios ProB à exécuter.

## Atelier B

| Vérification | Résultat |
|---|---|
| Type-check de `hospitalisation.mch` | OK |
| Génération des obligations de preuve | OK, 36 obligations |
| Prouveur automatique, forces 0 et 1 (prouvées / total) | 29 / 36 |

Les 7 obligations non prouvées automatiquement :

| Obligation | Ce qu'il faut montrer |
|---|---|
| `hospitaliser.2` | `occupation` reste une injection après ajout de `pp` |
| `hospitaliser.6` | la file reste sans doublon après ajout de `pp` |
| `sortir.4` | `soins` reste limité aux hospitalisés (file vide) |
| `sortir.9` | `occupation` reste une injection après réattribution du lit |
| `sortir.10` | la queue de la file reste sans doublon |
| `sortir.11` | aucun patient à la fois hospitalisé et en attente |
| `sortir.13` | `soins` reste limité aux hospitalisés (file non vide) |

## ProB (maxLit = 2, trois patients P1, P2, P3)

| # | Action | Attendu | Résultat |
|---|---|---|---|
| 1 | `hospitaliser(P1)` puis `hospitaliser(P2)` | `hospitalise`, deux lits différents | à faire |
| 2 | `hospitaliser(P3)` | `lt = 0`, `res = attente` | à faire |
| 3 | `prescrire` pour P3 | opération non activable | à faire |
| 4 | `sortir(P1)` | lit de P1 rendu et attribué à P3, P1 archivé | à faire |
| 5 | Model checking | aucune violation d'invariant | à faire |
