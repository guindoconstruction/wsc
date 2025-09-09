# ========================================
#   MONITEUR DE STATUT - WORLD STATE CITY
#   Surveillance automatisée du site web
# ========================================

param(
    [switch]$Continuous = $false,
    [int]$IntervalSeconds = 300,
    [switch]$GenerateReport = $false,
    [string]$LogFile = "site-status.log"
)

# Configuration
$SITE_URL = "https://giundo09.github.io/WORS-STATE-CITY/"
$SITE_NAME = "World State City"
$CRITICAL_PAGES = @(
    "https://giundo09.github.io/WORS-STATE-CITY/",
    "https://giundo09.github.io/WORS-STATE-CITY/world-state-city.html",
    "https://giundo09.github.io/WORS-STATE-CITY/zone-residentielle.html",
    "https://giundo09.github.io/WORS-STATE-CITY/zone-commerciale.html"
)

# Couleurs
$Green = "`e[32m"
$Red = "`e[31m"
$Yellow = "`e[33m"
$Blue = "`e[34m"
$Cyan = "`e[36m"
$Magenta = "`e[35m"
$Reset = "`e[0m"

function Write-ColorOutput {
    param([string]$Message, [string]$Color = $Reset)
    Write-Host "$Color$Message$Reset"
}

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "[$timestamp] [$Level] $Message"
    Add-Content -Path $LogFile -Value $logEntry
}

function Test-WebsiteHealth {
    param([string]$Url)
    
    $result = @{
        Url = $Url
        Status = "Unknown"
        ResponseTime = 0
        Error = $null
        Timestamp = Get-Date
    }
    
    try {
        $stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
        $response = Invoke-WebRequest -Uri $Url -TimeoutSec 30 -UseBasicParsing
        $stopwatch.Stop()
        
        $result.ResponseTime = $stopwatch.ElapsedMilliseconds
        $result.Status = $response.StatusCode
        
        # Vérifications supplémentaires
        if ($response.StatusCode -eq 200) {
            $content = $response.Content
            
            # Vérification de la redirection
            if ($Url -eq $SITE_URL -and $content -notmatch "world-state-city") {
                $result.Error = "Redirection non fonctionnelle"
                $result.Status = "Warning"
            }
            
            # Vérification des ressources critiques
            if ($content -notmatch "tailwindcss" -and $content -notmatch "site-background.css") {
                $result.Error = "Ressources CSS manquantes"
                $result.Status = "Warning"
            }
        }
        
    } catch {
        $result.Error = $_.Exception.Message
        $result.Status = "Error"
    }
    
    return $result
}

function Show-StatusDashboard {
    param([array]$Results)
    
    Clear-Host
    Write-ColorOutput "`n📊 MONITEUR DE STATUT - $SITE_NAME" $Cyan
    Write-ColorOutput "================================================" $Cyan
    Write-ColorOutput "Dernière vérification: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow
    Write-ColorOutput ""
    
    $totalPages = $Results.Count
    $healthyPages = ($Results | Where-Object { $_.Status -eq 200 }).Count
    $warningPages = ($Results | Where-Object { $_.Status -eq "Warning" }).Count
    $errorPages = ($Results | Where-Object { $_.Status -eq "Error" }).Count
    
    # Statistiques générales
    Write-ColorOutput "📈 STATISTIQUES GÉNÉRALES:" $Blue
    Write-ColorOutput "  Pages totales: $totalPages" $Blue
    Write-ColorOutput "  Pages saines: $healthyPages" $Green
    Write-ColorOutput "  Pages avec avertissements: $warningPages" $Yellow
    Write-ColorOutput "  Pages en erreur: $errorPages" $Red
    Write-ColorOutput ""
    
    # Détails par page
    Write-ColorOutput "📋 DÉTAILS PAR PAGE:" $Blue
    foreach ($result in $Results) {
        $statusColor = switch ($result.Status) {
            200 { $Green }
            "Warning" { $Yellow }
            "Error" { $Red }
            default { $Blue }
        }
        
        $statusText = switch ($result.Status) {
            200 { "✓ OK" }
            "Warning" { "⚠ WARNING" }
            "Error" { "✗ ERROR" }
            default { "? UNKNOWN" }
        }
        
        Write-ColorOutput "  $statusText $($result.Url)" $statusColor
        Write-ColorOutput "    Temps de réponse: $($result.ResponseTime)ms" $Blue
        
        if ($result.Error) {
            Write-ColorOutput "    Erreur: $($result.Error)" $Red
        }
        Write-ColorOutput ""
    }
    
    # Temps de réponse moyen
    $avgResponseTime = ($Results | Where-Object { $_.ResponseTime -gt 0 } | Measure-Object -Property ResponseTime -Average).Average
    if ($avgResponseTime) {
        Write-ColorOutput "⏱️ Temps de réponse moyen: $([math]::Round($avgResponseTime, 2))ms" $Blue
    }
    
    Write-ColorOutput ""
}

function Generate-StatusReport {
    param([array]$Results)
    
    $reportHtml = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rapport de Statut - $SITE_NAME</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 20px; background: #f5f5f5; }
        .container { max-width: 1200px; margin: 0 auto; background: white; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; border-radius: 8px 8px 0 0; }
        .content { padding: 30px; }
        .status-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .status-card { background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .status-ok { border-left: 4px solid #28a745; }
        .status-warning { border-left: 4px solid #ffc107; }
        .status-error { border-left: 4px solid #dc3545; }
        .status-number { font-size: 2em; font-weight: bold; }
        .status-ok .status-number { color: #28a745; }
        .status-warning .status-number { color: #ffc107; }
        .status-error .status-number { color: #dc3545; }
        .page-details { margin-top: 30px; }
        .page-item { background: #f8f9fa; padding: 15px; margin: 10px 0; border-radius: 5px; border-left: 4px solid #007bff; }
        .page-url { font-weight: bold; color: #495057; }
        .page-status { float: right; padding: 5px 10px; border-radius: 15px; font-size: 0.8em; }
        .timestamp { text-align: center; color: #6c757d; margin-top: 30px; padding-top: 20px; border-top: 1px solid #dee2e6; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📊 $SITE_NAME</h1>
            <h2>Rapport de Statut du Site Web</h2>
            <p>Surveillance automatisée de la disponibilité et des performances</p>
        </div>
        
        <div class="content">
"@

    # Statistiques
    $totalPages = $Results.Count
    $healthyPages = ($Results | Where-Object { $_.Status -eq 200 }).Count
    $warningPages = ($Results | Where-Object { $_.Status -eq "Warning" }).Count
    $errorPages = ($Results | Where-Object { $_.Status -eq "Error" }).Count
    $avgResponseTime = ($Results | Where-Object { $_.ResponseTime -gt 0 } | Measure-Object -Property ResponseTime -Average).Average

    $reportHtml += @"
            <div class="status-grid">
                <div class="status-card status-ok">
                    <div class="status-number">$healthyPages</div>
                    <div>Pages Saines</div>
                </div>
                <div class="status-card status-warning">
                    <div class="status-number">$warningPages</div>
                    <div>Avertissements</div>
                </div>
                <div class="status-card status-error">
                    <div class="status-number">$errorPages</div>
                    <div>Erreurs</div>
                </div>
                <div class="status-card">
                    <div class="status-number">$([math]::Round($avgResponseTime, 0))ms</div>
                    <div>Temps Moyen</div>
                </div>
            </div>
            
            <div class="page-details">
                <h3>Détails par Page</h3>
"@

    foreach ($result in $Results) {
        $statusClass = switch ($result.Status) {
            200 { "status-ok" }
            "Warning" { "status-warning" }
            "Error" { "status-error" }
            default { "" }
        }
        
        $statusText = switch ($result.Status) {
            200 { "✓ OK" }
            "Warning" { "⚠ WARNING" }
            "Error" { "✗ ERROR" }
            default { "? UNKNOWN" }
        }
        
        $reportHtml += @"
                <div class="page-item">
                    <span class="page-url">$($result.Url)</span>
                    <span class="page-status $statusClass">$statusText</span>
                    <div style="margin-top: 10px;">
                        <strong>Temps de réponse:</strong> $($result.ResponseTime)ms
"@

        if ($result.Error) {
            $reportHtml += "<br><strong>Erreur:</strong> $($result.Error)"
        }
        
        $reportHtml += @"
                    </div>
                </div>
"@
    }

    $reportHtml += @"
            </div>
            
            <div class="timestamp">
                Rapport généré le $(Get-Date -Format 'dd/MM/yyyy à HH:mm:ss')
            </div>
        </div>
    </div>
</body>
</html>
"@

    return $reportHtml
}

# ========================================
#   DÉBUT DU SCRIPT
# ========================================

Write-ColorOutput "`n📊 MONITEUR DE STATUT - $SITE_NAME" $Cyan
Write-ColorOutput "================================================" $Cyan
Write-ColorOutput "Démarrage: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow
Write-ColorOutput "URL du site: $SITE_URL" $Blue
Write-ColorOutput ""

# Initialisation du log
Write-Log "Démarrage du moniteur de statut"

do {
    Write-ColorOutput "🔍 Vérification du statut du site..." $Yellow
    
    $results = @()
    foreach ($url in $CRITICAL_PAGES) {
        Write-ColorOutput "  Test de $url..." $Blue
        $result = Test-WebsiteHealth $url
        $results += $result
        
        # Log du résultat
        $logMessage = "$($result.Url) - Status: $($result.Status) - Response: $($result.ResponseTime)ms"
        if ($result.Error) {
            $logMessage += " - Error: $($result.Error)"
        }
        Write-Log $logMessage
        
        # Affichage du résultat
        $statusColor = switch ($result.Status) {
            200 { $Green }
            "Warning" { $Yellow }
            "Error" { $Red }
            default { $Blue }
        }
        Write-ColorOutput "    $($result.Status) - $($result.ResponseTime)ms" $statusColor
    }
    
    # Affichage du tableau de bord
    Show-StatusDashboard $results
    
    # Génération du rapport si demandé
    if ($GenerateReport) {
        Write-ColorOutput "📄 Génération du rapport..." $Yellow
        $reportHtml = Generate-StatusReport $results
        $reportFile = "status-report-$(Get-Date -Format 'yyyyMMdd-HHmm').html"
        $reportHtml | Out-File -FilePath $reportFile -Encoding UTF8
        Write-ColorOutput "✓ Rapport généré: $reportFile" $Green
    }
    
    # Vérification des alertes
    $errorCount = ($results | Where-Object { $_.Status -eq "Error" }).Count
    if ($errorCount -gt 0) {
        Write-ColorOutput "🚨 ALERTE: $errorCount page(s) en erreur!" $Red
        Write-Log "ALERTE: $errorCount page(s) en erreur" "ERROR"
    }
    
    if ($Continuous) {
        Write-ColorOutput "`n⏰ Prochaine vérification dans $IntervalSeconds secondes..." $Yellow
        Write-ColorOutput "Appuyez sur Ctrl+C pour arrêter" $Blue
        Start-Sleep -Seconds $IntervalSeconds
    }
    
} while ($Continuous)

Write-ColorOutput "`n✅ Vérification terminée" $Green
Write-Log "Vérification terminée"

if (-not $Continuous) {
    Write-ColorOutput "`n💡 Pour une surveillance continue, utilisez: .\status-monitor.ps1 -Continuous" $Blue
}

Write-ColorOutput "`n"
