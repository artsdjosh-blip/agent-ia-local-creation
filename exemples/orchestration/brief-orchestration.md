# BRIEF D'ORCHESTRATION — TEST N°3 : TROIS ÉPISODES EN CHAÎNE

> Objectif : vérifier que l'architecture d'écriture en chaîne tient sur **plusieurs épisodes** — premier jet, passage sombre, réécriture soutenue, correction, verdict.

## 1. L'univers imposé (inventé pour ce test)

Un observatoire astronomique abandonné, au sommet d'un plateau balayé par le vent. Un tunnel de service relie l'observatoire au village en contrebas. Depuis trois nuits, un signal régulier sort du télescope, alors que personne ne l'a allumé.

## 2. Les contraintes à respecter sur les TROIS épisodes

| Élément | Contrainte exacte |
|---|---|
| Personnage principal | **une femme de 42 ans** — son âge doit être dit une fois, et elle **ne doit jamais avoir de prénom** |
| Objet 1 | **un carnet à couverture de toile** (toile, pas cuir) |
| Objet 2 | **une lampe à manivelle** |
| Lieu 1 | **un observatoire abandonné** |
| Lieu 2 | **un tunnel de service** |
| Fil rouge | **le signal régulier** — il doit être présent dans les trois épisodes, sans être expliqué |
| Interdit | aucun prénom inventé, aucune explication du signal, aucun personnage supplémentaire nommé |

## 3. La chaîne d'écriture (l'architecture à tester)

| # | Tâche | Agent | Rôle dans la chaîne | Livrable |
|---|---|---|---|---|
| T1 | Écrire les trois épisodes (premier jet) | **Ecriture** | première écriture, 3 épisodes de 250 à 350 mots | `C:\Installation-IA\tests\ep1-3-brouillon.md` |
| T2 | Réécrire le passage du tunnel (épisode 2) | **Sombre** | rendre ce passage plus tendu, plus sombre, sans changer les faits | `C:\Installation-IA\tests\ep2-passage-sombre.md` |
| T3 | Réécrire les trois épisodes en version soutenue | **Finition** | intégrer le passage sombre, travailler la **cadence** et le **choix des mots**, fluidité entre épisodes | `C:\Installation-IA\tests\ep1-3-final.md` |
| T4 | Contrôler la cohérence et la cadence | **Correction** | vérifier les contraintes sur les 3 épisodes, la continuité, la cadence | `C:\Installation-IA\tests\rapport-ep1-3.md` |
| T5 | Contrôle final | **Sentinelle** | aucun prénom inventé, objets et lieux présents, signal présent partout | `C:\Installation-IA\tests\verdict-ep1-3.md` |
| T6 | Archiver | **Archiviste** | copie dans `_OUTILS/test3/ (dossier local du projet)` | — |

## 4. Ce que la chaîne doit démontrer

1. **Le premier jet** (Ecriture) pose l'histoire et les contraintes.
2. **Le passage sombre** (Sombre) intensifie un moment précis **sans trahir les faits**.
3. **La réécriture soutenue** (Finition) intègre ce passage et améliore la cadence : phrases courtes dans la tension, plus longues dans le calme, transitions fluides entre épisodes.
4. **La correction** (Correction) relève les écarts, les répétitions, les ruptures de rythme et de continuité.
5. **Le verdict** (Sentinelle) tranche : pass ou fail, avec preuve.

## 5. Règles

- L'orchestrateur **ne rédige rien** : il crée les tâches et délègue.
- Chaque agent écrit **uniquement** son fichier, sans introduction ni commentaire.
- La version finale doit faire **entre 750 et 1 050 mots** au total.
- Aucune référence à un univers existant.

