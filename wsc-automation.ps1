# ========================================
#   AUTOMATION MAÎTRE - WORLD STATE CITY
#   Orchestrateur de tous les outils d'automatisation
# ========================================

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("deploy", "validate", "sync", "monitor", "full", "help")]
    [string]$Action,
    
    [switch]$AutoCommit = $false,
    [switch]$CreateBackup = $false,
    [switch]$Continuous = $false,
    [switch]$Detailed = $false,
    [string]$Message = "",
    [string]$Branch = "main"
)

# Configuration
$SITE_NAME = "World State City"
$SCRIPTS_DIR = $PSScriptRoot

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

function Show-Banner {
    Clear-Host
    Write-ColorOutput "`n" $Reset
    Write-ColorOutput "    ██╗    ██╗ ██████╗ ██████╗ ██╗     ██████╗     ███████╗████████╗ █████╗ ████████╗███████╗" $Cyan
    Write-ColorOutput "    ██║    ██║██╔═══██╗██╔══██╗██║     ██╔══██╗    ██╔════╝╚══██╔══╝██╔══██╗╚══██╔══╝██╔════╝" $Cyan
    Write-ColorOutput "    ██║ █╗ ██║██║   ██║██████╔╝██║     ██║  ██║    ███████╗   ██║   ███████║   ██║   █████╗  " $Cyan
    Write-ColorOutput "    ██║███╗██║██║   ██║██╔══██╗██║     ██║  ██║    ╚════██║   ██║   ██╔══██║   ██║   ██╔══╝  " $Cyan
    Write-ColorOutput "    ╚███╔███╔╝╚██████╔╝██║  ██║███████╗██████╔╝    ███████║   ██║   ██║  ██║   ██║   ███████╗" $Cyan
    Write-ColorOutput "     ╚══╝╚══╝  ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═════╝     ╚══════╝   ╚═╝   ╚═╝  ╚═╝   ╚═╝   ╚══════╝" $Cyan
    Write-ColorOutput "`n" $Reset
    Write-ColorOutput "    🏙️  $SITE_NAME - AUTOMATION SUITE" $Magenta
    Write-ColorOutput "    ================================================" $Magenta
    Write-ColorOutput "    Orchestrateur de déploiement et maintenance" $Blue
    Write-ColorOutput "    Version: 1.0 | $(Get-Date -Format 'yyyy-MM-dd')" $Yellow
    Write-ColorOutput "`n" $Reset
}

function Show-Help {
    Write-ColorOutput "`n📖 GUIDE D'UTILISATION - $SITE_NAME" $Blue
    Write-ColorOutput "================================================" $Blue
    Write-ColorOutput ""
    Write-ColorOutput "🔧 ACTIONS DISPONIBLES:" $Yellow
    Write-ColorOutput ""
    Write-ColorOutput "  deploy     - Déploiement automatisé vers GitHub Pages" $Green
    Write-ColorOutput "  validate   - Validation complète du site web" $Green
    Write-ColorOutput "  sync       - Synchronisation avec le dépôt GitHub" $Green
    Write-ColorOutput "  monitor    - Surveillance du statut du site" $Green
    Write-ColorOutput "  full       - Processus complet (validate + deploy + monitor)" $Green
    Write-ColorOutput "  help       - Afficher cette aide" $Green
    Write-ColorOutput ""
    Write-ColorOutput "⚙️ OPTIONS GÉNÉRALES:" $Yellow
    Write-ColorOutput ""
    Write-ColorOutput "  -AutoCommit     - Commit automatique des changements" $Blue
    Write-ColorOutput "  -CreateBackup   - Créer une sauvegarde avant déploiement" $Blue
    Write-ColorOutput "  -Continuous     - Mode surveillance continue" $Blue
    Write-ColorOutput "  -Detailed       - Affichage détaillé des informations" $Blue
    Write-ColorOutput "  -Message        - Message de commit personnalisé" $Blue
    Write-ColorOutput "  -Branch         - Branche Git cible (défaut: main)" $Blue
    Write-ColorOutput ""
    Write-ColorOutput "📋 EXEMPLES D'UTILISATION:" $Yellow
    Write-ColorOutput ""
    Write-ColorOutput "  .\wsc-automation.ps1 deploy" $Cyan
    Write-ColorOutput "  .\wsc-automation.ps1 validate -Detailed" $Cyan
    Write-ColorOutput "  .\wsc-automation.ps1 sync -AutoCommit -CreateBackup" $Cyan
    Write-ColorOutput "  .\wsc-automation.ps1 monitor -Continuous" $Cyan
    Write-ColorOutput "  .\wsc-automation.ps1 full -Message 'Mise à jour majeure'" $Cyan
    Write-ColorOutput ""
    Write-ColorOutput "🔗 SCRIPT INDIVIDUELS:" $Yellow
    Write-ColorOutput ""
    Write-ColorOutput "  .\auto-deploy.ps1          - Déploiement simple" $Blue
    Write-ColorOutput "  .\site-validator.ps1       - Validation du site" $Blue
    Write-ColorOutput "  .\github-sync.ps1          - Synchronisation GitHub" $Blue
    Write-ColorOutput "  .\status-monitor.ps1       - Surveillance du statut" $Blue
    Write-ColorOutput ""
}

function Invoke-Deploy {
    Write-ColorOutput "`n🚀 DÉPLOIEMENT AUTOMATISÉ" $Green
    Write-ColorOutput "================================================" $Green
    
    $deployArgs = @()
    if ($AutoCommit) { $deployArgs += "-AutoCommit" }
    if ($CreateBackup) { $deployArgs += "-CreateBackup" }
    if ($Message) { $deployArgs += "-Message"; $deployArgs += $Message }
    if ($Branch) { $deployArgs += "-Branch"; $deployArgs += $Branch }
    
    $scriptPath = Join-Path $SCRIPTS_DIR "auto-deploy.ps1"
    if (Test-Path $scriptPath) {
        & $scriptPath @deployArgs
    } else {
        Write-ColorOutput "✗ Script de déploiement non trouvé: $scriptPath" $Red
        return $false
    }
    return $true
}

function Invoke-Validate {
    Write-ColorOutput "`n🔍 VALIDATION DU SITE" $Green
    Write-ColorOutput "================================================" $Green
    
    $validateArgs = @()
    if ($Detailed) { $validateArgs += "-Detailed" }
    
    $scriptPath = Join-Path $SCRIPTS_DIR "site-validator.ps1"
    if (Test-Path $scriptPath) {
        & $scriptPath @validateArgs
    } else {
        Write-ColorOutput "✗ Script de validation non trouvé: $scriptPath" $Red
        return $false
    }
    return $true
}

function Invoke-Sync {
    Write-ColorOutput "`n🔄 SYNCHRONISATION GITHUB" $Green
    Write-ColorOutput "================================================" $Green
    
    $syncArgs = @()
    if ($AutoCommit) { $syncArgs += "-AutoCommit" }
    if ($CreateBackup) { $syncArgs += "-CreateBackup" }
    if ($Branch) { $syncArgs += "-Branch"; $syncArgs += $Branch }
    
    $scriptPath = Join-Path $SCRIPTS_DIR "github-sync.ps1"
    if (Test-Path $scriptPath) {
        & $scriptPath @syncArgs
    } else {
        Write-ColorOutput "✗ Script de synchronisation non trouvé: $scriptPath" $Red
        return $false
    }
    return $true
}

function Invoke-Monitor {
    Write-ColorOutput "`n📊 SURVEILLANCE DU STATUT" $Green
    Write-ColorOutput "================================================" $Green
    
    $monitorArgs = @()
    if ($Continuous) { $monitorArgs += "-Continuous" }
    if ($Detailed) { $monitorArgs += "-GenerateReport" }
    
    $scriptPath = Join-Path $SCRIPTS_DIR "status-monitor.ps1"
    if (Test-Path $scriptPath) {
        & $scriptPath @monitorArgs
    } else {
        Write-ColorOutput "✗ Script de surveillance non trouvé: $scriptPath" $Red
        return $false
    }
    return $true
}

function Invoke-FullProcess {
    Write-ColorOutput "`n🎯 PROCESSUS COMPLET" $Magenta
    Write-ColorOutput "================================================" $Magenta
    Write-ColorOutput "Exécution de tous les processus dans l'ordre optimal" $Blue
    Write-ColorOutput ""
    
    $success = $true
    
    # 1. Validation
    Write-ColorOutput "[1/4] Validation du site..." $Yellow
    if (-not (Invoke-Validate)) {
        Write-ColorOutput "✗ Échec de la validation" $Red
        $success = $false
    }
    
    # 2. Synchronisation
    Write-ColorOutput "`n[2/4] Synchronisation avec GitHub..." $Yellow
    if (-not (Invoke-Sync)) {
        Write-ColorOutput "✗ Échec de la synchronisation" $Red
        $success = $false
    }
    
    # 3. Déploiement
    Write-ColorOutput "`n[3/4] Déploiement..." $Yellow
    if (-not (Invoke-Deploy)) {
        Write-ColorOutput "✗ Échec du déploiement" $Red
        $success = $false
    }
    
    # 4. Surveillance
    Write-ColorOutput "`n[4/4] Surveillance du statut..." $Yellow
    if (-not (Invoke-Monitor)) {
        Write-ColorOutput "✗ Échec de la surveillance" $Red
        $success = $false
    }
    
    if ($success) {
        Write-ColorOutput "`n🎉 PROCESSUS COMPLET TERMINÉ AVEC SUCCÈS!" $Green
    } else {
        Write-ColorOutput "`n⚠️ PROCESSUS COMPLET TERMINÉ AVEC DES ERREURS" $Yellow
    }
    
    return $success
}

# ========================================
#   DÉBUT DU SCRIPT
# ========================================

Show-Banner

# Vérification des prérequis
Write-ColorOutput "🔧 Vérification des prérequis..." $Yellow
$requiredScripts = @("auto-deploy.ps1", "site-validator.ps1", "github-sync.ps1", "status-monitor.ps1")
$missingScripts = @()

foreach ($script in $requiredScripts) {
    $scriptPath = Join-Path $SCRIPTS_DIR $script
    if (Test-Path $scriptPath) {
        Write-ColorOutput "  ✓ $script" $Green
    } else {
        Write-ColorOutput "  ✗ $script" $Red
        $missingScripts += $script
    }
}

if ($missingScripts.Count -gt 0) {
    Write-ColorOutput "`n⚠️ Scripts manquants détectés:" $Yellow
    foreach ($script in $missingScripts) {
        Write-ColorOutput "  - $script" $Red
    }
    Write-ColorOutput "`nAssurez-vous que tous les scripts sont présents dans le répertoire." $Yellow
}

Write-ColorOutput "`n🎯 Action sélectionnée: $Action" $Blue
Write-ColorOutput "================================================" $Blue

# Exécution de l'action
switch ($Action) {
    "deploy" {
        $result = Invoke-Deploy
    }
    "validate" {
        $result = Invoke-Validate
    }
    "sync" {
        $result = Invoke-Sync
    }
    "monitor" {
        $result = Invoke-Monitor
    }
    "full" {
        $result = Invoke-FullProcess
    }
    "help" {
        Show-Help
        $result = $true
    }
    default {
        Write-ColorOutput "✗ Action non reconnue: $Action" $Red
        Show-Help
        $result = $false
    }
}

# Résumé final
if ($Action -ne "help") {
    Write-ColorOutput "`n📋 RÉSUMÉ DE L'EXÉCUTION:" $Blue
    Write-ColorOutput "================================================" $Blue
    Write-ColorOutput "Action: $Action" $Blue
    Write-ColorOutput "Statut: $(if ($result) { 'Succès' } else { 'Échec' })" $(if ($result) { $Green } else { $Red })
    Write-ColorOutput "Heure: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Blue
    
    if ($result) {
        Write-ColorOutput "`n🎉 Opération terminée avec succès!" $Green
    } else {
        Write-ColorOutput "`n⚠️ Opération terminée avec des erreurs" $Yellow
        Write-ColorOutput "Consultez les logs ci-dessus pour plus de détails" $Yellow
    }
}

Write-ColorOutput "`n"
