# Pourquoi 32 Go sur une seule carte

## Ce que le matériel actuel fait déjà

Avec 24 Go (5080 16 + 3070 8), un modèle 35B quantisé Q4 tient en mémoire, et on peut même pousser le
contexte à 256k. C'est **mesuré** (voir `mesures/`) et ça fonctionne.

Le coût est ailleurs, et il est bien réel :

| Contexte | Configuration actuelle | Ce qu'on sacrifie |
|---|---|---|
| 128k | q8_0 + 4 couches d'experts en RAM | 95 tok/s |
| 256k | q8_0 + 26 couches en RAM, lot réduit | **33 tok/s** — et toute la VRAM partie en contexte |

## Ce que 32 Go débloquent

- 256k de contexte **sans déporter d'experts en RAM** : le modèle reste entièrement sur la carte,
  on ne paie plus le prix de la RAM système (plus lente) pour le contexte.
- **Deux cartes, deux usages simultanés** : 5080 qui fait tourner l'agent, R9700 pour les rendus Blender,
  ou l'inverse. Aujourd'hui, un rendu Blender qui monopolise la 5080 laisse l'agent sans carte suffisante.
- Un modèle plus gros ou moins quantisé (Q5/Q6, ou 40-70B) devient envisageable.

## Ce qui ne change pas

L'alimentation 1000 W suffit déjà (5080 + R9700 + CPU ≈ 910 W estimés). Le boîtier a deux emplacements.
Aucun autre achat nécessaire.

## Honnêteté

Les chiffres 256k / 33 tok/s sont mesurés sur 24 Go. Les gains de la R9700 sont **attendus**,
pas encore mesurés : ils viennent de la VRAM supplémentaire, pas d'un changement d'architecture.
