# Rapport de test statique — jeu.html

Fichier testé : `C:/Installation-IA/CONCOURS-ASUS/demo/demo-jeu/jeu.html`
Date du test : 3 décembre 2026

Ce rapport présente les résultats d'une analyse statique (lecture de code, absence d'exécution) du fichier `jeu.html`, fichier unique HTML/JS pour un jeu de plateformes.

## Résultats

| Critère | Résultat | Remarque |
|---------|----------|----------|
| **1. Fichier unique autonome** | ✅ Pass | Aucun `<script src=`, aucun `<link href=`, aucun CDN, aucune police externe. Tout est inclus inline dans le `<style>` et le `<script>`. |
| **2. Commandes présentes** | ✅ Pass | ← → (et A/D) pour déplacer (ligne 71-73). ↑ / Espace (et W) pour sauter (ligne 74). R pour recommencer (ligne 52). |
| **3. Physique** | ✅ Pass | Gravité définie à 1200 (ligne 28). Saut défini à -520 (ligne 28). Collision plateformes par rectangle (lignes 86-92). Collision pièces par rectangle-cercle (lignes 100-103). Collision drapeau par rectangle-rectangle (ligne 105). |
| **4. Objectif** | ✅ Pass | 3 pièces à ramasser (lignes 45, 102). Drapeau touchable (lignes 46, 105). Victoire conditionnée à `score >= 3` + touche du drapeau (ligne 105). |
| **5. Pas d'erreur de syntaxe** | ✅ Pass | Parenthèses et accolades équilibrées, virgules correctes, syntaxe ES6 valide (for...of, `**`, `includes()`). |
| **6. Code commenté en français** | ✅ Pass | Commentaires présents et en français : `// === CONFIGURATION ===` (ligne 24), `// === ÉTAT DU JEU ===` (ligne 32), `// === INITIALISATION ===` (ligne 37), `// === ENTRÉES CLAVIER ===` (ligne 49), `// === COLLISIONS ===` (ligne 57), `// === PHYSIQUE ===` (ligne 69), `// === COLLISIONS SPÉCIALES ===` (ligne 98), `// === RENDU ===` (ligne 108), `// === BOUCLE DE JEU ===` (ligne 159). |
| **7. Taille du fichier** | ✅ Pass | 8 258 octets (~8,1 Ko). Fichier léger et rapide à charger. |

## Conclusion

Le fichier `jeu.html` passe tous les 7 critères de vérification statique. C'est un fichier unique et autonome, de taille raisonnable (8 Ko), qui contient tout le nécessaire (HTML, CSS, JS) sans dépendances externes. Le code est structuré avec des sections clairement identifiées par des commentaires en français, la syntaxe JavaScript est correcte, les contrôles clavier sont complets, la physique est implémentée (gravité, saut, collisions), et l'objectif du jeu (ramasser 3 pièces puis toucher le drapeau) est bien conditionné. Aucun blocage détecté pour une exécution en navigateur.
