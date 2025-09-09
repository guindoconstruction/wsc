# ========================================
#   SYNCHRONISATION GITHUB - WORLD STATE CITY
#   Gestion automatisée des branches et déploiements
# ========================================

param(
    [string]$Branch = "main",
    [switch]$CreateBackup = $false,
    [switch]$AutoCommit = $false,
    [switch]$ForceSync = $false,
    [string]$BackupBranch = "backup-$(Get-Date -Format 'yyyyMMdd-HHmm')"
)

# Configuration
$REPO_NAME = "WORS-STATE-CITY"
$GITHUB_USER = "giundo09"
$REMOTE_URL = "https://github.com/$GITHUB_USER/$REPO_NAME.git"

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

function Invoke-GitCommand {
    param([string]$Command, [string]$Description)
    
    Write-ColorOutput "  $Description..." $Blue
    try {
        $output = Invoke-Expression "git $Command" 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-ColorOutput "    ✓ $Description" $Green
            return $output
        } else {
            throw "Git command failed: $output"
        }
    } catch {
        Write-ColorOutput "    ✗ Erreur: $_" $Red
        return $null
    }
}

function Test-GitStatus {
    $status = git status --porcelain
    if ($status) {
        Write-ColorOutput "  Fichiers modifiés détectés:" $Yellow
        $status | ForEach-Object { Write-ColorOutput "    $_" $Blue }
        return $true
    } else {
        Write-ColorOutput "  ✓ Aucune modification détectée" $Green
        return $false
    }
}

function New-BackupBranch {
    param([string]$BackupName)
    
    Write-ColorOutput "  Création de la branche de sauvegarde: $BackupName" $Yellow
    $result = Invoke-GitCommand "checkout -b $BackupName" "Création branche $BackupName"
    if ($result) {
        $result = Invoke-GitCommand "add ." "Ajout fichiers à la sauvegarde"
        if ($result) {
            $result = Invoke-GitCommand "commit -m 'Backup: $(Get-Date -Format 'yyyy-MM-dd HH:mm')'" "Commit sauvegarde"
            if ($result) {
                $result = Invoke-GitCommand "push origin $BackupName" "Push sauvegarde"
                if ($result) {
                    Write-ColorOutput "  ✓ Sauvegarde créée avec succès" $Green
                    return $true
                }
            }
        }
    }
    return $false
}

function Sync-WithRemote {
    param([string]$TargetBranch)
    
    Write-ColorOutput "  Synchronisation avec le dépôt distant..." $Yellow
    
    # Récupération des dernières modifications
    $result = Invoke-GitCommand "fetch origin" "Récupération modifications distantes"
    if (-not $result) { return $false }
    
    # Vérification des différences
    $diff = git diff HEAD origin/$TargetBranch --name-only
    if ($diff) {
        Write-ColorOutput "  Différences détectées avec origin/$TargetBranch:" $Yellow
        $diff | ForEach-Object { Write-ColorOutput "    $_" $Blue }
        
        if (-not $ForceSync) {
            Write-ColorOutput "  Voulez-vous synchroniser? (y/N): " $Yellow -NoNewline
            $response = Read-Host
            if ($response -ne "y" -and $response -ne "Y") {
                Write-ColorOutput "  Synchronisation annulée" $Yellow
                return $false
            }
        }
        
        # Pull des modifications
        $result = Invoke-GitCommand "pull origin $TargetBranch" "Récupération modifications"
        if (-not $result) { return $false }
    } else {
        Write-ColorOutput "  ✓ Aucune différence avec le dépôt distant" $Green
    }
    
    return $true
}

function Deploy-ToGitHub {
    param([string]$TargetBranch)
    
    Write-ColorOutput "  Déploiement vers GitHub..." $Yellow
    
    # Ajout des fichiers
    $result = Invoke-GitCommand "add ." "Ajout fichiers modifiés"
    if (-not $result) { return $false }
    
    # Commit automatique si activé
    if ($AutoCommit) {
        $commitMessage = "Auto-sync: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        $result = Invoke-GitCommand "commit -m '$commitMessage'" "Commit automatique"
        if (-not $result) { return $false }
    } else {
        # Vérification des changements à commiter
        $staged = git diff --cached --name-only
        if ($staged) {
            Write-ColorOutput "  Fichiers prêts pour commit:" $Yellow
            $staged | ForEach-Object { Write-ColorOutput "    $_" $Blue }
            
            Write-ColorOutput "  Voulez-vous commiter ces changements? (y/N): " $Yellow -NoNewline
            $response = Read-Host
            if ($response -eq "y" -or $response -eq "Y") {
                Write-ColorOutput "  Message de commit: " $Yellow -NoNewline
                $commitMessage = Read-Host
                if (-not $commitMessage) {
                    $commitMessage = "Update: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
                }
                $result = Invoke-GitCommand "commit -m '$commitMessage'" "Commit manuel"
                if (-not $result) { return $false }
            }
        }
    }
    
    # Push vers GitHub
    $result = Invoke-GitCommand "push origin $TargetBranch" "Push vers GitHub"
    if (-not $result) { return $false }
    
    return $true
}

function Show-RepositoryInfo {
    Write-ColorOutput "`n📊 INFORMATIONS DU DÉPÔT:" $Cyan
    Write-ColorOutput "================================================" $Cyan
    
    # Branche actuelle
    $currentBranch = git branch --show-current
    Write-ColorOutput "Branche actuelle: $currentBranch" $Blue
    
    # Dernier commit
    $lastCommit = git log -1 --pretty=format:"%h - %an, %ar : %s"
    Write-ColorOutput "Dernier commit: $lastCommit" $Blue
    
    # Statut des fichiers
    $status = git status --porcelain
    if ($status) {
        Write-ColorOutput "Fichiers modifiés: $($status.Count)" $Yellow
    } else {
        Write-ColorOutput "Fichiers modifiés: Aucun" $Green
    }
    
    # URL du dépôt
    $remoteUrl = git remote get-url origin
    Write-ColorOutput "Dépôt distant: $remoteUrl" $Blue
    
    # URL du site
    $siteUrl = "https://$GITHUB_USER.github.io/$REPO_NAME/"
    Write-ColorOutput "Site web: $siteUrl" $Blue
}

# ========================================
#   DÉBUT DU SCRIPT
# ========================================

Write-ColorOutput "`n🔄 SYNCHRONISATION GITHUB - $REPO_NAME" $Magenta
Write-ColorOutput "================================================" $Magenta
Write-ColorOutput "Démarrage: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow
Write-ColorOutput "Branche cible: $Branch" $Blue
Write-ColorOutput ""

# Vérification de l'environnement Git
Write-ColorOutput "[1/5] Vérification de l'environnement Git..." $Yellow
if (-not (Test-Path ".git")) {
    Write-ColorOutput "✗ Dépôt Git non initialisé" $Red
    Write-ColorOutput "Initialisation du dépôt..." $Yellow
    Invoke-GitCommand "init" "Initialisation Git"
    Invoke-GitCommand "remote add origin $REMOTE_URL" "Ajout remote origin"
}

# Vérification de la branche
$currentBranch = git branch --show-current
if ($currentBranch -ne $Branch) {
    Write-ColorOutput "  Changement vers la branche $Branch..." $Yellow
    $result = Invoke-GitCommand "checkout $Branch" "Changement de branche"
    if (-not $result) {
        Write-ColorOutput "  Création de la branche $Branch..." $Yellow
        $result = Invoke-GitCommand "checkout -b $Branch" "Création branche $Branch"
    }
}

# Sauvegarde si demandée
if ($CreateBackup) {
    Write-ColorOutput "`n[2/5] Création de sauvegarde..." $Yellow
    if (-not (New-BackupBranch $BackupBranch)) {
        Write-ColorOutput "✗ Échec de la sauvegarde" $Red
        exit 1
    }
    Invoke-GitCommand "checkout $Branch" "Retour à la branche principale"
} else {
    Write-ColorOutput "`n[2/5] Sauvegarde ignorée" $Yellow
}

# Vérification des modifications locales
Write-ColorOutput "`n[3/5] Vérification des modifications locales..." $Yellow
$hasChanges = Test-GitStatus

# Synchronisation avec le dépôt distant
Write-ColorOutput "`n[4/5] Synchronisation avec le dépôt distant..." $Yellow
if (-not (Sync-WithRemote $Branch)) {
    Write-ColorOutput "✗ Échec de la synchronisation" $Red
    exit 1
}

# Déploiement
Write-ColorOutput "`n[5/5] Déploiement vers GitHub..." $Yellow
if ($hasChanges -or $AutoCommit) {
    if (-not (Deploy-ToGitHub $Branch)) {
        Write-ColorOutput "✗ Échec du déploiement" $Red
        exit 1
    }
} else {
    Write-ColorOutput "  Aucune modification à déployer" $Yellow
}

# Informations finales
Show-RepositoryInfo

Write-ColorOutput "`n🎉 SYNCHRONISATION TERMINÉE AVEC SUCCÈS!" $Green
Write-ColorOutput "================================================" $Green
Write-ColorOutput "Site disponible sur: https://$GITHUB_USER.github.io/$REPO_NAME/" $Blue
Write-ColorOutput "Synchronisation terminée: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" $Yellow

if ($CreateBackup) {
    Write-ColorOutput "Sauvegarde créée: $BackupBranch" $Blue
}

Write-ColorOutput "`n"
