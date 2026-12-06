# Démonstration : l'agent travaille comme une rédaction
> Tout ceci tourne sur un PC resté à la maison ; les agents ont été lancés et suivis depuis un téléphone
> ou un autre ordinateur, pas depuis la machine qui travaille.

Cette démonstration utilise un **univers fictif inventé pour l'occasion** (une ville portuaire,
des personnages et leurs pouvoirs), sans aucun rapport avec un projet réel.
Elle montre le système complet en train de travailler, avec ses quatre profils.

## Le principe

Les 11 profils ne sont pas des assistants différents lancés au hasard : c'est **une rédaction**.
Le créatif structure, le sombre écrit, la finition affine, le correcteur contrôle. Chacun a son rôle,
son modèle et son contexte, et le **garde-fou de modèle** empêche de travailler sur le mauvais modèle.

## Le résultat obtenu, en vrai

| Étape | Profil | Ce qui s'est passé |
|---|---|---|
| Plan | `creatif` (Gemma 26B) | 2 structures proposées pour 10 épisodes et 3 intrigues |
| Écriture | `sombre` (Mistral 24B) | 10 épisodes, ton sombre |
| Style | `finition` (Gemma 31B) | Texte resserré, style plus tendu |
| Contrôle | `correction` (Qwen3.6-35B, 256k) | **22 problèmes trouvés** : 7 bloquants, 6 dépassements de pouvoir, 1 règle du monde enfreinte, 9 points à trancher |
| Décisions | (auteur) | 9 décisions écrites, qui deviennent la règle |
| Réécriture | `ecriture` | Version 2 |
| Contrôle | `correction` | **2 problèmes restants** (le correcteur a aussi repéré son propre oubli) |
| Réécriture | `ecriture` | Version 3 |
| Contrôle | `correction` | **1 oubli mineur**, corrigé à la main |
| Chansons | `musique` (Gemma 26B) | Une chanson blues-rap pour l'épisode 3 |

**22 → 2 → 1.** C'est la preuve concrète que l'outil sert à reproduire un vrai travail d'édition :
personne ne lit 10 épisodes à la main en repérant à coup sûr un pouvoir utilisé un épisode trop tôt.

## Les fichiers

- `consigne.md` — l'univers fictif, les personnages, les intrigues, les erreurs volontaires glissées.
- `rapport-correction.md` — le rapport complet du correcteur sur la version 1.
- `decisions-auteur.md` — les choix figés pour la version 2 (ce qui doit changer, ce qui reste).
- `histoire-v3.md` — la version finale, validée par un dernier contrôle.

Le correcteur relit la version 3 comme « conforme » sur 9 règles sur 9, avec un seul oubli de
mention corrigé : la montée des eaux, épisode par épisode.

## Pourquoi c'est utile au-delà du roman

La même mécanique sert pour tout texte long : une documentation, un livre blanc, un scénario.
Ce qui compte n'est pas le modèle choisi, mais la **boucle** : écrire, contrôler, corriger, contrôler de nouveau.
