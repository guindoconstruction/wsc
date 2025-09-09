# Script de test World State City
Write-Host "Test du site World State City" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "1. Demarrage du serveur local..." -ForegroundColor Yellow
Start-Process python -ArgumentList "-m http.server 8000" -WindowStyle Hidden

Write-Host ""
Write-Host "2. Ouverture du navigateur..." -ForegroundColor Yellow
Start-Sleep -Seconds 2
Start-Process "http://localhost:8000/world-state-city.html"

Write-Host ""
Write-Host "3. Test des fonctionnalites..." -ForegroundColor Green
Write-Host ""
Write-Host "Verifiez que :" -ForegroundColor White
Write-Host "   - La page d'accueil se charge" -ForegroundColor Gray
Write-Host "   - La navigation fonctionne" -ForegroundColor Gray
Write-Host "   - Les images s'affichent" -ForegroundColor Gray
Write-Host "   - Le systeme multilingue fonctionne" -ForegroundColor Gray
Write-Host "   - Les modales s'ouvrent" -ForegroundColor Gray
Write-Host "   - Le design est responsive" -ForegroundColor Gray
Write-Host ""
Write-Host "Pour arreter le serveur : Ctrl+C dans le terminal" -ForegroundColor Red
Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Blue
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
