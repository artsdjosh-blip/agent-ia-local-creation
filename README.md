# Un agent IA local pour l'aide à la création : écriture, jeu vidéo, musique…

> « Tu veux une équipe de bénévoles pour écrire ton lore. Moi aussi. Ne bouge pas, j'ai la solution. »

## Tester en 30 secondes

**Démo téléchargeable** : [`demo/agent-ia-local-demo.zip`](demo/agent-ia-local-demo.zip) (24 Ko)
— quatre jeux HTML autonomes, jouables hors ligne en double-cliquant, plus la démonstration de
correction d'un texte en trois passes. Aucune installation, aucun compte.

*Ou depuis la page « Releases » du dépôt (version `v1.0-demo`).*

Un assistant qui travaille **100 % sur mon PC**, sans cloud, pour **l'aide à la création** :
**l'aide à la rédaction**, **la fabrication de jeux vidéo**, **la musique** — et, à terme, le reste de
l'écosystème : bande dessinée, jeu de société, dessins animés.
Ce dépôt contient le fonctionnement réel : scripts, identités des agents, mesures, et les leçons
apprises en le construisant. Rien n'est inventé : tout ce qui est écrit ici a été exécuté sur la machine.

> Créateur solo, débutant en tout. Ce n'est pas un projet d'entreprise — c'est un agent que j'utilise
> tous les jours, avec ses limites mesurées.

## Pourquoi ce projet

L'idée d'une longue histoire à raconter existe depuis très longtemps. Pendant des années, elle n'a vécu
que dans ma tête : je la modifiais sans cesse, je la faisais évoluer. J'ai essayé de l'écrire plusieurs
fois — et j'ai jeté mes textes, parce que je les croyais irréalisables seul : une histoire de cette
taille demande des dessins, des voix, de la musique, un jeu, du temps, et je n'avais ni budget ni équipe.

Des années plus tard, j'ai investi mes économies dans un PC pour construire l'environnement qui me
permette enfin de la réaliser. Pas de budget pour des outils payants : la seule voie était le **local**,
avec des modèles qui tournent sur ma propre machine et rien qui parte sur des serveurs.

J'ai commencé avec Hermes, enchaîné les péripéties, appris le système brique par brique. Puis j'ai
découvert **Timon**, qui a rendu l'ensemble agréable à piloter — et j'ai redéveloppé le projet pour
montrer l'évolution, erreurs comprises. Ce dépôt, c'est cet écosystème, tel qu'il fonctionne aujourd'hui.

Mon but n'est pas de le garder pour moi : quand il sera stable, je veux **le mettre à disposition
gratuitement**, pour que d'autres puissent reprendre l'assemblage et ne pas repartir de zéro.


## Trois usages, une seule machine

| Usage | Ce que l'agent fait | Ce qui existe déjà |
|---|---|---|
| **Aide à la rédaction** | premiers jets, réécritures, contrôle de cohérence sur de très longs textes, correction de continuité | 10 épisodes écrits et corrigés en trois passes (22 → 2 → 1 problème) |
| **Jeu vidéo** | prototypes jouables, règles, équilibrage, scripts de gameplay | **quatre jeux complets**, un fichier HTML chacun : un **shoot'em up** (13,7 Ko) et un jeu de plateformes (8,1 Ko) produits par la même chaîne d'agents avec deux briefs différents — c'est la **reproductibilité** qui est démontrée — plus un **pong** (4,2 Ko) et un **casse-briques** (8,5 Ko) produits et corrigés par les agents locaux |
| **Musique** | thèmes, structure d'album, textes de chansons, conduite d'un morceau | la **fiche de rôle est écrite** ; **aucun morceau produit à ce jour** — je ne le présente pas comme réalisé |

Le point commun : dans les trois cas, il faut **lire beaucoup de texte et s'en souvenir**. C'est exactement
ce qu'un modèle local avec un très long contexte sait faire — et ce qui justifie le matériel décrit plus bas.

> Le profil « YouTube » existe encore parmi les 11 profils, et je garde la préparation de vidéos comme
> usage possible de l'agent — mais **je ne publie aucune vidéo de démonstration**. Rien de ce dépôt n'est
> présenté comme filmé : les preuves sont des fichiers, des captures et des mesures.

## Le problème

Une cohérence de lore sur plusieurs saisons demande de relire de très longs textes. Il faut aussi
suivre plusieurs intrigues de front, et les pouvoirs que les personnages acquièrent au fil des épisodes,
au bon moment et dans le bon ordre : un pouvoir utilisé trop tôt ou un objet qui réapparaît après avoir
été perdu casse l'histoire pour un lecteur attentif.

Le vrai coût n'est pas d'écrire une scène : c'est de **modifier l'existant**. Ajouter un lieu, changer
un événement passé, c'est retrouver toutes les scènes qui le mentionnent, vérifier ce que la modification
casse, réécrire les passages concernés, puis **refaire les liens entre eux**. À la main, sur des dizaines
d'épisodes, c'est des semaines — et c'est pour cette raison que j'ai abandonné mes textes plus jeune.

Un assistant en ligne coûte cher, ne connaît pas mon univers, et envoie mes écrits sur des serveurs.
Un modèle local résout ces trois points — à condition de lui donner **assez de contexte**.
La vraie question n'est donc pas « quel modèle ? » mais **« combien de tokens peut-il lire d'un coup,
et à quelle vitesse ? »**. Tout le reste en découle.

## Ce qui tourne aujourd'hui

| Brique | Réalisation |
|---|---|
| Inférence | llama.cpp (CUDA 13.5) en **mode routeur multi-modèles** (le mode routeur est une fonction de llama.cpp ; les réglages par profil sont de mon travail), un Qwen3.6-35B MoE quantisé Q4 sur 24 Go de VRAM (2 cartes) |
| Agents | Hermes Agent, **11 profils** (code, écriture, lore, correction, musique, Blender…), chacun avec son `SOUL.md` |
| **Pilotage** | **Timon**, l'atelier d'agents graphique : Kanban, missions, rôles, modèles par agent — voir la section dédiée plus bas |
| Mémoire | plugin hwiki sur un vault Obsidian local : recherche, sans recharger tout le lore |
| Contrôle | panneau web : démarrer/arrêter/changer de modèle à distance, sans ouvrir de session |
| Accès distant | Tailscale + SSH par clé + réveil du PC (Wake-on-LAN) depuis l'iPhone |
| Reprise | les services se relancent seuls après démarrage et après réveil de veille |

## Les mesures (le cœur du sujet)

Voici pourquoi ce système a un intérêt, et où il coince. Plus les mesures détaillées dans `mesures/`.

| Contexte | Réglage | Vitesse | VRAM |
|---|---|---|---|
| 8k | plein, sur la carte | 153 tok/s | 21,4 Go |
| 64k | cache KV q8_0 | 148 tok/s | 22,5 Go |
| 128k | + 4 couches d'experts en RAM | 95 tok/s | 21,3 Go |
| 256k | + 26 couches en RAM, petit lot | **33 tok/s** | 12,7 Go |

**Test de rappel** : un détail placé au milieu d'un texte est retrouvé jusqu'à **231 041 tokens**.
Cache de prompt : lire 231k tokens prend ~12 min la première fois, puis chaque question répond en **~1,4 s**.

**Enseignement** : à 24 Go, le contexte maximal est **possible mais lent** — on paie la RAM système.
C'est la limite réelle de mon matériel actuel : plus de VRAM permettrait de garder le modèle entièrement sur une carte, sans déporter d'experts en RAM.

## Les idées qui font la différence

**Le garde-fou de modèle.** Un seul serveur tourne à la fois, donc un seul modèle pour tous les profils.
Le risque réel : travailler sur le mauvais modèle sans s'en apercevoir. Chaque `SOUL.md` impose un
`curl` sur `/v1/models` au début de chaque tâche : l'agent compare le fichier chargé à son modèle attendu,
et **s'arrête** s'il ne correspond pas. Une contrainte matérielle transformée en règle de sécurité.

**Une identité par rôle, pas un prompt fourre-tout.** 11 fiches `SOUL.md` (rôles, ton, interdits propres à
chaque métier, procédure quand l'agent n'est pas sûr). Les mêmes modèles servent des tâches très différentes,
avec des règles claires pour chacune.

**La mémoire partagée.** Un plugin d'indexation (hwiki) permet à plusieurs profils de chercher dans le même
vault Obsidian, avec une écriture confinée à un dossier de mémoire par profil : l'un ne salit pas le canon de l'autre.

## Démonstration : une boucle de travail réelle

Sur un univers fictif, les profils ont écrit 10 épisodes (créatif → sombre → finition). Le correcteur a trouvé
**22 problèmes**, dont 7 bloquants : un fil narratif coupé deux épisodes trop tôt, des pouvoirs utilisés avant
d'être acquis, la règle « une fois par saison » enfreinte. Après ses corrections, au second passage il en trouvait **2**,
puis **1** oubli mineur. C'est le travail d'un réviseur, exécuté par l'agent en quelques minutes.
Tout est dans `exemples/demo/`.

## À propos des profils `sombre` et `creatif`

Le projet est une fiction adulte (horreur, tension psychologique). Les modèles généralistes refusent ou
tiennent à distance certains registres, ce qui coupe l'écriture. Le profil `sombre` utilise donc un modèle
« abliterated » (refus retirés), **strictement pour la fiction**. Le `SOUL.md` de ce profil garde des
interdits explicites : pas de contenu sexuel impliquant des mineurs, pas de méthode réelle de nuisance
applicable hors fiction. Un modèle non filtré ne sert à rien sans un cadre ; le cadre, ici, c'est la fiche de rôle.

## Les limites du matériel actuel

La RTX 5080 (16 Go) est prise pendant les rendus Blender. Avec 24 Go au total, le modèle 35B tient,
mais le très long contexte oblige à déporter des couches d'experts en mémoire système — ce qui coûte
de la vitesse (33 tok/s à 256k contre 153 à 8k).

C'est une limite honnête, pas une fatalité : elle dit simplement qu'avec plus de mémoire vidéo, le modèle
tiendrait entièrement sur une carte et la seconde resterait libre pour le rendu. Je documente la mesure,
je n'invente pas le gain.

## Le pilotage : Timon

Toute la partie « agents » a longtemps été pilotée au terminal, profil par profil. Depuis que j'utilise
**[Timon](https://timon-ai.com/)**, c'est une **application graphique** qui orchestre tout :

- un **Kanban** où l'orchestrateur découpe un brief en tâches, avec agent, priorité et dépendances ;
- des **agents** qu'on voit travailler (qui réfléchit, depuis combien de temps, sur quelle tâche) ;
- un **modèle par rôle** (un écrivain, un relecteur, un codeur — chacun avec son modèle) ;
- l'**historique des missions** et les **rapports de vérification** ;
- et surtout : c'est **accessible depuis mon MacBook**, sans tunnel SSH ni terminal.

Ce que ça change concrètement : avant, je lançais un profil à la main et je devais surveiller le terminal ;
maintenant je regarde un tableau, je vois ce qui bloque, et je peux intervenir d'un clic. La même machine,
mais un poste de travail au lieu d'un clavier.

Timon est open source (AGPL-3.0) : <https://github.com/ai-timon/timon> — créé par **Romain Galvez**.
Le mérite de cette interface lui revient entièrement ; ce dépôt ne fait que raconter comment je l'utilise.

## Contenu du dépôt

```
README.md
mesures/      mesures de contexte, vitesse, VRAM, rappel longue distance
profils/      les 11 fiches SOUL.md (identités d'agents)
scripts/      lancement, contrôle, profils, panneau (PowerShell)
  config.ps1      chemins + réglages par profil (tout est paramétré)
  souls/          copies des fiches prêtes à installer
panneau/      images de fond et musique du panneau (crédits plus bas)
exemples/     les démonstrations : texte corrigé en trois passes, quatre jeux jouables,
              briefs d'orchestration et rapports de vérification, captures d'écran du Kanban
docs/         architecture, protocole pour un nouveau modèle, accès distant, mes mots pour l'expliquer
```

## Réutiliser

1. Installer llama.cpp (build CUDA compatible avec la carte) et Hermes Agent.
2. Télécharger un modèle GGUF (voir `docs/protocole-nouveau-modele.md` pour le choix).
3. Adapter `scripts/config.ps1` (chemins, modèles). Aucun secret n'y figure.
4. `scripts/creer-profils.ps1` puis `scripts/installer-souls.ps1`, puis `scripts/lancer-profil.ps1 -Profil <nom>`.

## La maison qui travaille pendant que je suis ailleurs

Le PC reste **à la maison**. Il tourne, il charge le modèle, il exécute les agents, il garde mes fichiers.
Moi, je ne suis pas devant : je pilote depuis **le téléphone, un autre ordinateur, ou le MacBook**.

Concrètement, ce que j'utilise :

- **Depuis un smartphone, dans un parc ou en pause au travail** : le panneau web (page servie par
  PowerShell) démarre, arrête ou met en veille le serveur, et change de modèle — sans ouvrir de session.
- **Depuis un autre PC ou un MacBook** : le dashboard et la console des agents, pour lire l'avancement,
  lancer une tâche ou corriger un brief.
- **Depuis n'importe où** : tout passe par un réseau privé (Tailscale), rien n'est exposé sur Internet.
  Pas de port ouvert sur la box, pas de service public.

Ce que ça change : une idée qui me vient en dehors de chez moi ne se perd pas jusqu'au soir. J'ouvre
le téléphone, je lance la tâche, et le PC travaille pendant que je fais autre chose. Le soir, je relis.

Le détail (ports, clés, reprise après veille) est dans `docs/acces-distant.md`. Le panneau
(`scripts/panneau-serveur.ps1`) ne contient **aucun code d'accès** : il le lit depuis `PANNEAU_CODE`
ou un fichier local ignoré par git, et garde la session par cookie.

Les médias (`panneau/`) viennent d'ailleurs que de l'IA :

- `cyberpunk-fond-portrait.jpg` et `cyberpunk-fond-paysage.jpg` : images générées par IA, utilisées
  uniquement comme décor du panneau (aucun lien avec le projet lui-même).
- `melodigne-cheat-code-310003.mp3` : musique d'ambiance Pixabay (licence Pixabay, utilisation libre).


## Ce qui reste à prouver (et que je ne prétends pas)

Un dossier honnête dit aussi ce qu'il ne sait pas encore. Voici ce qui est **affirmé sans preuve dans ce dépôt** :

| Affirmation | Statut |
|---|---|
| Le gain d'une carte avec plus de mémoire | **attendu, pas mesuré** — je n'ai pas la carte |
| Réveil du PC par Wake-on-LAN | décrit, pas capturé ici |
| Indexation de la mémoire hwiki | utilisée au quotidien, mais sa configuration n'est pas dans ce dépôt |
| Le garde-fou de modèle | c'est une **consigne** dans les fiches de rôle, pas un mécanisme de code |
| « sans intervention humaine » | vrai, mais prouvé par des captures et des rapports d'agents, pas par un enregistrement continu indépendant |
| L'orchestrateur | fiable sur les briefs courts (4 tâches), instable sur les longs (6 tâches) — documenté dans ce dépôt |

Je préfère un dépôt qui dit ce qu'il ne sait pas encore qu'un dépôt qui promet tout.

## Sur les épaules de quels outils

Rien n'est fait maison côté inférence : tout le mérite revient aux projets libres qui rendent cela possible.

- **llama.cpp** — le moteur d'inférence local, avec son mode routeur multi-modèles :
  <https://github.com/ggml-org/llama.cpp>
- **[Timon](https://timon-ai.com/)** — l'atelier d'agents graphique (Kanban, missions, rôles, modèles) :
  <https://github.com/ai-timon/timon> — créé par **Romain Galvez**.
- **Hermes Agent** — le harnais d'agents, les profils et les `SOUL.md` : voir la documentation du projet.
- **Obsidian** — le vault local qui sert de mémoire partagée.
- **Tailscale** — l'accès distant privé entre le PC, le MacBook et l'iPhone.

Les chiffres de ce dépôt sont mes propres mesures, sur mon propre matériel, avec ces outils.

## Les preuves, dans le dépôt

- `exemples/jeu/` — **quatre jeux complets**, un fichier chacun, jouables hors ligne (`VERIFICATION.md` donne les tests)
- `exemples/captures/` — le Kanban en pleine orchestration (captures d'écran)
- `exemples/orchestration/` — les briefs et les rapports des trois tests d'agents
- `exemples/demo/` — 10 épisodes corrigés en trois passes (22 → 2 → 1 problème)
- `mesures/` — les mesures de contexte et de vitesse, avec les commandes

## Ce que ce dépôt n'a pas

Aucune clé, aucun mot de passe, aucune adresse IP, aucune adresse de machine, aucun contenu du lore,
aucune donnée personnelle. Les chemins sont des variables. Le panneau lit son code d'accès depuis
une variable d'environnement, jamais depuis le dépôt.














