# Cree les profils Hermes du projet et les relie au serveur llama.cpp local.
# Le profil "code" sert de modele : il contient deja la configuration custom (127.0.0.1:8080/v1).
# Le contexte reel est fixe au lancement par lancer-profil.ps1 ; ici on met une valeur par defaut.
# Ne touche pas au profil "default".

$contexte = 65536

$profils = @(
    @{ n = 'code';       d = "Programmation du jeu video : architecture, code, debogage, outils." }
    @{ n = 'plateau';    d = "Conception du jeu de societe : regles, equilibrage, materiel, parties de test. Aucune programmation." }
    @{ n = 'musique';    d = "Adaptation des episodes en paroles blues-rap : poetiser le recit, rimes et structure." }
    @{ n = 'youtube';    d = "Veille sur les tendances, dialogues et plans de montage, structure des videos." }
    @{ n = 'ecriture';   d = "Redaction des episodes, dialogues et scenes en francais." }
    @{ n = 'sombre';     d = "Ecriture de scenes sombres : horreur, tension psychologique. Registre adulte." }
    @{ n = 'creatif';    d = "Generateur d'idees farfelues et de pistes inattendues." }
    @{ n = 'correction'; d = "Relecture de coherence sur de tres longs textes. Signale, ne reecrit pas." }
    @{ n = 'blender';    d = "Accompagnement Blender : personnages et decors 3D, modelisation, rendu." }
    @{ n = 'lore';       d = "Coherence de l'univers et des fiches : personnages, lieux, regles, chronologie." }
    @{ n = 'finition';   d = "Polissage stylistique du texte sans changer le fond." }
)

Write-Host "Creation des profils (clone de 'code')..." -ForegroundColor Cyan

foreach ($p in $profils) {
    Write-Host ""
    Write-Host "--- $($p.n) ---" -ForegroundColor Yellow
    hermes profile create $p.n --clone-from code --description $p.d 2>$null
    hermes -p $p.n profile describe --text $p.d 2>$null
    hermes -p $p.n config set model.context_length $contexte | Out-Null
    Write-Host "contexte = $contexte"
}

Write-Host ""
Write-Host "Termine. Verification :" -ForegroundColor Cyan
hermes profile list
