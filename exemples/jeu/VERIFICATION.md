# Les jeux — vérification

Quatre jeux, chacun dans **un seul fichier HTML**, sans aucune ressource externe.
Vérifiés le 6 décembre 2026 en les chargeant réellement dans un navigateur.

| Jeu | Fichier | Taille | Rendu | Ressources externes |
|---|---|---|---|---|
| Shoot'em up | `shmup.html` | 13,7 Ko | ✅ | 0 |
| Plateformes | `jeu.html` | 8,1 Ko | ✅ | 0 |
| Pong | `pong.html` | 3,1 Ko | ✅ | 0 |
| Casse-briques | `casse-briques.html` | 3,6 Ko | ✅ | 0 |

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

