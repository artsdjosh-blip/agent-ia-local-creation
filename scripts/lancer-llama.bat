@echo off
chcp 65001 >nul
title llama.cpp - menu de lancement
rem Adaptez les 2 chemins ci-dessous (ou lancez depuis une fenetre ou LLAMA_DIR / MODELS_DIR sont definis).
if "%LLAMA%"==""  set LLAMA=C:\llama.cpp\llama-server.exe
if "%MODELE%"=="" set MODELE=%USERPROFILE%\Modeles-IA\Qwen3.6-35B-A3B-Q4_K_M.gguf

echo.
echo ============================================================
echo   Choix de la configuration - fermer Brave avant de lancer
echo   Rappel : Hermes exige AU MOINS 64k de contexte.
echo ============================================================
echo.
echo   1. 64k  q8_0                 - recommande, tout en VRAM (148 tok/s)
echo   2. 96k  q8_0 + 2 experts     - 123 tok/s
echo   3. 128k q8_0 + 4 experts     - 95 tok/s
echo   4. 256k q8_0 + 26 experts    - fidelite maximale (33 tok/s)
echo   5. 256k q4_0 + 16 experts    - contexte max et rapide (58 tok/s)
echo.
choice /c 12345 /n /m " Votre choix [1-5] : "

if errorlevel 5 goto C5
if errorlevel 4 goto C4
if errorlevel 3 goto C3
if errorlevel 2 goto C2
goto C1

:C1
echo.
echo [64k q8_0 - tout en VRAM]
"%LLAMA%" -m "%MODELE%" -ngl 999 -c 65536 -fa on -ctk q8_0 -ctv q8_0 --host 127.0.0.1 --port 8080
goto FIN

:C2
echo.
echo [96k q8_0 + 2 experts en RAM]
"%LLAMA%" -m "%MODELE%" -ngl 999 -c 98304 -fa on -ctk q8_0 -ctv q8_0 --n-cpu-moe 2 --host 127.0.0.1 --port 8080
goto FIN

:C3
echo.
echo [128k q8_0 + 4 experts en RAM]
"%LLAMA%" -m "%MODELE%" -ngl 999 -c 131072 -fa on -ctk q8_0 -ctv q8_0 --n-cpu-moe 4 --host 127.0.0.1 --port 8080
goto FIN

:C4
echo.
echo [256k q8_0 + 26 experts en RAM]
"%LLAMA%" -m "%MODELE%" -ngl 999 -c 262144 -fa on -ctk q8_0 -ctv q8_0 --n-cpu-moe 26 -b 128 -ub 128 --host 127.0.0.1 --port 8080
goto FIN

:C5
echo.
echo [256k q4_0 + 16 experts en RAM]
"%LLAMA%" -m "%MODELE%" -ngl 999 -c 262144 -fa on -ctk q4_0 -ctv q4_0 --n-cpu-moe 16 --host 127.0.0.1 --port 8080
goto FIN

:FIN
echo.
echo Serveur arrete. Appuyez sur une touche pour fermer.
pause >nul
