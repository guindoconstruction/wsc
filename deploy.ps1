# Script de déploiement World State City
# Usage: .\deploy.ps1 [option]

param(
    [string]$Option = "github"
)

Write-Host "Deploiement World State City" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

switch ($Option.ToLower()) {
    "github" {
        Write-Host "Deploiement GitHub Pages..." -ForegroundColor Green
        
        Write-Host "1. Ajout des fichiers..." -ForegroundColor Yellow
        git add .
        
        Write-Host "2. Commit des changements..." -ForegroundColor Yellow
        git commit -m "Update World State City - $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        
        Write-Host "3. Push vers GitHub..." -ForegroundColor Yellow
        git push origin master
        
        Write-Host "Deploiement GitHub termine !" -ForegroundColor Green
        Write-Host "Verifiez Settings > Pages pour activer GitHub Pages" -ForegroundColor Blue
    }
    
    "netlify" {
        Write-Host "Deploiement Netlify..." -ForegroundColor Green
        Write-Host "1. Allez sur netlify.com" -ForegroundColor Yellow
        Write-Host "2. Glissez-deposez le dossier du projet" -ForegroundColor Yellow
        Write-Host "3. Votre site sera en ligne en 30 secondes !" -ForegroundColor Yellow
    }
    
    "vercel" {
        Write-Host "Deploiement Vercel..." -ForegroundColor Green
        Write-Host "1. Allez sur vercel.com" -ForegroundColor Yellow
        Write-Host "2. Connectez votre repository GitHub" -ForegroundColor Yellow
        Write-Host "3. Deploiement automatique active !" -ForegroundColor Yellow
    }
    
    default {
        Write-Host "Option invalide. Utilisez: github, netlify, ou vercel" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Documentation complete dans README.md" -ForegroundColor Blue
