# Installe un SOUL.md propre a chaque profil Hermes.
# Sauvegarde l'ancien fichier en SOUL.md.avant, une seule fois.
# Les fiches source sont dans scripts/souls/<profil>.SOUL.md.

$source  = Join-Path $PSScriptRoot 'souls'
$racine  = Join-Path $env:HERMES_DIR 'profiles'
$suffixe = '.avant'

$profils = @('code','plateau','musique','youtube','ecriture','sombre','creatif','correction','blender','lore','finition')

foreach ($p in $profils) {
    $src  = Join-Path $source "$p.SOUL.md"
    $dest = Join-Path $racine "$p\SOUL.md"

    if (-not (Test-Path $src)) {
        Write-Host "MANQUANT : $src" -ForegroundColor Red
        continue
    }
    if (-not (Test-Path (Split-Path $dest))) {
        Write-Host "PROFIL ABSENT : $p (pas de dossier $($p))" -ForegroundColor Red
        continue
    }

    if ((Test-Path $dest) -and -not (Test-Path "$dest$suffixe")) {
        Copy-Item $dest "$dest$suffixe" -Force
        Write-Host "sauvegarde : $p\SOUL.md$suffixe"
    }

    Copy-Item $src $dest -Force
    $taille = (Get-Item $dest).Length
    Write-Host ("{0,-11} -> {1} octets" -f $p, $taille) -ForegroundColor Green
}

Write-Host ""
Write-Host "Termine. Pour revenir en arriere : renommer les fichiers $suffixe en SOUL.md." -ForegroundColor Cyan
