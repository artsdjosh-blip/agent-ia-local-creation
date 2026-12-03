# Reprend tout apres un reveil de veille ou un demarrage :
#   1. Serveur de modeles (profil par defaut, en arriere-plan)
#   2. Dashboard Hermes (option)
#   3. Panneau de commande (option)
# Chaque service est lance minimal. Adaptez les chemins dans config.ps1.

. (Join-Path $PSScriptRoot 'config.ps1')

# 1. Serveur de modeles (profil "ecriture" par defaut)
Start-Process -FilePath (Get-LlamaServer) -ArgumentList (Get-ArgsServeur 'ecriture') -WindowStyle Minimized

# 2. Dashboard Hermes (ecoute uniquement sur le PC ; voir docs/acces-distant.md pour l'acces distant)
Start-Process -FilePath 'powershell.exe' -ArgumentList @('-Command', 'hermes dashboard --port 9339 --no-open') -WindowStyle Minimized

# 3. Panneau de commande
Start-Process -FilePath 'powershell.exe' -ArgumentList @('-ExecutionPolicy', 'Bypass', '-File', (Join-Path $PSScriptRoot 'panneau-serveur.ps1')) -WindowStyle Minimized

Write-Host "Services relances."
