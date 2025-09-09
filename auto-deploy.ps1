# ========================================
#   SCRIPT AUTOMATISÉ - WORLD STATE CITY
#   Déploiement GitHub Pages Automatisé
# ========================================

param(
    [string]$Message = "Auto-deploy: $(Get-Date -Format 'yyyy-MM-dd HH:mm')",
    [switch]$SkipTests = $false,
    [switch]$Force = $false
)

# Configuration
$REPO_NAME = "WORS-STATE-CITY"
$GITHUB_USER = "giundo09"
$SITE_URL = "https://$GITHUB_USER.github.io/$REPO_NAME/"

# Couleurs pour l'affichage
$Green = "`e[32m"
$Red = "`e[31m"
$Yellow = "`e[33m"
$Blue = "`e[34m"
$Reset = "`e[0m"

function Write-ColorOutput {
    param([string]$Message, [string]$Color = $Reset)
    Write-Host "$Color$Message$Reset"
}

function Test-FileExists {
    param([string]$FilePath)
    if (Test-Path $FilePath) {
        Write-ColorOutput "✓ $FilePath" $Green
        return $true
    } else {
        Write-ColorOutput "✗ $FilePath" $Red
        return $false
    }
}

function Test-HtmlLinks {
    param([string]$HtmlFile)
    Write-ColorOutput "  Vérification des liens dans $HtmlFile..." $Blue
    
    $content = Get-Content $HtmlFile -Raw
    $links = [regex]::Matches($content, 'href="([^"]*\.html)"')
    
    $brokenLinks = @()
    foreach ($link in $links) {
        $linkPath = $link.Groups[1].Value
        if (-not (Test-Path $linkPath)) {
            $brokenLinks += $linkPath
        }
    }
    
    if ($brokenLinks.Count -eq 0) {
        Write-ColorOutput "    ✓ Tous les liens sont valides" $Green
    } else {
        Write-ColorOutput "    ✗ Liens cassés trouvés:" $Red
        foreach ($link in $brokenLinks) {
            Write-ColorOutput "      - $link" $Red
        }
    }
    
    return $brokenLinks.Count -eq 0
}

# ========================================
#   DÉBUT DU SCRIPT
# ========================================

Write-ColorOutput "`n🏙️ WORLD STATE CITY - DÉPLOIEMENT AUTOMATISÉ" $Blue
Write-ColorOutput "================================================" $Blue
Write-ColorOutput "Démarrage: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow
Write-ColorOutput ""

# Étape 1: Vérification de l'environnement Git
Write-ColorOutput "[1/6] Vérification de l'environnement Git..." $Yellow
try {
    $gitStatus = git status --porcelain 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Git n'est pas initialisé ou accessible"
    }
    Write-ColorOutput "✓ Git est accessible" $Green
} catch {
    Write-ColorOutput "✗ Erreur Git: $_" $Red
    exit 1
}

# Étape 2: Tests de validation (si non ignorés)
if (-not $SkipTests) {
    Write-ColorOutput "`n[2/6] Tests de validation..." $Yellow
    
    $criticalFiles = @(
        "index.html",
        "world-state-city.html", 
        "site-background.css",
        "auth.js"
    )
    
    $allFilesExist = $true
    foreach ($file in $criticalFiles) {
        if (-not (Test-FileExists $file)) {
            $allFilesExist = $false
        }
    }
    
    if (-not $allFilesExist) {
        Write-ColorOutput "✗ Fichiers critiques manquants!" $Red
        if (-not $Force) {
            Write-ColorOutput "Utilisez -Force pour ignorer cette erreur" $Yellow
            exit 1
        }
    }
    
    # Vérification des zones
    Write-ColorOutput "`n  Vérification des zones..." $Blue
    $zones = @(
        "zone-residentielle.html",
        "zone-commerciale.html", 
        "zone-logistique.html",
        "zone-ecowas.html",
        "zone-touristique.html",
        "zone-marina.html"
    )
    
    foreach ($zone in $zones) {
        Test-FileExists $zone
    }
    
    # Vérification des liens HTML
    Write-ColorOutput "`n  Vérification des liens HTML..." $Blue
    $htmlFiles = Get-ChildItem -Filter "*.html" | Select-Object -First 5
    $allLinksValid = $true
    foreach ($file in $htmlFiles) {
        if (-not (Test-HtmlLinks $file.Name)) {
            $allLinksValid = $false
        }
    }
    
    if (-not $allLinksValid -and -not $Force) {
        Write-ColorOutput "✗ Liens cassés détectés!" $Red
        Write-ColorOutput "Utilisez -Force pour ignorer cette erreur" $Yellow
        exit 1
    }
    
    Write-ColorOutput "✓ Tests de validation réussis" $Green
} else {
    Write-ColorOutput "`n[2/6] Tests de validation ignorés (-SkipTests)" $Yellow
}

# Étape 3: Ajout des fichiers
Write-ColorOutput "`n[3/6] Ajout des fichiers au staging..." $Yellow
try {
    git add .
    Write-ColorOutput "✓ Fichiers ajoutés au staging" $Green
} catch {
    Write-ColorOutput "✗ Erreur lors de l'ajout: $_" $Red
    exit 1
}

# Étape 4: Vérification des changements
Write-ColorOutput "`n[4/6] Vérification des changements..." $Yellow
$changes = git diff --cached --name-only
if ($changes.Count -eq 0) {
    Write-ColorOutput "ℹ Aucun changement détecté" $Yellow
    Write-ColorOutput "Voulez-vous continuer quand même? (y/N): " $Yellow -NoNewline
    $response = Read-Host
    if ($response -ne "y" -and $response -ne "Y") {
        Write-ColorOutput "Déploiement annulé" $Yellow
        exit 0
    }
} else {
    Write-ColorOutput "✓ $($changes.Count) fichier(s) modifié(s):" $Green
    foreach ($change in $changes) {
        Write-ColorOutput "  - $change" $Blue
    }
}

# Étape 5: Commit
Write-ColorOutput "`n[5/6] Création du commit..." $Yellow
try {
    git commit -m $Message
    Write-ColorOutput "✓ Commit créé: $Message" $Green
} catch {
    Write-ColorOutput "✗ Erreur lors du commit: $_" $Red
    exit 1
}

# Étape 6: Push vers GitHub
Write-ColorOutput "`n[6/6] Push vers GitHub..." $Yellow
try {
    git push origin main
    Write-ColorOutput "✓ Push réussi vers GitHub" $Green
} catch {
    Write-ColorOutput "✗ Erreur lors du push: $_" $Red
    exit 1
}

# ========================================
#   FINALISATION
# ========================================

Write-ColorOutput "`n🎉 DÉPLOIEMENT TERMINÉ AVEC SUCCÈS!" $Green
Write-ColorOutput "================================================" $Green
Write-ColorOutput "Site disponible sur: $SITE_URL" $Blue
Write-ColorOutput "Déploiement terminé: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow

# Test de disponibilité (optionnel)
Write-ColorOutput "`n🔍 Test de disponibilité du site..." $Blue
try {
    $response = Invoke-WebRequest -Uri $SITE_URL -TimeoutSec 10 -UseBasicParsing
    if ($response.StatusCode -eq 200) {
        Write-ColorOutput "✓ Site accessible et fonctionnel" $Green
    } else {
        Write-ColorOutput "⚠ Site accessible mais code de statut: $($response.StatusCode)" $Yellow
    }
} catch {
    Write-ColorOutput "⚠ Impossible de tester la disponibilité: $_" $Yellow
    Write-ColorOutput "Le site peut prendre quelques minutes à se mettre à jour" $Yellow
}

Write-ColorOutput "`n📋 RÉSUMÉ:" $Blue
Write-ColorOutput "- Commit: $Message" $Blue
Write-ColorOutput "- URL: $SITE_URL" $Blue
Write-ColorOutput "- Statut: Déployé avec succès" $Green
Write-ColorOutput "`n"
