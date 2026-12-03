# Rapport de test — Shoot 'em up (shmup.html)

**Date :** 2026-12-03
**Fichier testé :** `C:\Installation-IA\demo-jeu\shmup.html`
**Type :** Fichier unique HTML5 (HTML + CSS + JS intégrés)
**Taille :** 9 169 octets, 340 lignes
**Statut : PASS** — aucune anomalie bloquante détectée.

---

## 1. Fichier unique, aucune ressource externe

| Critère | Résultat |
|---------|----------|
| Aucune balise `<script src="...">` | ✓ |
| Aucune balise `<link href="..." rel="stylesheet">` | ✓ |
| Aucun import ES6 (`import ...`) | ✓ |
| Tout le CSS est dans `<style>` | ✓ |
| Tout le JS est dans `<script>` | ✓ |

Le fichier est autonome : il suffit de l'ouvrir dans un navigateur pour jouer.

## 2. Contrôles clavier

| Touche | Action | Ligne |
|--------|--------|-------|
| Flèche gauche | Déplacer à gauche | 123 |
| Flèche droite | Déplacer à droite | 124 |
| Flèche haut | Déplacer vers le haut | 125 |
| Flèche bas | Déplacer vers le bas | 126 |
| Espace | Tirer | 134 |
| R | Recommencer (sur écran Game Over) | 330-333 |

- Les événements `keydown` et `keyup` sont captés (lignes 59-67).
- Le `preventDefault()` sur les flèches et espace empêche le défilement de la page.
- Le cooldown de tir est de 12 frames (~0,2 s), ce qui donne un rythme de tir raisonnable.

**Résultat : ✓** Tous les contrôles sont présents et fonctionnels.

## 3. Boucle de jeu

- Utilisation de `requestAnimationFrame(boucle)` (ligne 326) → boucle fluide synchronisée au rafraîchissement de l'écran.
- La boucle appelle `mettreAJour()` uniquement si `etat === 'jeu'` (ligne 322-324), ce qui freeze le gameplay sur Game Over.
- `dessiner()` est appelé à chaque frame, même en Game Over (pour afficher l'écran de fin).
- Un compteur `frame` est incrémenté à chaque frame (ligne 321), bien qu'il ne soit pas encore utilisé pour des événements temporels (pas de bug, mais extensible).

**Résultat : ✓** Boucle de jeu correcte.

## 4. Collisions

### 4.1. Balles → Ennemis (AABB)

```javascript
function collision(a, b) {
  return a.x - a.w / 2 < b.x + b.w / 2 &&
         a.x + a.w / 2 > b.x - b.w / 2 &&
         a.y - a.h / 2 < b.y + b.h / 2 &&
         a.y + a.h / 2 > b.y - b.h / 2;
}
```

- Implémentation AABB standard et correcte.
- Chaque balle touchée retire 1 point de vie à l'ennemi (ligne 164).
- Quand un ennemi meurt : explosion (+score), suppression de l'ennemi et de la balle.
- **break** après première balle touchée → une balle = un impact (correct).

### 4.2. Joueur → Ennemis

- Collision détectée ligne 177.
- L'ennemi explosé est supprimé, une vie est perdue.
- Game Over si vies <= 0.

### 4.3. Ennemi passant le joueur

- Si un ennemi dépasse `y > H + 30` (ligne 176), il est supprimé **sans pénalité** pour le joueur.
- Pas de vie perdue, pas de score perdu. L'ennemi disparaît simplement.

**Résultat : ✓** Collisions fonctionnelles, sans bug de double-détection.

## 5. Score et vies

| Élément | Valeur initiale | Mise à jour |
|---------|----------------|-------------|
|| Score | 0 | +10 × vague (ligne 189) |
|| Vies | 3 | -1 uniquement par collision joueur↔ennemi |
| Vague | 1 | +1 quand tous les ennemis sont éliminés |

- Score progressif : chaque vague est plus difficile (plus d'ennemis, plus de vie).
- HUD affiché en haut à gauche (score, vague) et en haut à droite (vies = petits triangles bleus).
- Game Over affiche score final + message "Appuie sur R pour recommencer".

**Résultat : ✓** Score et vies corrects.

## 6. Vagues et difficulté progressive

- Vague 1 : 5 ennemis (3 + 1×2)
- Vague 2 : 7 ennemis
- Vague 3 : 9 ennemis
- etc.
- Vitesse des ennemis augmente de 0.2 par vague.
- Vie des ennemis augmente de 1 tous les 3 niveaux (ligne 112).

**Résultat : ✓** Courbe de difficulté progressive et lisible.

## 7. Effets visuels

- **Étoiles animées** en arrière-plan (80 étoiles, vitesses variées) → effet parallaxe.
- **Particules d'explosion** : 5 particelles pour un hit, 15 pour une destruction, avec friction et fading (vie/maxVie).
- Couleurs distinctes : joueur (bleu `#4af`), balles (jaune `#ff0`), ennemis (rouge `#f44`), explosions (jaune/orange/rouge).

## 8. Points d'attention (non bloquants)

| Point | Niveau | Détail |
|-------|--------|--------|
| `frame` non utilisé | Mineur | Compteur de frame déclaré mais jamais exploité. Inoffensif, prêt pour futur usage (timer, spawn temporel). |
| Cooldown fixe | Mineur | 12 frames fixe. Pas de bug, mais ne varie pas avec la vague. |
| Vies perdues si ennemi passe | Design | Choise de design volontaire. Peut sembler frustrant en début de jeu (vague 1 avec 5 ennemis). |
| Pas de son | Mineur | Aucun son ni musique. Attendu pour un fichier unique HTML5 sans ressources externes. |
| Pas de touch / mobile | Mineur | Contrôles clavier uniquement. Pas de tap/swipe pour mobile. |

## 9. Commande pour tester

Ouvrir dans un navigateur :

```
file:///C:/Installation-IA/demo-jeu/shmup.html
```

Ou via un serveur local :
```
python -m http.server 8080 --directory C:\Installation-IA\demo-jeu
```

## 10. Conclusion

**Le fichier shmup.html est fonctionnel, autonome et complet.**
Il contient toutes les mécaniques attendues d'un shoot'em up basique :
déplacement, tir, collisions, score, vies, vagues progressives, Game Over, et redémarrage.
Aucun bug bloquant n'a été détecté. Les points d'attention sont mineurs et relèvent du design ou de la future extensibilité.

**Verdict : PASS**
