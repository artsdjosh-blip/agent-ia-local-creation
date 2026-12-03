# Accès distant et reprise après veille

Tout passe par un réseau privé (Tailscale), rien n'est exposé sur Internet.
Ce document décrit la méthode ; il ne contient ni adresse, ni clé, ni identifiant.

## Principe

- Sur le PC : Tailscale connecté, serveur llama.cpp sur `127.0.0.1:8080` (jamais sur toutes les interfaces).
- Le panneau (9500) et le dashboard Hermes (9339) écoutent sur le PC ; on y accède depuis le MacBook
  via l'adresse Tailscale du PC.
- SSH (port non standard, car le 22 est réservé par Windows) : **clé ed25519 uniquement**, aucune authentification par mot de passe. Le port n'est ouvert qu'au réseau Tailscale (`100.64.0.0/10`).
- Wake-on-LAN : le PC se réveille depuis l'iPhone.

## Reprise automatique

- Tâche planifiée **à la connexion** (droits admin) → `reprendre-tout.ps1` : serveur + dashboard + panneau.
- Tâche planifiée **au réveil de veille** (événement Kernel-Power 107) → même script.
- `reprendre-tout.ps1` peut aussi être lancé à la main en une commande.

## Code d'accès du panneau

Le panneau refuse de démarrer sans la variable d'environnement `PANNEAU_CODE`.
Elle se définit à la main avant le lancement, ou dans une tâche planifiée qui la pose elle-même.
Ne jamais écrire le code dans un fichier suivi par git.
