# Protocole réutilisable : ajouter un modèle

À rejouer tel quel pour n'importe quel nouveau modèle GGUF. Chaque étape est mesurée, pas supposée.

## 1. Préparation
1. Fermer le navigateur (libère ~1,3 Go sur la carte la plus rapide).
2. `nvidia-smi` : vérifier la VRAM libre.
3. `llama-cli --list-devices` : vérifier que CUDA voit les deux cartes (sinon repli silencieux sur le CPU).

## 2. Choisir le modèle et la quantisation
1. Chercher sur Hugging Face via l'API, jamais un lien copié de mémoire :
   `https://huggingface.co/api/models?search=NOM&limit=30`
2. Lister les quantisations : `.../api/models/<id>?blobs=true`, filtrer les `.gguf`.
3. Règle : la quantisation choisie doit laisser des Go libres sur 24 Go **après** le KV cache.

## 3. Mesurer la référence
`llama-bench -m <fichier> -ngl 999 -p 512 -n 128 -r 3 -fa on` → noter pp512 et tg128.

## 4. Tracer les limites (dans cet ordre)
1. **Contexte pleine précision** : monter `-c` (8k → 32k → 40k…) jusqu'au premier échec.
2. **Compresser le KV** : `-ctk q8_0 -ctv q8_0`, puis `q4_0` si besoin.
3. **Déporter les experts en RAM** (modèles MoE) : `--n-cpu-moe N`, monter N jusqu'à ce que ça charge.
4. **Réduire le lot** en dernier recours : `-b 128 -ub 128`.

À chaque étape : mesurer la vitesse (API `/completion`, champ `timings`) et la VRAM (`nvidia-smi`).

## 5. Valider le rappel longue distance
Placer un détail au milieu d'un long texte, poser une question : le retrouve-t-il ?
Refaire le test à la taille de contexte cible.

## 6. Relier au profil Hermes
1. `hermes profile use <nom>` (ou `hermes -p <nom>`).
2. `hermes model` → « Custom endpoint » → `http://127.0.0.1:8080/v1` → chat_completions → clé arbitraire.
3. `hermes config set model.context_length <même valeur que -c>`.
4. Tester : `hermes -z "Réponds en une phrase : ..."`.
5. Ajouter l'entrée dans `scripts/config.ps1` (modèle, contexte, experts, lot, température).

## 7. Noter
Ajouter la ligne au tableau de `mesures/` et le contexte découvert.

## Rappels
- Les échecs viennent souvent des **tampons de calcul** (liés à `-b`), pas du contexte.
- `--load-mode none` est plus lent : à éviter.
- Modèle « raisonnement » : ajouter « Réponds directement, sans raisonnement » pour les tests.
- Un seul serveur, un seul modèle à la fois.
