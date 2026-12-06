# Captures — comment Timon travaille
> Tout ceci tourne sur un PC resté à la maison ; les agents ont été lancés et suivis depuis un téléphone
> ou un autre ordinateur, pas depuis la machine qui travaille.

Ces images sont de vraies captures de la fenêtre Timon prises pendant le test n°3 (trois épisodes en chaîne), le 3 décembre 2026.

| Fichier | Ce qu'on voit |
|---|---|
| `01-kanban-test3.png` | Le Kanban au début de la chaîne : **1 tâche EN COURS** (« Écrire les 3 épisodes — premier jet »), **5 EN ATTENTE**, les cartes déjà terminées à droite. En haut : l'orchestrateur **DeepKi inactif** et l'agent **Ecriture** en train de réfléchir. Chaque carte affiche le modèle utilisé (`custom:llama.cpp-local:qwen3.6-35b`) et le rôle (`chore`, `review`). |
| `02-chaine-en-cours.png` | La chaîne avance : **EN COURS = 0** (« Dispatcher au repos »), **4 EN ATTENTE**, et à droite **TERMINÉ** contient maintenant « Écrire les 3 épisodes », « Passage sombre — épisode 2 » et l'archivage. En haut : **Finition réfléchit 2m10s**, Sombre et Écriture inactifs. |

## Comment les captures ont été prises

```powershell
# capture de la fenêtre Timon
powershell -ExecutionPolicy Bypass -File .\capture-fenetre.ps1 `
    -ProcessName Timon -Destination C:\...\capture.png

# ou capture plein écran
powershell -ExecutionPolicy Bypass -File .\capture-fenetre.ps1 `
    -Destination C:\...\ecran.png -PleinEcran
```

Le script amène la fenêtre au premier plan, la maximise temporairement, capture sa zone, puis rend la fenêtre à son état d'origine.

## Ce que ces images démontrent

1. **La répartition** : plusieurs tâches, plusieurs agents, plusieurs modèles visibles sur chaque carte.
2. **La dépendance** : les tâches restent « En attente » tant que la précédente n'est pas terminée.
3. **Le passage de relais** : l'agent qui travaille est mis en avant en haut (« Finition réfléchit 2m10s »), les autres sont « inactif ».
4. **La traçabilité** : chaque carte porte son agent, son rôle, son modèle et son avancement.

## Captures prises par l'utilisateur (03/12)

| Fichier | Ce qu'on voit |
|---|---|
| `04-kanban-test1-utilisateur.png` | Le Kanban du **test 1** au milieu de la chaîne : 1 tâche EN COURS (« Vérifier la structure du storyboard »), 2 EN ATTENTE, 2 TERMINÉES. En haut : DeepKi, Correction, Sentinelle qui réfléchissent. |
| `05-kanban-test3-utilisateur.png` | Le Kanban du **test 3** : **5 EN ATTENTE**, 1 EN COURS (« Écrire les 3 épisodes — premier jet »), **10 TERMINÉES**. On voit l'accumulation des tests précédents et la chaîne en cours. |

Ces deux images sont des captures d'écran **de l'utilisateur lui-même** : elles montrent le Kanban tel qu'il le voit quand il surveille le travail. Elles complètent les captures prises automatiquement.

## Une capture du short (60 s)

| Fichier | Ce qu'on voit |
|---|---|
| `08-kanban-chaine-short.png` | Une autre chaîne, sur un **short de 60 secondes** : 27 tâches terminées, 2 en attente, 1 en cours (« Vérifier le script du short »). On y voit trois agents différents (doc, review, chore) et plusieurs modèles locaux — c'est la même machine qui enchaîne les rôles. |

## Ce qui n'est pas dans ce dossier

Six captures prises pendant les tests montraient aussi l'**arborescence des dossiers locaux** (noms de
dossiers de travail internes). Elles ont été retirées : elles n'apportent rien sur le fonctionnement
des agents et elles exposaient des chemins de travail qui ne regardent personne.
