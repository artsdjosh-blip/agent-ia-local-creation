# Lance le bon modele + contexte selon le profil Hermes, attend /health, ouvre la session, arrete a la sortie.
#
# Usage :  powershell -ExecutionPolicy Bypass -File lancer-profil.ps1 -Profil <nom>
# Adaptez les chemins dans config.ps1 (ou config.local.ps1).

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('code','plateau','musique','youtube','ecriture','sombre','creatif','correction','blender','lore','finition')]
    [string]$Profil
)

. (Join-Path $PSScriptRoot 'config.ps1')
$r     = $SCRIPT:Profils[$Profil]
$model = Get-CheminModele $r.m
$ctx   = $r.ctx
$port  = $SCRIPT:ServeurPort

# 1. Verifier que le port est libre
$occupe = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue
if ($occupe) {
    Write-Host "Le port $port est deja utilise : un serveur llama.cpp tourne encore." -ForegroundColor Red
    Write-Host "Ferme sa fenetre (Ctrl+C) puis relance ce script." -ForegroundColor Red
    Read-Host "Appuie sur Entree pour fermer"
    exit 1
}

# 2. Synchroniser la longueur de contexte et le nom du modele du profil
hermes -p $Profil config set model.context_length $ctx | Out-Null
hermes -p $Profil config set model.default $model | Out-Null

# 3. Demarrer le serveur
Write-Host ""
Write-Host "=== Profil $Profil ===" -ForegroundColor Cyan
Write-Host "    Modele  : $(Split-Path $model -Leaf)" -ForegroundColor Cyan
Write-Host "    Contexte: $ctx tokens (cache $($r.kv))" -ForegroundColor Cyan
Write-Host "    Temp    : $($r.temp)" -ForegroundColor Cyan

$serveur = Start-Process -FilePath (Get-LlamaServer) -ArgumentList (Get-ArgsServeur $Profil) -PassThru -WindowStyle Minimized

# 4. Attendre /health (max 5 minutes)
Write-Host "Chargement du modele... (30 s a 2 min)" -ForegroundColor Yellow
$pret = $false
for ($i = 0; $i -lt 150; $i++) {
    Start-Sleep -Seconds 2
    if ($serveur.HasExited) { break }
    try {
        $h = Invoke-WebRequest -Uri "http://127.0.0.1:$port/health" -UseBasicParsing -TimeoutSec 2
        if ($h.StatusCode -eq 200) { $pret = $true; break }
    } catch { }
}

if (-not $pret) {
    Write-Host "Le serveur n'a pas demarre. Regarde sa fenetre (barre des taches)." -ForegroundColor Red
    if (-not $serveur.HasExited) { Stop-Process -Id $serveur.Id -Force }
    Read-Host "Appuie sur Entree pour fermer"
    exit 1
}

Write-Host "Serveur pret. Ouverture de la session $Profil." -ForegroundColor Green
Write-Host ""

# 5. Ouvrir la session Hermes ; arreter le serveur a la sortie (/quit de preference)
try {
    hermes -p $Profil
}
finally {
    Write-Host ""
    Write-Host "Fermeture du serveur..." -ForegroundColor Yellow
    if (-not $serveur.HasExited) { Stop-Process -Id $serveur.Id -Force }
    Write-Host "Termine." -ForegroundColor Cyan
}
