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
- **Deux cartes, deux usages simultanés** : une carte fait tourner l'agent, l'autre les rendus Blender.
  Aujourd'hui, un rendu Blender qui monopolise la 5080 laisse l'agent sans carte suffisante.
- Un modèle plus gros ou moins quantisé (Q5/Q6, ou 40-70B) devient envisageable.

## Ce qui ne change pas

L'alimentation 1000 W suffit déjà (5080 + R9700 + CPU ≈ 910 W estimés). Le boîtier a deux emplacements.
Aucun autre achat nécessaire.

## Honnêteté

Les chiffres 256k / 33 tok/s sont mesurés sur 24 Go. Les gains de la R9700 sont **attendus**,
pas encore mesurés : ils viennent de la VRAM supplémentaire, pas d'un changement d'architecture.

## La question qu'on m'a posée : AMD, est-ce que ça marche ?

On m'a dit : « cette carte est AMD, elle ne prend pas les choses en charge comme NVIDIA ; ce sera difficile de faire tourner des modèles dessus avec ton environnement ».

C'était vrai il y a deux ans. Ce n'est plus exact, et il faut le dire précisément :

- **ROCm supporte officiellement la R9700 sous Windows.** Elle figure dans les prérequis de ROCm 7.2 (architecture RDNA4, cible `gfx1201`), et AMD a publié un pilote ROCm dédié pour les Radeon RX 9000 et la R9700.
- **Des mesures publiques existent** : environ 39,5 tok/s sur un 27B en Q4 avec 131k de contexte sur R9700 via ROCm + WSL2, et des comparaisons en natif Windows (Vulkan / HIP).
- **llama.cpp fonctionne sur AMD** via le backend Vulkan (tous GPU) ou un build HIP/ROCm (plus rapide sur Radeon). Le mode routeur multi-modèles utilisé ici est indépendant du constructeur.

Ce qui reste vrai, et que j'assume :

1. **C'est moins « clé en main » que CUDA.** Il faut un pilote AMD spécifique et une installation ROCm séparée ; NVIDIA fonctionne dès le premier jour.
2. **Le Vulkan est généralement plus lent** que CUDA/HIP.
3. **Un serveur multi-GPU hétérogène (5080 + R9700) n'est pas une somme de VRAM.** Deux backends différents ne se cumulent pas comme deux cartes NVIDIA : soit on utilise Vulkan pour les deux (un seul backend, plus lent), soit on fait tourner **deux serveurs séparés**.
4. **La stratégie réaliste** : la R9700 **seule** porte le modèle 35B et le long contexte pendant que la 5080 travaille sur Blender. Pas « 48 Go pour un seul modèle ».

## L'architecture que je vise : trois rôles, pas une réserve de mémoire

- **R9700 32 Go** : inférence locale (modèle 35B, contexte long, agents) ;
- **RTX 5080 16 Go** : rendus Blender et travail graphique ;
- **RTX 3070 8 Go** : écran, secours, petits modèles.

## Ce qui serait mesuré si la carte était disponible

1. Chargement du 35B Q4 sur la R9700 seule, contexte 128k puis 256k : VRAM utilisée, tok/s.
2. Comparaison directe avec la configuration actuelle (2 cartes NVIDIA) sur les mêmes prompts.
3. Test du routeur en Vulkan avec les deux cartes, pour mesurer le coût réel du backend commun.
4. Stabilité sur une session longue (reprise après veille, rechargement de modèle).

Tant que ces mesures n'existent pas, ce document décrit **une intention argumentée**, pas un résultat.
