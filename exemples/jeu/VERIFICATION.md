# Les jeux — vérification

Quatre jeux, chacun dans **un seul fichier HTML**, sans aucune ressource externe.
Vérifiés le 6 décembre 2026 en les chargeant réellement dans un navigateur.

| Jeu | Fichier | Taille | Rendu | Ressources externes |
|---|---|---|---|---|
| Shoot'em up | `shmup.html` | 13,7 Ko | ✅ | 0 |
| Plateformes | `jeu.html` | 8,1 Ko | ✅ | 0 |
| Pong | `pong.html` | 4,2 Ko | ✅ | 0 |
| Casse-briques | `casse-briques.html` | 8,5 Ko | ✅ | 0 |

## Comment les tester

Double-cliquer sur le fichier, ou ouvrir dans un navigateur :

```
file:///.../exemples/jeu/shmup.html
```

Aucun serveur n'est nécessaire : tout le code (HTML, CSS, JavaScript) est dans le fichier.

## Commandes

| Jeu | Touches |
|---|---|
| Shoot'em up | flèches pour se déplacer, `Espace` pour tirer, `R` pour recommencer |
| Plateformes | flèches pour se déplacer, `Espace` ou `↑` pour sauter, `R` pour recommencer |
| Pong | souris (ou flèches) pour la raquette ; premier à 5 points |
| Casse-briques | souris pour déplacer la raquette ; détruire toutes les briques |

## Ce que ces jeux démontrent

- **Le shoot'em up et le jeu de plateformes** ont été produits par la même chaîne d'agents, avec deux
  briefs différents : c'est la **reproductibilité** qui est démontrée, pas la performance graphique.
- **Pong et casse-briques** sont venus plus tard, produits et vérifiés par les agents de l'équipe
  « multimedia » — deux briefs courts, deux fichiers autonomes, sans intervention manuelle sur le code.

Aucun de ces jeux n'a été écrit à la main par l'auteur : ils sont le résultat des briefs confiés aux agents.

## Limites assumées

- Graphismes minimalistes (formes géométriques), aucun son.
- Pas de contrôle tactile : clavier ou souris uniquement.
- Ce sont des démonstrations de faisabilité, pas des jeux finis.

## Corrections du 6 décembre (signalées en jouant)

**Pong — la balle traversait la raquette.** Quand on avançait la raquette vers la balle (le « smash »),
la balle se retrouvait derrière la raquette et sortait du terrain : point perdu sans avoir touché.
Cause : la collision était testée **une seule fois par image**, avec une tolérance de 5 pixels. Une balle
rapide — ou une raquette qui avance — sautait par-dessus la zone de test.

Corrigé par :
- **8 sous-pas de physique par image** : la balle avance par petits incréments, donc elle ne peut plus sauter
  par-dessus la raquette ;
- collision **cercle / rectangle** (vraie distance, pas une tolérance) ;
- si la balle se trouve **à l'intérieur** de la raquette, elle est repoussée du bon côté puis renvoyée ;
- la raquette est un peu plus haute (70 px au lieu de 60), et le serve réinitialise proprement la trajectoire.

**Casse-briques — la balle était trop lente.** Vitesse de départ portée de 2,8 à **3,65 pixels par image**
(+30 %), accélération de 3 % à chaque brique, plafond à 9,5. Même correction de sous-pas pour la raquette :
la balle ne la traverse plus même à grande vitesse.

### Tests automatisés passés

| Test | Résultat |
|---|---|
| Pong : balle à 12 px/image vers la raquette | ✅ rebondit, aucun point perdu |
| Pong : raquette qui avance dans la balle | ✅ rebondit |
| Pong : balle déjà à l'intérieur de la raquette | ✅ repoussée et renvoyée |
| Pong : la balle reste dans le terrain | ✅ |
| Casse-briques : vitesse de départ | ✅ 3,65 px/image |
| Casse-briques : raquette avec balle rapide | ✅ rebondit |
| Casse-briques : accélération avec les briques | ✅ |
| Casse-briques : pas de traversée à 14 px/image | ✅ |

## Corrections du 6 décembre, faites par un agent local (Timon)

Les deux corrections suivantes ont été **écrites par un agent local** (modèle sur la machine, gratuit),
à partir de deux briefs précis — pas par moi. C'est aussi une démonstration : un agent local modifie
ses propres jeux, sans intervention manuelle sur le code.

### Pong — la balle traversait la raquette au smash

Le joueur signalait que, en avançant la raquette d'un coup sec, la balle passait à travers et le point
était perdu. Cause : la collision n'était testée qu'à la position **finale** de la raquette, alors que la
souris peut la faire sauter de plusieurs dizaines de pixels en une image.

Correctif : collision contre le rectangle **balayé** (position d'avant + position d'après), et la balle
repart **1,18 fois plus vite** quand le joueur pousse vers l'avant.

| Test | Résultat |
|---|---|
| Raquette qui saute de 195 px par-dessus la balle | ✅ rebondit |
| Balle à 12 px/image vers la raquette | ✅ rebondit |
| Smash | ✅ la balle repart de 5 à 7,1 px/image |

### Casse-briques — plus rapide, avec des variations

- Vitesse de départ : **4,2 px/image** (au lieu de 3,6), plafond 11.
- **Briques colorées** : violettes = la balle accélère (+25 %), cyan = elle ralentit (−20 %).
- **Bonus qui tombent** (15 % des briques cassées) : `V` = vitesse +30 %, `L` = raquette large 10 s,
  `+` = une vie de plus. Ils s'attrapent avec la raquette.
- Toujours aucun nom de projet dans le fichier, aucune ressource externe.

Les deux fichiers ont été vérifiés : ils se chargent dans un navigateur, et les tests du pong passent.
