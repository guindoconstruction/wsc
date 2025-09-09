@echo off
echo 🌍 Deploiement World State City
echo ================================

echo.
echo 1. Ajout des fichiers...
git add .

echo.
echo 2. Commit des changements...
git commit -m "Update World State City website - %date% %time%"

echo.
echo 3. Push vers GitHub...
git push origin master

echo.
echo ✅ Deploiement termine !
echo.
echo 🌐 Votre site sera accessible sur GitHub Pages dans quelques minutes.
echo 📧 Verifiez les parametres dans Settings > Pages
echo.
pause
