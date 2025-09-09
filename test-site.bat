@echo off
echo 🌍 Test du site World State City
echo ================================

echo.
echo 1. Demarrage du serveur local...
start python -m http.server 8000

echo.
echo 2. Ouverture du navigateur...
timeout /t 2 /nobreak >nul
start http://localhost:8000/world-state-city.html

echo.
echo 3. Test des fonctionnalites...
echo.
echo ✅ Verifiez que :
echo    - La page d'accueil se charge
echo    - La navigation fonctionne
echo    - Les images s'affichent
echo    - Le systeme multilingue fonctionne
echo    - Les modales s'ouvrent
echo    - Le design est responsive
echo.
echo 🔧 Pour arreter le serveur : Ctrl+C
echo.
pause
