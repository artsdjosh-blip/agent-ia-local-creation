# Ce que démontrent ces deux jeux

Ce dossier contient **deux jeux jouables**, chacun dans **un seul fichier HTML** sans aucune dépendance :
ouvre `jeu.html` ou `shmup.html` par double-clic, ça fonctionne hors ligne.

## Ce n'est pas un catalogue de jeux — c'est une preuve de méthode

Les deux jeux ont été produits par **la même chaîne d'agents**, à partir de **deux briefs différents** :

| | Jeu de plateformes | Shoot'em up |
|---|---|---|
| Brief | 6 plateformes, 3 pièces, un drapeau | vagues d'ennemis, tir, 3 vies |
| Taille | 8 258 octets | 11 436 octets |
| Produit par | Code (écriture) → Testeur (vérification) → Sentinelle (verdict) → Archiviste (archivage) |
| Vérification indépendante | `node --check` + rendu navigateur | `node --check` + rendu navigateur |

Le second jeu prouve que le premier n'était pas un coup de chance : **le même pipeline, un autre brief, un autre résultat jouable**.

## Ce que ça démontre pour le concours

1. **Un agent local peut produire du code exécutable**, pas seulement du texte.
2. **La chaîne est reproductible** : deux fois, sans intervention manuelle sur le contenu.
3. **La vérification est intégrée** : chaque jeu a son rapport de test et son verdict.
4. **Le résultat est vérifiable par n'importe qui** : un fichier, un navigateur, aucun compte, aucune installation.

## Ce que ça ne démontre pas

Ce sont des jeux **simples**, écrits en une session. Ce n'est ni un moteur de jeu, ni un jeu commercial.
La démonstration porte sur **la fabrication assistée et vérifiée**, pas sur la qualité ludique.

## Crédits

Écrits par les agents du projet (modèle local Qwen 3.6 35B via llama.cpp), orchestrés par Timon.
Les rapports de vérification sont dans `rapport-test.md` et `rapport-test-shmup.md`.
