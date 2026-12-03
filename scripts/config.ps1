# Configuration locale (chemins + reglages). Aucun secret ici.
# Chaque script charge ce fichier puis lit les variables ci-dessous.
# Pour adapter sur une autre machine : copier ce fichier en config.local.ps1
# (ignore par git) et y mettre ses propres chemins.

# --- Chemins ---
$env:LLAMA_DIR     = if ($env:LLAMA_DIR)     { $env:LLAMA_DIR }     else { Join-Path $env:USERPROFILE 'llama.cpp' }  # dossier du build llama.cpp
$env:MODELS_DIR    = if ($env:MODELS_DIR)    { $env:MODELS_DIR }    else { Join-Path $env:USERPROFILE 'Modeles-IA' }  # dossier des fichiers .gguf
$env:HERMES_DIR    = if ($env:HERMES_DIR)    { $env:HERMES_DIR }    else { "$env:LOCALAPPDATA\hermes" }

$LOCAL = Join-Path $PSScriptRoot 'config.local.ps1'
if (Test-Path $LOCAL) { . $LOCAL }

# --- Serveur llama.cpp ---
$SCRIPT:ServeurPort = 8080

# --- Fichiers de modeles (a adapter selon vos telechargements) ---
$SCRIPT:Noms = @{
    gemma26 = 'gemma-4-26B-A4B-it-UD-Q4_K_M.gguf'
    gemma31 = 'gemma-4-31B-it-Q4_K_M.gguf'
    qwen35  = 'Qwen3.6-35B-A3B-Q4_K_M.gguf'
    qwen38  = 'Qwen3.8-27B-UD-Q4_K_M.gguf'
    mistral = 'Huihui-Mistral-Small-3.2-24B-Instruct-2506-abliterated-llamacppfixed.Q4_K_M.gguf'
}

# --- Reglages par profil : fichier, contexte, compression du cache KV, experts en RAM, lot, temperature ---
$SCRIPT:Profils = @{
    'code'       = @{ m = 'qwen38';  ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.2  }
    'plateau'    = @{ m = 'gemma26'; ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.7  }
    'musique'    = @{ m = 'gemma26'; ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.7  }
    'youtube'    = @{ m = 'gemma26'; ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.7  }
    'blender'    = @{ m = 'gemma26'; ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.2  }
    'creatif'    = @{ m = 'gemma26'; ctx = 131072; kv = 'q8_0'; moe = 4;  b = 512; temp = 0.95 }
    'ecriture'   = @{ m = 'gemma26'; ctx = 131072; kv = 'q8_0'; moe = 4;  b = 512; temp = 0.7  }
    'sombre'     = @{ m = 'mistral'; ctx = 65536;  kv = 'q8_0'; moe = 0;  b = 512; temp = 0.8  }
    'finition'   = @{ m = 'gemma31'; ctx = 65536;  kv = 'q4_0'; moe = 0;  b = 512; temp = 0.7  }
    'lore'       = @{ m = 'qwen35';  ctx = 262144; kv = 'q8_0'; moe = 26; b = 128; temp = 0.2  }
    'correction' = @{ m = 'qwen35';  ctx = 262144; kv = 'q8_0'; moe = 26; b = 128; temp = 0.2  }
}

function Get-CheminModele([string]$cle) { Join-Path $env:MODELS_DIR $SCRIPT:Noms[$cle] }
function Get-LlamaServer { Join-Path $env:LLAMA_DIR 'llama-server.exe' }

# Construit la liste d'arguments de llama-server pour un profil
function Get-ArgsServeur([string]$profil) {
    $r = $SCRIPT:Profils[$profil]
    if (-not $r) { throw "Profil inconnu : $profil" }
    $a = @('-m', (Get-CheminModele $r.m), '-ngl', '999', '-c', "$($r.ctx)", '-fa', 'on',
           '-ctk', $r.kv, '-ctv', $r.kv, '--reasoning', 'off', '--temp', "$($r.temp)")
    if ($r.moe -gt 0)      { $a += @('--n-cpu-moe', "$($r.moe)") }
    if ($r.b -ne 512)      { $a += @('-b', "$($r.b)", '-ub', "$($r.b)") }
    $a += @('--host', '127.0.0.1', '--port', "$SCRIPT:ServeurPort")
    return $a
}
