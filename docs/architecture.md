# Architecture

## Vue d'ensemble

```
┌────────────────────────── PC de bureau (Windows) ──────────────────────────┐
│                                                                            │
│  llama.cpp (llama-server) ── 127.0.0.1:8080 — un seul modèle à la fois      │
│     │  RTX 5080 16 Go                    RTX 3070 8 Go                     │
│     │  experts moe en RAM si besoin        (--n-cpu-moe)                    │
│     ▼                                                                      │
│  Hermes Agent ── 11 profils ── chacun un SOUL.md (rôle, ton, garde-fou)     │
│     │                                                                      │
│     ├── mémoire partagée (plugin hwiki) ── vault Obsidian local            │
│     │                                                                      │
│     ├── panneau web (port 9500) ── contrôler le serveur à distance          │
│     └── dashboard Hermes (port 9339)                                       │
│                                                                            │
│                    ▲ VPN privé (Tailscale) ▲                               │
└────────────────────┼─────────────────────────┼─────────────────────────────┘
                     │                         │
            MacBook (au travail)        iPhone (Wake-on-LAN)
```

## Pourquoi un seul serveur, un seul modèle

24 Go de VRAM sont déjà saturés par le plus gros modèle (Qwen3.6-35B à 256k de contexte).
Deux modèles ne peuvent donc pas tourner en même temps. Toute l'organisation en découle :

1. **Un profil = un modèle + un contexte.** `lancer-profil.ps1` démarre le serveur avec les bons réglages,
   synchronise `model.context_length` dans Hermes, ouvre la session, et arrête le serveur à la sortie.
2. **Un seul profil à la fois.** Changer de profil dans le panneau change le modèle pour tout le monde.
3. **Garde-fou de modèle.** Chaque `SOUL.md` impose, au début de chaque tâche, un `curl` sur `/v1/models` :
   si le modèle chargé n'est pas le sien, l'agent **s'arrête** et prévient. C'est la conséquence logique
   du point 2, et c'est ce qui empêche de travailler sur le mauvais modèle sans s'en rendre compte.

## Découpage

| Couche | Outil | Rôle |
|---|---|---|
| Inférence | llama.cpp (CUDA 13.5, b12815) | charge le GGUF sur 2 GPU, KV q8_0/q4_0, experts en RAM |
| Agent | Hermes Agent | sessions, outils, profils, dashboards |
| Mémoire | plugin hwiki + Obsidian | index local (fts5) du vault, écriture confinée à un dossier de mémoire |
| Contrôle | panneau-serveur.ps1 + control-serveur.ps1 | démarrer/arrêter le modèle à distance sans ouvrir de session |
| Accès distant | Tailscale + OpenSSH (clé ed25519) | accès privé depuis le MacBook |
| Reprise | reprendre-tout.ps1 + tâches Windows | relance après démarrage et après réveil de veille |
