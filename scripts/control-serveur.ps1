# Controle du serveur llama.cpp SANS ouvrir de session Hermes.
#   start <profil> -> arrete l'ancien serveur puis lance llama-server avec le profil choisi
#   stop           -> arrete le serveur (decharge la VRAM)
#   status         -> indique si le serveur tourne
#   veille         -> arrete le serveur puis met le PC en veille (option)
#
# Adaptez les chemins dans config.ps1 (ou config.local.ps1).

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('start','stop','veille','status')]
    [string]$Action,

    [ValidateSet('code','plateau','musique','youtube','ecriture','sombre','creatif','correction','blender','lore','finition')]
    [string]$Profil = 'ecriture'
)

. (Join-Path $PSScriptRoot 'config.ps1')
$port = $SCRIPT:ServeurPort

function Stop-Serveur {
    $conn = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue
    if ($conn) {
        $ids = $conn.OwningProcess | Select-Object -Unique
        foreach ($id in $ids) {
            try { Stop-Process -Id $id -Force -ErrorAction SilentlyContinue } catch {}
        }
        Start-Sleep -Seconds 2
        Write-Host "Serveur arrete (PID $($ids -join ','))." -ForegroundColor Yellow
    } else {
        Write-Host "Aucun serveur ne tourne sur le port $port." -ForegroundColor Gray
    }
}

function Start-Serveur([string]$profil) {
    $r = $SCRIPT:Profils[$profil]
    if (-not $r) { Write-Host "Profil inconnu : $profil" -ForegroundColor Red; return }
    $model = Get-CheminModele $r.m

    hermes -p $profil config set model.context_length $r.ctx | Out-Null
    hermes -p $profil config set model.default $model | Out-Null

    Start-Process -FilePath (Get-LlamaServer) -ArgumentList (Get-ArgsServeur $profil) -WindowStyle Minimized
    Write-Host "Profil '$profil' lance (modele $(Split-Path $model -Leaf), contexte $($r.ctx))." -ForegroundColor Green
}

switch ($Action) {
    'stop' {
        Stop-Serveur
        Write-Host "VRAM liberee." -ForegroundColor Green
    }
    'veille' {
        Stop-Serveur
        Write-Host "Mise en veille du PC..." -ForegroundColor Cyan
        Add-Type -AssemblyName System.Windows.Forms
        [System.Windows.Forms.Application]::SetSuspendState('Suspend', $false, $false)
    }
    'status' {
        $conn = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue
        if ($conn) { Write-Host "Serveur ACTIF." -ForegroundColor Green }
        else       { Write-Host "Serveur ARRETE." -ForegroundColor Gray }
    }
    'start' {
        Stop-Serveur
        Start-Serveur $Profil
    }
}
