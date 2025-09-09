@echo off
echo ========================================
echo   WORLD STATE CITY - DEMARRAGE RAPIDE
echo ========================================
echo.

echo [1/3] Verification de PowerShell...
powershell -Command "Write-Host 'PowerShell disponible' -ForegroundColor Green" 2>nul
if %errorlevel% neq 0 (
    echo ERREUR: PowerShell non disponible!
    echo Veuillez installer PowerShell ou executer en tant qu'administrateur.
    pause
    exit /b 1
)

echo.
echo [2/3] Verification des scripts...
if not exist "wsc-automation.ps1" (
    echo ERREUR: wsc-automation.ps1 manquant!
    pause
    exit /b 1
)
if not exist "auto-deploy.ps1" (
    echo ERREUR: auto-deploy.ps1 manquant!
    pause
    exit /b 1
)
if not exist "site-validator.ps1" (
    echo ERREUR: site-validator.ps1 manquant!
    pause
    exit /b 1
)
if not exist "github-sync.ps1" (
    echo ERREUR: github-sync.ps1 manquant!
    pause
    exit /b 1
)
if not exist "status-monitor.ps1" (
    echo ERREUR: status-monitor.ps1 manquant!
    pause
    exit /b 1
)

echo ✓ Tous les scripts sont presents

echo.
echo [3/3] Menu de demarrage rapide...
echo.
echo Choisissez une action:
echo.
echo 1. Aide et documentation
echo 2. Validation du site
echo 3. Deploiement rapide
echo 4. Synchronisation GitHub
echo 5. Surveillance du statut
echo 6. Processus complet
echo 7. Quitter
echo.

set /p choice="Votre choix (1-7): "

if "%choice%"=="1" (
    echo.
    echo Affichage de l'aide...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" help
) else if "%choice%"=="2" (
    echo.
    echo Validation du site...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" validate -Detailed
) else if "%choice%"=="3" (
    echo.
    echo Deploiement rapide...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" deploy -AutoCommit
) else if "%choice%"=="4" (
    echo.
    echo Synchronisation GitHub...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" sync -CreateBackup
) else if "%choice%"=="5" (
    echo.
    echo Surveillance du statut...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" monitor
) else if "%choice%"=="6" (
    echo.
    echo Processus complet...
    powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" full -CreateBackup
) else if "%choice%"=="7" (
    echo.
    echo Au revoir!
    exit /b 0
) else (
    echo.
    echo Choix invalide!
    pause
    goto :eof
)

echo.
echo ========================================
echo   OPERATION TERMINEE
echo ========================================
echo.
echo Pour plus d'options, utilisez directement:
echo   powershell -ExecutionPolicy Bypass -File "wsc-automation.ps1" help
echo.
pause
