# Panneau de commande web du serveur de modeles.
# Ecoute sur http://+:<port>/ : accessible depuis un telephone ou une tablette sur votre reseau
# (ou via un VPN prive de type Tailscale).
#
# Lancer (PowerShell) :
#   $env:PANNEAU_CODE = 'votre-code'
#   powershell -ExecutionPolicy Bypass -File panneau-serveur.ps1
#
# Le code d'acces n'est PAS ecrit dans ce fichier : il vient de la variable d'environnement
# PANNEAU_CODE ou du fichier panneau-code.txt (ignore par git). La session est gardee par cookie.
# Les medias (2 fonds, musique) sont dans le dossier panneau/ a la racine. Voir README pour les credits.

. (Join-Path $PSScriptRoot 'config.ps1')
$PanneauDir = Join-Path (Split-Path $PSScriptRoot -Parent) 'panneau'
$Code = $env:PANNEAU_CODE
$fichierCode = Join-Path $PSScriptRoot 'panneau-code.txt'
if (-not $Code -and (Test-Path $fichierCode)) {
    $Code = (Get-Content $fichierCode -Raw).Trim()
}
if (-not $Code) {
    Write-Host "Aucun code d'acces : le panneau refuse de demarrer." -ForegroundColor Red
    Write-Host "Definissez PANNEAU_CODE ou creez $fichierCode contenant le code." -ForegroundColor Yellow
    exit 1
}

$Port = 9500

$Listener = [System.Net.HttpListener]::new()
$Listener.Prefixes.Add("http://+:$Port/")
try {
    $Listener.Start()
    Write-Host "Panneau disponible sur le port $Port (adresse locale ou du VPN)" -ForegroundColor Cyan
} catch {
    Write-Host "Panneau NON demarre : $($_.Exception.Message)" -ForegroundColor Red
    $LOG = Join-Path $PSScriptRoot 'panneau-erreur.log'
    "$(Get-Date) - $($_.Exception.Message)" | Out-File $LOG -Append
    exit 1
}

# Jeton de session : empreinte SHA256 du code. Changee automatiquement si le code change.
$hash = [Convert]::ToHexString([System.Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($Code))).ToLower()
$cookieSession = "panneau=$hash; Path=/; HttpOnly; SameSite=Strict"

# Profils : nom ; contexte ; modele ; libelle affiche (majuscule au debut)
$Profils = @(
    @('ecriture','128k','Gemma 26B','Ecriture'),
    @('creatif','128k','Gemma 26B','Creatif'),
    @('sombre','64k','Mistral abliterated','Sombre'),
    @('musique','64k','Gemma 26B','Musique'),
    @('code','64k','Qwen3.8-27B','Code'),
    @('plateau','64k','Gemma 26B','Plateau'),
    @('youtube','64k','Gemma 26B','Youtube'),
    @('blender','64k','Gemma 26B','Blender'),
    @('finition','64k','Gemma 31B','Finition'),
    @('lore','256k','Qwen3.6-35B','Lore'),
    @('correction','256k','Qwen3.6-35B','Correction')
)

# Styles communs (inclus dans chaque page, pas de fichier externe)
$StyleCommun = @"
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Audiowide&display=swap" rel="stylesheet">
<style>
*{box-sizing:border-box}
@keyframes pulseG{0%,100%{box-shadow:0 0 16px #33ffc093,0 0 39px #33ffc05c,inset 0 0 21px #33ffc03d}50%{box-shadow:0 0 28px #33ffc0ff,0 0 63px #33ffc0a6,inset 0 0 35px #33ffc081}}
@keyframes pulseA{0%,100%{box-shadow:0 0 16px #ffb34793,0 0 39px #ffb3475c,inset 0 0 21px #ffb3473d}50%{box-shadow:0 0 28px #ffb347ff,0 0 63px #ffb347a6,inset 0 0 35px #ffb34781}}
@keyframes pulseR{0%,100%{box-shadow:0 0 16px #ff5c7a93,0 0 39px #ff5c7a5c,inset 0 0 21px #ff5c7a3d}50%{box-shadow:0 0 28px #ff5c7aff,0 0 63px #ff5c7aa6,inset 0 0 35px #ff5c7a81}}
@keyframes pulseB{0%,100%{box-shadow:0 0 16px #4f9cff93,0 0 39px #4f9cff5c,inset 0 0 21px #4f9cff3d}50%{box-shadow:0 0 28px #4f9cffff,0 0 63px #4f9cffa6,inset 0 0 35px #4f9cff81}}
body{font-family:'Audiowide',sans-serif;margin:0;min-height:100vh;color:#e8e6ff;background:#0a0914;
  display:flex;flex-direction:column;align-items:center;justify-content:center;padding:20px;position:relative}
/* voile 10 % sur l'image (demande par l'utilisateur) */
#fond{position:fixed;top:0;left:0;width:100vw;height:100vh;object-fit:cover;z-index:0}
body::before{content:'';position:fixed;top:0;left:0;width:100vw;height:100vh;background:rgba(10,9,20,0.10);z-index:1;pointer-events:none}
body>*{position:relative;z-index:2}
/* Liseré noir fin autour des ecritures (meme methode que le contour d'un texte de BD) */
.titre{font-family:'Audiowide',sans-serif;font-weight:700;font-size:1.7rem;letter-spacing:5px;color:#d9ccff;
  text-shadow:-1px -1px 0 #000,1px -1px 0 #000,-1px 1px 0 #000,1px 1px 0 #000,0 0 18px #7b5cff,0 0 40px #3d2b8f,0 1px 4px #000;margin-bottom:30px;position:relative;z-index:2}
.sous{color:#8f86c9;font-size:.78rem;letter-spacing:3px;margin-bottom:26px;position:relative;z-index:2;
  text-shadow:-1px -1px 0 #000,1px -1px 0 #000,-1px 1px 0 #000,1px 1px 0 #000,0 1px 3px #000}
input{font-family:'Audiowide',sans-serif;font-weight:400;font-size:1.2rem;padding:10px 14px;border-radius:10px;
  border:1px solid #5aa9ff;background:#1a1631;color:#eef;text-align:center;outline:none}
button{display:block;width:min(360px,100%);margin:9px auto;padding:14px;font-size:1.02rem;
  border:1px solid transparent;border-radius:12px;cursor:pointer;color:#eef;font-family:'Audiowide',sans-serif;
  font-weight:400;background:#1a1631;transition:all .15s ease;text-shadow:0 1px 3px #000,0 0 2px #000}
button:hover{filter:brightness(1.3)}
.green{border-color:#33ffc0;color:#33ffc0;text-shadow:0 0 10px #33ffc0,0 0 22px #33ffc080;animation:pulseG 3.6s ease-in-out infinite}
.amber{border-color:#ffb347;color:#ffb347;text-shadow:0 0 10px #ffb347,0 0 22px #ffb34780;animation:pulseA 4.1s ease-in-out .6s infinite}
.red{border-color:#ff5c7a;color:#ff5c7a;text-shadow:0 0 10px #ff5c7a,0 0 22px #ff5c7a80;animation:pulseR 3.9s ease-in-out 1.2s infinite}
.blue{border-color:#4f9cff;color:#d5e6ff;text-shadow:0 0 10px #4f9cff,0 0 22px #4f9cff90;animation:pulseB 3.5s ease-in-out .3s infinite}
.son{border-color:#c08bff;color:#c08bff;text-shadow:0 0 10px #c08bff,0 0 22px #c08bff80;animation:pulseB 3.5s ease-in-out 1.0s infinite;width:auto;padding:8px 14px;font-size:.8rem}
input{box-shadow:0 0 14px #5aa9ff60,inset 0 0 12px #5aa9ff25}
.sep{width:min(380px,90%);height:1px;background:linear-gradient(90deg,transparent,#5b4a9e,transparent);margin:22px 0;border:none}
h3{font-weight:500;color:#b9aee0;letter-spacing:3px;font-size:.9rem;margin:8px 0 12px;
  text-shadow:-1px -1px 0 #000,1px -1px 0 #000,-1px 1px 0 #000,1px 1px 0 #000,0 1px 3px #000}
.note{color:#6f67a3;font-size:.78rem;margin-top:26px;
  text-shadow:-1px -1px 0 #000,1px -1px 0 #000,-1px 1px 0 #000,1px 1px 0 #000,0 1px 3px #000}
</style>
"@

$ScriptSon = @"
<audio id="son" loop preload="auto" autoplay style="display:none"><source src="/son" type="audio/mpeg"></audio>
<script>
var audio=document.getElementById('son');audio.volume=0.35;
function maj(){document.getElementById('btnSon').textContent = audio.paused ? 'Son : Off' : 'Son : On';}
audio.play().catch(function(){});
var demarre=false;
function premierGeste(){if(!demarre){demarre=true;audio.play().then(maj).catch(function(){});document.removeEventListener('click',premierGeste);document.removeEventListener('keydown',premierGeste);}}
document.addEventListener('click',premierGeste);
document.addEventListener('keydown',premierGeste);
audio.addEventListener('play',maj);audio.addEventListener('pause',maj);
function basculerSon(){if(audio.paused){audio.play().then(maj);}else{audio.pause();maj();}}
</script>
"@

$PageLogin = @"
<!doctype html><html lang="fr"><head><meta charset="utf-8"><title>Convergence</title>
$StyleCommun
</head>
<body>
<picture>
  <source media="(orientation: portrait)" srcset="/fond-portrait">
  <img id="fond" src="/fond" alt="">
</picture>
<div class="titre">Convergence</div>
<button class="son" id="btnSon" onclick="basculerSon()" style="position:absolute;top:16px;right:16px">Son : On</button>
<form method="post" action="/action">
<input name="code" type="password" autofocus placeholder="Code" style="margin-bottom:14px">
<button class="blue" type="submit" style="max-width:240px">Entrer</button>
</form>
$ScriptSon
</body></html>
"@

# Construire la liste HTML des boutons de profils (delai d'animation decale par bouton)
$boutons = ""
$i = 0
foreach ($p in $Profils) {
    $n = $p[0]; $c = $p[1]; $m = $p[2]; $label = $p[3]
    $delai = ($i * 0.35) % 3.5
    $boutons += "<form method='post' action='/action'><input type='hidden' name='action' value='start-$n'><button class='blue' type='submit' style='animation-delay:$delai`s'>$label &middot; $c &middot; $m</button></form>`n"
    $i++
}

$PageMenu = @"
<!doctype html><html lang="fr"><head><meta charset="utf-8"><title>Convergence - Panneau IA</title>
$StyleCommun
</head>
<body>
<picture>
  <source media="(orientation: portrait)" srcset="/fond-portrait">
  <img id="fond" src="/fond" alt="">
</picture>
<div class="titre">Convergence</div>
<div class="sous">Panneau de commande</div>
<button class="son" id="btnSon" onclick="basculerSon()" style="position:absolute;top:16px;right:16px">Son : Off</button>
<form method="post" action="/action"><input type="hidden" name="action" value="start"><button class="green" type="submit">D&eacute;marrer (&eacute;criture 128k)</button></form>
<form method="post" action="/action"><input type="hidden" name="action" value="veille"><button class="amber" type="submit">Veille du PC</button></form>
<form method="post" action="/action"><input type="hidden" name="action" value="stop"><button class="red" type="submit">Arr&ecirc;ter le mod&egrave;le</button></form>
<hr class="sep">
<h3>CHANGER DE MOD&Egrave;LE</h3>
$boutons
<p class="note">Arr&ecirc;tez le mod&egrave;le avant Blender pour lib&eacute;rer la VRAM.</p>
$ScriptSon
</body></html>
"@

function Exec-Control([string]$action) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = 'powershell.exe'
    $psi.Arguments = "-ExecutionPolicy Bypass -File `"$(Join-Path $PSScriptRoot 'control-serveur.ps1')`" -Action $action"
    $psi.WindowStyle = 'Normal'
    $psi.CreateNoWindow = $false
    [System.Diagnostics.Process]::Start($psi) | Out-Null
}

while ($Listener.IsListening) {
    $ctx = $Listener.GetContext()
    $req = $ctx.Request
    $resp = $ctx.Response

    # Route /fond : servir l'image de fond (JPEG, compatible iPhone/Safari)
    #   - /fond-portrait : image en portrait pour telephones (recadree, pas etiree)
    #   - /fond          : image en paysage pour PC / tablette
    $cheminFond = $req.Url.AbsolutePath
    if ($cheminFond -eq '/fond' -or $cheminFond -eq '/fond-portrait') {
        $img = if ($cheminFond -eq '/fond-portrait') {
            (Join-Path $PanneauDir 'cyberpunk-fond-portrait.jpg')
        } else {
            (Join-Path $PanneauDir 'cyberpunk-fond-paysage.jpg')
        }
        if (Test-Path $img) {
            $resp.ContentType = 'image/jpeg'
            $bytes = [System.IO.File]::ReadAllBytes($img)
            $resp.ContentLength64 = $bytes.Length
            $resp.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $resp.StatusCode = 404
        }
        $resp.Close()
        continue
    }

    # Route /son : servir le fichier MP3
    if ($req.Url.AbsolutePath -eq '/son') {
        $son = (Join-Path $PanneauDir 'melodigne-cheat-code-310003.mp3')
        if (Test-Path $son) {
            $resp.ContentType = 'audio/mpeg'
            $bytes = [System.IO.File]::ReadAllBytes($son)
            $resp.ContentLength64 = $bytes.Length
            $resp.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $resp.StatusCode = 404
        }
        $resp.Close()
        continue
    }

    $data = @{}
    if ($req.HasEntityBody) {
        $body = (New-Object System.IO.StreamReader($req.InputStream)).ReadToEnd()
        foreach ($p in ($body -split '&')) {
            $kv = $p -split '=', 2
            if ($kv.Count -eq 2) { $data[[uri]::UnescapeDataString($kv[0])] = [uri]::UnescapeDataString($kv[1]) }
        }
    }

    # Connexion : cookie valide OU code correct. Le code n'est jamais renvoye dans le HTML.
    $ok = ($req.Cookies['panneau'] -and $req.Cookies['panneau'].Value -eq $hash)
    if (-not $ok -and $data['code'] -and $data['code'] -eq $Code) {
        $ok = $true
        $resp.AppendHeader('Set-Cookie', $cookieSession)
        $data = @{}   # le code sert uniquement a la connexion
    }

    if ($ok) {
        $html = $PageMenu
        if ($data['action']) {
            $act = $data['action']
            if ($act -eq 'start')         { Exec-Control 'start' }
            elseif ($act -eq 'stop')      { Exec-Control 'stop' }
            elseif ($act -eq 'veille')    { Exec-Control 'veille' }
            elseif ($act -like 'start-*') { Exec-Control ("start " + $act.Substring(6)) }
        }
    } else {
        $html = $PageLogin
    }

    $buf = [System.Text.Encoding]::UTF8.GetBytes($html)
    $resp.ContentType = 'text/html; charset=utf-8'
    $resp.ContentLength64 = $buf.Length
    $resp.OutputStream.Write($buf, 0, $buf.Length)
    $resp.Close()
}
