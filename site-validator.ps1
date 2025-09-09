# ========================================
#   VALIDATEUR AUTOMATISÉ - WORLD STATE CITY
#   Vérification complète du site web
# ========================================

param(
    [switch]$Detailed = $false,
    [switch]$FixLinks = $false,
    [string]$OutputFile = "site-validation-report.html"
)

# Configuration
$SITE_NAME = "World State City"
$REPO_URL = "https://github.com/giundo09/WORS-STATE-CITY"

# Couleurs
$Green = "`e[32m"
$Red = "`e[31m"
$Yellow = "`e[33m"
$Blue = "`e[34m"
$Cyan = "`e[36m"
$Reset = "`e[0m"

function Write-ColorOutput {
    param([string]$Message, [string]$Color = $Reset)
    Write-Host "$Color$Message$Reset"
}

function Test-HtmlFile {
    param([string]$FilePath)
    
    $result = @{
        File = $FilePath
        Exists = $false
        ValidHtml = $false
        HasTitle = $false
        HasMeta = $false
        Links = @()
        Images = @()
        Scripts = @()
        Styles = @()
        Errors = @()
    }
    
    if (-not (Test-Path $FilePath)) {
        $result.Errors += "Fichier introuvable"
        return $result
    }
    
    $result.Exists = $true
    
    try {
        $content = Get-Content $FilePath -Raw -Encoding UTF8
        
        # Vérification HTML basique
        if ($content -match '<!DOCTYPE\s+html' -and $content -match '<html' -and $content -match '</html>') {
            $result.ValidHtml = $true
        } else {
            $result.Errors += "Structure HTML invalide"
        }
        
        # Vérification du titre
        if ($content -match '<title[^>]*>([^<]+)</title>') {
            $result.HasTitle = $true
        } else {
            $result.Errors += "Titre manquant"
        }
        
        # Vérification des meta tags
        if ($content -match '<meta[^>]*charset[^>]*>' -and $content -match '<meta[^>]*viewport[^>]*>') {
            $result.HasMeta = $true
        } else {
            $result.Errors += "Meta tags manquants"
        }
        
        # Extraction des liens
        $linkMatches = [regex]::Matches($content, 'href="([^"]*)"')
        foreach ($match in $linkMatches) {
            $result.Links += $match.Groups[1].Value
        }
        
        # Extraction des images
        $imgMatches = [regex]::Matches($content, 'src="([^"]*)"')
        foreach ($match in $imgMatches) {
            $result.Images += $match.Groups[1].Value
        }
        
        # Extraction des scripts
        $scriptMatches = [regex]::Matches($content, 'src="([^"]*\.js)"')
        foreach ($match in $scriptMatches) {
            $result.Scripts += $match.Groups[1].Value
        }
        
        # Extraction des styles
        $styleMatches = [regex]::Matches($content, 'href="([^"]*\.css)"')
        foreach ($match in $styleMatches) {
            $result.Styles += $match.Groups[1].Value
        }
        
    } catch {
        $result.Errors += "Erreur de lecture: $_"
    }
    
    return $result
}

function Test-Link {
    param([string]$Link, [string]$BaseFile)
    
    # Liens externes
    if ($Link -match '^https?://') {
        return @{ Valid = $true; Type = "External" }
    }
    
    # Liens internes
    $fullPath = if ($Link.StartsWith('/')) { 
        $Link.Substring(1) 
    } else { 
        $baseDir = Split-Path $BaseFile -Parent
        if ($baseDir) { Join-Path $baseDir $Link } else { $Link }
    }
    
    if (Test-Path $fullPath) {
        return @{ Valid = $true; Type = "Internal"; Path = $fullPath }
    } else {
        return @{ Valid = $false; Type = "Internal"; Path = $fullPath }
    }
}

function Generate-Report {
    param([array]$Results)
    
    $html = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rapport de Validation - $SITE_NAME</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 20px; background: #f5f5f5; }
        .container { max-width: 1200px; margin: 0 auto; background: white; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; border-radius: 8px 8px 0 0; }
        .content { padding: 30px; }
        .summary { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; border-left: 4px solid #007bff; }
        .stat-number { font-size: 2em; font-weight: bold; color: #007bff; }
        .stat-label { color: #6c757d; margin-top: 5px; }
        .file-section { margin-bottom: 30px; }
        .file-header { background: #e9ecef; padding: 15px; border-radius: 5px; margin-bottom: 15px; }
        .file-name { font-weight: bold; color: #495057; }
        .file-status { float: right; padding: 5px 10px; border-radius: 15px; font-size: 0.8em; }
        .status-valid { background: #d4edda; color: #155724; }
        .status-invalid { background: #f8d7da; color: #721c24; }
        .status-warning { background: #fff3cd; color: #856404; }
        .details { margin-top: 10px; }
        .error-list { background: #f8d7da; padding: 10px; border-radius: 5px; margin: 10px 0; }
        .link-list { background: #e2e3e5; padding: 10px; border-radius: 5px; margin: 10px 0; }
        .timestamp { text-align: center; color: #6c757d; margin-top: 30px; padding-top: 20px; border-top: 1px solid #dee2e6; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏙️ $SITE_NAME</h1>
            <h2>Rapport de Validation du Site Web</h2>
            <p>Validation automatique des fichiers HTML, liens et ressources</p>
        </div>
        
        <div class="content">
"@

    # Statistiques
    $totalFiles = $Results.Count
    $validFiles = ($Results | Where-Object { $_.ValidHtml -and $_.Errors.Count -eq 0 }).Count
    $totalLinks = ($Results | ForEach-Object { $_.Links } | Measure-Object).Count
    $brokenLinks = 0
    
    foreach ($result in $Results) {
        foreach ($link in $result.Links) {
            $linkTest = Test-Link $link $result.File
            if (-not $linkTest.Valid) { $brokenLinks++ }
        }
    }
    
    $html += @"
            <div class="summary">
                <div class="stat-card">
                    <div class="stat-number">$totalFiles</div>
                    <div class="stat-label">Fichiers HTML</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">$validFiles</div>
                    <div class="stat-label">Fichiers Valides</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">$totalLinks</div>
                    <div class="stat-label">Liens Totaux</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">$brokenLinks</div>
                    <div class="stat-label">Liens Cassés</div>
                </div>
            </div>
"@

    # Détails par fichier
    foreach ($result in $Results) {
        $statusClass = if ($result.ValidHtml -and $result.Errors.Count -eq 0) { "status-valid" } 
                      elseif ($result.Errors.Count -gt 0) { "status-invalid" } 
                      else { "status-warning" }
        
        $statusText = if ($result.ValidHtml -and $result.Errors.Count -eq 0) { "✓ Valide" } 
                     elseif ($result.Errors.Count -gt 0) { "✗ Erreurs" } 
                     else { "⚠ Avertissements" }
        
        $html += @"
            <div class="file-section">
                <div class="file-header">
                    <span class="file-name">$($result.File)</span>
                    <span class="file-status $statusClass">$statusText</span>
                </div>
                
                <div class="details">
"@

        if ($result.Errors.Count -gt 0) {
            $html += "<div class='error-list'><strong>Erreurs:</strong><ul>"
            foreach ($error in $result.Errors) {
                $html += "<li>$error</li>"
            }
            $html += "</ul></div>"
        }
        
        if ($result.Links.Count -gt 0) {
            $html += "<div class='link-list'><strong>Liens ($($result.Links.Count)):</strong><ul>"
            foreach ($link in $result.Links) {
                $linkTest = Test-Link $link $result.File
                $linkStatus = if ($linkTest.Valid) { "✓" } else { "✗" }
                $html += "<li>$linkStatus $link</li>"
            }
            $html += "</ul></div>"
        }
        
        $html += @"
                </div>
            </div>
"@
    }
    
    $html += @"
            <div class="timestamp">
                Rapport généré le $(Get-Date -Format 'dd/MM/yyyy à HH:mm:ss')
            </div>
        </div>
    </div>
</body>
</html>
"@
    
    return $html
}

# ========================================
#   DÉBUT DU SCRIPT
# ========================================

Write-ColorOutput "`n🔍 VALIDATEUR AUTOMATISÉ - $SITE_NAME" $Cyan
Write-ColorOutput "================================================" $Cyan
Write-ColorOutput "Démarrage: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow
Write-ColorOutput ""

# Recherche des fichiers HTML
Write-ColorOutput "[1/4] Recherche des fichiers HTML..." $Yellow
$htmlFiles = Get-ChildItem -Filter "*.html" | Sort-Object Name
Write-ColorOutput "✓ $($htmlFiles.Count) fichier(s) HTML trouvé(s)" $Green

# Validation des fichiers
Write-ColorOutput "`n[2/4] Validation des fichiers HTML..." $Yellow
$results = @()
foreach ($file in $htmlFiles) {
    Write-ColorOutput "  Validation de $($file.Name)..." $Blue
    $result = Test-HtmlFile $file.Name
    $results += $result
    
    if ($result.ValidHtml -and $result.Errors.Count -eq 0) {
        Write-ColorOutput "    ✓ Valide" $Green
    } else {
        Write-ColorOutput "    ✗ Problèmes détectés" $Red
        foreach ($error in $result.Errors) {
            Write-ColorOutput "      - $error" $Red
        }
    }
}

# Test des liens
Write-ColorOutput "`n[3/4] Test des liens..." $Yellow
$totalLinks = 0
$brokenLinks = 0
foreach ($result in $results) {
    foreach ($link in $result.Links) {
        $totalLinks++
        $linkTest = Test-Link $link $result.File
        if (-not $linkTest.Valid) {
            $brokenLinks++
            Write-ColorOutput "  ✗ Lien cassé: $link (dans $($result.File))" $Red
        }
    }
}
Write-ColorOutput "✓ $totalLinks liens testés, $brokenLinks cassés" $Green

# Génération du rapport
Write-ColorOutput "`n[4/4] Génération du rapport..." $Yellow
$reportHtml = Generate-Report $results
$reportHtml | Out-File -FilePath $OutputFile -Encoding UTF8
Write-ColorOutput "✓ Rapport généré: $OutputFile" $Green

# Résumé final
Write-ColorOutput "`n📊 RÉSUMÉ DE LA VALIDATION:" $Blue
Write-ColorOutput "================================================" $Blue
Write-ColorOutput "Fichiers HTML: $($results.Count)" $Blue
Write-ColorOutput "Fichiers valides: $(($results | Where-Object { $_.ValidHtml -and $_.Errors.Count -eq 0 }).Count)" $Green
Write-ColorOutput "Liens testés: $totalLinks" $Blue
Write-ColorOutput "Liens cassés: $brokenLinks" $(if ($brokenLinks -eq 0) { $Green } else { $Red })
Write-ColorOutput "Rapport: $OutputFile" $Blue

if ($brokenLinks -eq 0 -and ($results | Where-Object { $_.ValidHtml -and $_.Errors.Count -eq 0 }).Count -eq $results.Count) {
    Write-ColorOutput "`n🎉 VALIDATION RÉUSSIE - Site prêt pour le déploiement!" $Green
} else {
    Write-ColorOutput "`n⚠️ PROBLÈMES DÉTECTÉS - Vérifiez le rapport avant déploiement" $Yellow
}

Write-ColorOutput "`n"
