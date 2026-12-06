# Mesures : jusqu'où on peut pousser le contexte — Qwen3.6-35B-A3B Q4_K_M

Matériel : RTX 5080 16 Go + RTX 3070 8 Go = **24 Go de VRAM**, 64 Go de RAM.
Build llama.cpp b12815 (CUDA 13.5). Modèle Qwen3.6-35B-A3B Q4_K_M (20,74 GiB).
Toutes les mesures sont faites sur le PC réel, serveur arrêté pour llama-bench.

## Commande de référence (reproductible)

```
llama-bench -m Qwen3.6-35B-A3B-Q4_K_M.gguf -ngl 999 -p 512 -n 128 -r 3 -fa on
```

Résultat à 8k de contexte : pp512 = 6 230 tok/s · tg128 = **153,13 tok/s**.

## Tableau des limites

| Contexte | Cache KV | Experts en RAM (`--n-cpu-moe`) | Lot (`-b`) | Vitesse | VRAM |
|---|---|---|---|---|---|
| 8k | pleine | 0 | 512 | 153,1 tok/s | 21,4 Go |
| 32k | pleine | 0 | 512 | 142,4 tok/s | 21,5 Go |
| 40k | pleine | 0 | 512 | échec | — |
| 48k | pleine | 0 | 512 | échec | — |
| 64k | pleine | 0 | 512 | échec | — |
| 40k | q8_0 | 0 | 512 | 118,4 tok/s | 22,0 Go |
| 64k | q8_0 | 0 | 512 | 148,6 tok/s | 22,5 Go |
| 96k | q8_0 | 0 | 512 | échec | — |
| 96k | q4_0 | 0 | 512 | échec | — |
| 96k | q8_0 | 2 | 512 | 122,8 tok/s | 21,2 Go |
| 128k | q8_0 | 4 | 512 | 94,7 tok/s | 21,3 Go |
| 256k | q8_0 | 26 | 128 | 32,9 tok/s | 12,7 Go |
| 256k | q4_0 | 16 | 512 | 57,6 tok/s | 16,4 Go |

## Test de rappel longue distance (« l'aiguille »)

Un détail (« FICHE REPERE ») est placé **au milieu** d'un long texte de remplissage, puis une question est posée.
Résultat : détail **retrouvé à 99 050 tokens (début) et à 231 041 tokens (milieu)**, en q4_0 comme en q8_0.

**Cache de prompt** : charger 231k tokens prend ~12 min la première fois ; ensuite chaque question
sur le même contexte répond en **~1,4 s**.

## Enseignements

- Les échecs viennent souvent des **tampons de calcul** (825 Mo fixes liés à `-b`), pas du contexte :
  réduire le lot (`-b 128`) débloque des configurations qui échouent autrement.
- `--n-cpu-moe N` : chaque couche d'experts déportée en RAM libère ~0,85 Go de VRAM.
- `--load-mode none` est plus lent ici (82 vs 123 tok/s) : à éviter.
- Le contexte est partagé entre prompt et réponse : `-c 262144` donne ~262k utilisables au total.
- Probing honnête : à 24 Go, le 256k s'obtient **au prix de la vitesse** (33 tok/s). Une carte avec plus
  de mémoire vidéo changerait l'équation — je le documente comme une limite, pas comme une promesse.

## Pièges

- Un build CUDA ancien fait retomber le modèle sur le CPU **en silence** → vérifier `llama-cli --list-devices`.
- Le modèle « raisonne » : sans consigne explicite, il peut consommer toute la limite de tokens avant de répondre.
- Un navigateur ouvert (Brave) consomme ~1,3 Go sur la 5080 : à fermer avant un gros contexte.

