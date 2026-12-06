# Les jeux — quatre fichiers, quatre démonstrations
> Tout ceci tourne sur un PC resté à la maison ; les agents ont été lancés et suivis depuis un téléphone
> ou un autre ordinateur, pas depuis la machine qui travaille.

Ce dossier contient **quatre jeux jouables**, chacun dans **un seul fichier HTML** sans aucune dépendance :
ouvre le fichier par double-clic, ça fonctionne hors ligne, sans installation ni compte.

| Jeu | Fichier | Taille | Comment jouer |
|---|---|---|---|
| Shoot'em up | `shmup.html` | 13,7 Ko | flèches, `Espace` pour tirer, `R` pour recommencer |
| Plateformes | `jeu.html` | 8,1 Ko | flèches, `Espace` pour sauter, `R` pour recommencer |
| Pong | `pong.html` | 3,1 Ko | souris ou flèches ; premier à 5 points |
| Casse-briques | `casse-briques.html` | 3,6 Ko | souris ; détruire toutes les briques |

## Ce n'est pas un catalogue de jeux — c'est une preuve de méthode

**Les deux premiers** ont été produits par **la même chaîne d'agents**, à partir de **deux briefs différents** :

| | Jeu de plateformes | Shoot'em up |
|---|---|---|
| Brief | 6 plateformes, 3 pièces, un drapeau | vagues d'ennemis, tir, 3 vies |
| Produit par | Code (écriture) → Testeur (vérification) → Sentinelle (verdict) → Archiviste (archivage) |
| Vérification | rapport de test + verdict, dans ce dossier |

Le second jeu prouve que le premier n'était pas un coup de chance : **le même pipeline, un autre brief, un autre résultat jouable**.

**Pong et casse-briques** sont venus plus tard : deux briefs courts confiés aux agents de l'équipe
« multimedia », deux fichiers autonomes produits puis vérifiés, là encore sans intervention manuelle sur le code.

## Ce que ça démontre pour le concours

1. **Un agent local peut produire du code exécutable**, pas seulement du texte.
2. **La chaîne est reproductible** : plusieurs fois, avec des briefs différents.
3. **La vérification est intégrée** : chaque jeu a son rapport de test, et une vérification globale est dans `VERIFICATION.md`.
4. **Le résultat est vérifiable par n'importe qui** : un fichier, un navigateur, aucune installation.

## Ce que ça ne démontre pas

Ce sont des jeux **simples**, écrits rapidement. Ce n'est ni un moteur de jeu, ni un jeu commercial.
La démonstration porte sur **la fabrication assistée et vérifiée**, pas sur la qualité ludique.
Graphismes minimalistes, aucun son, pas de contrôle tactile.

## Crédits

Écrits par les agents du projet (modèles locaux via llama.cpp), orchestrés par Timon.
Les rapports de vérification détaillés sont dans `rapport-test.md` et `rapport-test-shmup.md`.
