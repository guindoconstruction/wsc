@echo off
echo ========================================
echo   DEPLOIEMENT GITHUB PAGES - WSC
echo ========================================
echo.

echo [1/4] Verification des fichiers critiques...
if not exist "index.html" (
    echo ERREUR: index.html manquant!
    pause
    exit /b 1
)
if not exist "world-state-city.html" (
    echo ERREUR: world-state-city.html manquant!
    pause
    exit /b 1
)
if not exist "site-background.css" (
    echo ERREUR: site-background.css manquant!
    pause
    exit /b 1
)
echo ✓ Fichiers critiques presents

echo.
echo [2/4] Verification des zones...
set zones=zone-residentielle.html zone-commerciale.html zone-logistique.html zone-ecowas.html zone-touristique.html zone-marina.html
for %%z in (%zones%) do (
    if not exist "%%z" (
        echo ERREUR: %%z manquant!
        pause
        exit /b 1
    )
)
echo ✓ Toutes les zones presentes

echo.
echo [3/4] Verification des images...
if not exist "zone\master-plan.jpg" (
    echo ATTENTION: zone\master-plan.jpg manquant!
)
if not exist "zone\arriere-plan-site.png" (
    echo ATTENTION: zone\arriere-plan-site.png manquant!
)
echo ✓ Verification des images terminee

echo.
echo [4/4] Instructions de deploiement:
echo.
echo 1. Commitez tous les fichiers:
echo    git add .
echo    git commit -m "Fix GitHub Pages navigation"
echo.
echo 2. Poussez vers GitHub:
echo    git push origin main
echo.
echo 3. Votre site sera disponible sur:
echo    https://giundo09.github.io/WORS-STATE-CITY/
echo.
echo 4. La page d'accueil redirigera automatiquement vers world-state-city.html
echo.

echo ========================================
echo   DEPLOIEMENT PRET!
echo ========================================
pause
