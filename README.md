# Gestion d'hospitalisation de patients (Méthode B)

Projet du module *Approches formelles de développement* : spécification formelle d'un service
médical en Méthode B.

## Règles du système

- Le service dispose de `maxLit` lits numérotés ; un patient hospitalisé occupe un et un seul lit.
- Sans lit libre, le patient rejoint une file d'attente FIFO, prioritaire dès qu'un lit se libère.
- Un patient est soit hospitalisé, soit en attente, jamais les deux.
- Les soins ne sont prescrits qu'aux patients hospitalisés.
- À la sortie, le patient et ses soins sont archivés.
