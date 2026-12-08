# Spécification B d'un système de gestion d'hospitalisation

## 1. Données

| Élément | Rôle |
|---|---|
| `PATIENTS`, `SOINS` | ensembles abstraits des patients et des soins |
| `RESULTAT` | `hospitalise` ou `attente` |
| `maxLit` | nombre maximum de lits (`NAT1`), numérotés `1..maxLit` |
| `PAT_HOS` | patients hospitalisés |
| `occupation` | lit occupé par chaque patient hospitalisé |
| `PAT_ATT` | file d'attente FIFO |
| `soins` | soins affectés aux patients hospitalisés |
| `patients_archives`, `archive` | patients sortis et soins qu'ils ont eus |

## 2. Propriétés (invariant)

| Règle de l'énoncé | Formalisation |
|---|---|
| Un patient occupe un et un seul lit, nombre de lits borné | `occupation : PAT_HOS >-> 1..maxLit` (injection totale) |
| File d'attente FIFO, sans doublon | `PAT_ATT : iseq(PATIENTS)` |
| Hospitalisé ou en attente, jamais les deux | `ran(PAT_ATT) /\ PAT_HOS = {}` |
| Priorité à la liste d'attente | `PAT_ATT /= [] => ran(occupation) = 1..maxLit` |
| Soins réservés aux hospitalisés | `soins : PAT_HOS <-> SOINS` |
| Archivage du patient et de ses soins | `archive : PATIENTS <-> SOINS`, `dom(archive) <: patients_archives` |

`patients_archives` conserve aussi les patients sortis sans aucun soin, que la relation
`archive` seule ne garderait pas.

## 3. Opérations

- **`lt, res <-- hospitaliser(pp)`** : exige un patient ni hospitalisé ni en attente. S'il reste
  un lit libre, il en reçoit un avec un ensemble (éventuellement vide) de soins. Sinon il est
  ajouté en fin de file.
- **`prescrire(ss, pp)`** : ajoute le soin `ss` au patient hospitalisé `pp`.
- **`lt <-- sortir(pp)`** : archive le patient et ses soins et retourne le lit libéré. Si la file
  n'est pas vide, son premier patient prend ce lit et reçoit des soins.

## 4. Choix de modélisation

- `pp` et `ss` remplacent `p` et `s` de l'énoncé : Atelier B n'accepte pas les identificateurs
  d'une seule lettre.
- La machine s'appelle `hospitalisation`, comme le fichier `hospitalisation.mch`.
- `lt = 0` signifie « aucun lit attribué » (cas `attente`).
- Limite : `archive` fusionne les soins de plusieurs séjours d'un même patient.

## 5. Machine

Voir le fichier [`hospitalisation.mch`](../hospitalisation.mch).
