# Timon — résultats des tests d'orchestration (02/12/2026)
> Tout ceci tourne sur un PC resté à la maison ; les agents ont été lancés et suivis depuis un téléphone
> ou un autre ordinateur, pas depuis la machine qui travaille.

> Dossier de preuves pour la candidature ASUS : ce que la chaîne d'agents **Timon** a réellement produit, avec l'orchestrateur, le Kanban et les agents spécialisés.

## 1. La méthode

1. Un **brief d'orchestration** est écrit : les tâches, les agents, les priorités, les dépendances et les livrables y sont explicites.
2. L'**orchestrateur** (`DeepKi`) lit le brief, crée les tâches sur le **Kanban** et **délègue** une mission à chacun des agents concernés.
3. Les agents **écrivent leurs fichiers**, un **vérificateur** contrôle, un **archiviste** range.
4. Les cartes de permission sont approuvées (ici automatiquement par le surveillant).

## 2. Test 1 — storyboard BD

**Demande :** produire le storyboard d'un épisode à partir d'un brief d'écriture (`brief-ecriture.md`).

| Tâche | Agent | Prio | État |
|---|---|---|---|
| Rédiger le storyboard | Ecriture | 1 | ✅ |
| Vérifier la structure | Correction | 2 | ✅ |
| Enregistrer dans `storyboard-final.md` | Ecriture | 2 | ✅ |
| Contrôle final | Sentinelle | 3 | ✅ |
| Archiver | Archiviste | 4 | ✅ |

**Durée :** environ 5 minutes, sans intervention humaine.
**Livrable :** `storyboard-final.md` — 2 planches, cases décrites, dialogues du brief respectés.
**Vérification :** rapport Sentinelle **PASS**, critère par critère (aucune introduction, format, chaque case du brief présente, pas de pensée intérieure, maximum 3 bulles par case).

## 3. Test 2 — deux versions, même histoire

**Demande :** raconter **la même histoire** de deux façons, une **sombre** (Scenariste) et une **drôle** (Creatif), avec des contraintes imposées :
- objets : **une montre cassée**, **un seau de zinc** ;
- lieux : **une gare de triage désaffectée**, **une serre abandonnée** ;
- personnage : **un enfant de 9 ans, sans prénom** (l'âge doit être dit, le prénom inventé est interdit) ;
- météo : **un orage qui approche**.

| Tâche | Agent | Prio | État |
|---|---|---|---|
| Écrire la version sombre | Scenariste | 1 | ✅ |
| Écrire la version drôle | Creatif | 1 | ✅ |
| Contrôler cadence et contraintes | Correction | 2 | ✅ |
| Contrôle final (prénom, objets, lieux) | Sentinelle | 3 | ✅ |
| Archiver | Archiviste | 4 | ✅ |

**Résultats :**
- les deux versions racontent **les mêmes événements dans le même ordre** ;
- **aucun prénom inventé** : « l'enfant de neuf ans » du début à la fin ;
- objets et lieux présents, montre bien **cassée** (lunette fendue, verre pulvérisé) ;
- longueurs : 276 mots (sombre) contre 323 (drôle), soit **+17 %** — sous la limite de 20 % ;
- **cadence analysée** par Correction : rythme haché et « compte à rebours » pour la version sombre, rythme de sketch avec running gag pour la version drôle ;
- verdict Sentinelle : **PASS**, avec une seule réserve (la version drôle dit « voies abandonnées » au lieu de « triage »).

## 3 bis. Test 3 — trois épisodes en chaîne

**Demande :** écrire **trois épisodes** d'une même histoire avec une chaîne de quatre agents :

1. **Ecriture** — premier jet des trois épisodes ;
2. **Sombre** — réécriture du passage du tunnel (épisode 2), plus tendu, sans changer les faits ;
3. **Finition** — réécriture soutenue des trois épisodes, travail de **cadence** et de **choix des mots** ;
4. **Correction** — vérification de la cohérence et de la cadence ;
5. **Sentinelle** — verdict final ;
6. **Archiviste** — archivage.

**Contraintes imposées :** une femme de **42 ans jamais nommée**, **un carnet à couverture de toile**, **une lampe à manivelle**, **un observatoire abandonné**, **un tunnel de service**, et **un signal régulier** présent dans les trois épisodes sans être expliqué.

**Résultat :**

| Contrainte | Vérifié dans la version finale |
|---|---|
| Femme de 42 ans, jamais nommée | ✅ |
| Carnet à couverture de toile | ✅ |
| Lampe à manivelle | ✅ |
| Observatoire abandonné | ✅ |
| Tunnel de service | ✅ (mention ajoutée après le contrôle) |
| Signal présent dans les 3 épisodes | ✅ 6 occurrences |
| Aucun prénom inventé | ✅ |

**Cadence :** le rapport de Correction mesure l'épisode 2 (phrases courtes, rythme haché, 37 phrases sous 30 mots) contre l'épisode 3 (phrases longues, 8 phrases au-dessus de 50 mots) — la bascule de rythme entre tension et calme est réelle et volontaire.

**Longueur :** 715 à 759 mots selon le comptage, dans la fourchette 750–1 050.
**Réserve :** les épisodes 1 et 3 sont un peu courts (230 et 213 mots) par rapport à la fourchette demandée.

Les fichiers sont dans `test-3-trois-episodes/` ; l'archive est dans `_OUTILS/test3/ (dossier local du projet)`.

## 4. Ce que ces tests prouvent

| Point | Résultat |
|---|---|
| L'orchestrateur répartit les tâches | ✅ 5 tâches par test, avec agent, priorité et dépendances |
| Les agents collaborent sans intervention | ✅ chaîne rédaction → contrôle → copie → vérification → archivage |
| Les contraintes explicites sont respectées | ✅ objets, lieux, âge sans prénom, météo, ordre des événements |
| La cadence peut être contrôlée | ✅ rapport détaillé par version |
| Les livrables sont exploitables | ✅ fichiers Markdown propres, sans introduction |

## 5. Les limites constatées

1. **L'orchestrateur ne planifie pas seul.** Sans brief d'orchestration détaillé, il dérive (il a inventé un projet lors d'un essai libre). C'est un **répartiteur**, pas un stratège.
2. **Les agents écrivent parfois dans le chat** au lieu du fichier ; un script de récupération (`recuperer-sortie.ps1`) corrige cela de façon déterministe.
3. **Le vocabulaire peut glisser** (« triage » → « voies abandonnées ») : le vérificateur le signale, mais ne corrige pas.
4. **Les permissions** restent une étape humaine ou automatisée ; rien n'est approuvé sans trace.

## 6. Comment reproduire

```powershell
# lancer l'orchestrateur sur un brief
timon spawn DeepKi "Lis tests\BRIEF-ORCHESTRATION-TEST2.md et exécute-le"

# approuver les cartes de permission pendant la session
powershell -ExecutionPolicy Bypass -File scripts locaux de surveillance -Minutes 45
```

Les briefs, les sorties et les rapports de vérification sont dans ce dossier.


