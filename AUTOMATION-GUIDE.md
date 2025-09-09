# 🤖 Guide d'Automatisation - World State City

## 🏙️ Vue d'Ensemble

Ce guide présente la suite d'automatisation complète pour la gestion et le déploiement du site **World State City** sur GitHub Pages. Tous les processus sont automatisés pour simplifier la maintenance et assurer la qualité du site.

## 📁 Structure des Scripts

```
├── wsc-automation.ps1      # 🎯 Script maître (orchestrateur)
├── auto-deploy.ps1         # 🚀 Déploiement automatisé
├── site-validator.ps1      # 🔍 Validation du site
├── github-sync.ps1         # 🔄 Synchronisation GitHub
├── status-monitor.ps1      # 📊 Surveillance du statut
├── deploy-github-pages.bat # ⚡ Script de déploiement rapide
└── AUTOMATION-GUIDE.md     # 📖 Ce guide
```

## 🚀 Démarrage Rapide

### Installation
1. **Téléchargez tous les scripts** dans le répertoire de votre projet
2. **Ouvrez PowerShell** en tant qu'administrateur
3. **Naviguez vers le répertoire** du projet
4. **Exécutez le script maître** :

```powershell
.\wsc-automation.ps1 help
```

### Première Utilisation
```powershell
# Validation complète du site
.\wsc-automation.ps1 validate -Detailed

# Déploiement avec sauvegarde
.\wsc-automation.ps1 deploy -CreateBackup -AutoCommit

# Processus complet
.\wsc-automation.ps1 full -Message "Mise à jour initiale"
```

## 🎯 Script Maître - `wsc-automation.ps1`

### Actions Disponibles

| Action | Description | Utilisation |
|--------|-------------|-------------|
| `deploy` | Déploiement vers GitHub Pages | `.\wsc-automation.ps1 deploy` |
| `validate` | Validation complète du site | `.\wsc-automation.ps1 validate -Detailed` |
| `sync` | Synchronisation avec GitHub | `.\wsc-automation.ps1 sync -AutoCommit` |
| `monitor` | Surveillance du statut | `.\wsc-automation.ps1 monitor -Continuous` |
| `full` | Processus complet | `.\wsc-automation.ps1 full` |
| `help` | Aide et documentation | `.\wsc-automation.ps1 help` |

### Options Avancées

| Option | Description | Exemple |
|--------|-------------|---------|
| `-AutoCommit` | Commit automatique | `.\wsc-automation.ps1 deploy -AutoCommit` |
| `-CreateBackup` | Créer une sauvegarde | `.\wsc-automation.ps1 sync -CreateBackup` |
| `-Continuous` | Mode continu | `.\wsc-automation.ps1 monitor -Continuous` |
| `-Detailed` | Affichage détaillé | `.\wsc-automation.ps1 validate -Detailed` |
| `-Message` | Message personnalisé | `.\wsc-automation.ps1 deploy -Message "Fix navigation"` |
| `-Branch` | Branche cible | `.\wsc-automation.ps1 sync -Branch "develop"` |

## 🔧 Scripts Individuels

### 1. 🚀 Auto-Deploy (`auto-deploy.ps1`)

**Fonction** : Déploiement automatisé avec validation

```powershell
# Déploiement simple
.\auto-deploy.ps1

# Déploiement avec options
.\auto-deploy.ps1 -Message "Nouvelle fonctionnalité" -AutoCommit -CreateBackup

# Déploiement forcé (ignore les erreurs)
.\auto-deploy.ps1 -Force -SkipTests
```

**Fonctionnalités** :
- ✅ Vérification des fichiers critiques
- ✅ Test des liens HTML
- ✅ Validation des zones
- ✅ Commit et push automatiques
- ✅ Test de disponibilité du site

### 2. 🔍 Site Validator (`site-validator.ps1`)

**Fonction** : Validation complète du site web

```powershell
# Validation standard
.\site-validator.ps1

# Validation détaillée avec rapport
.\site-validator.ps1 -Detailed -OutputFile "rapport-validation.html"

# Validation avec correction automatique
.\site-validator.ps1 -FixLinks
```

**Fonctionnalités** :
- ✅ Validation HTML
- ✅ Test des liens internes/externes
- ✅ Vérification des ressources (CSS, JS, images)
- ✅ Génération de rapports HTML
- ✅ Détection des erreurs

### 3. 🔄 GitHub Sync (`github-sync.ps1`)

**Fonction** : Synchronisation avancée avec GitHub

```powershell
# Synchronisation simple
.\github-sync.ps1

# Synchronisation avec sauvegarde
.\github-sync.ps1 -CreateBackup -AutoCommit

# Synchronisation sur une branche spécifique
.\github-sync.ps1 -Branch "develop" -ForceSync
```

**Fonctionnalités** :
- ✅ Gestion des branches
- ✅ Création de sauvegardes
- ✅ Résolution des conflits
- ✅ Synchronisation bidirectionnelle
- ✅ Informations détaillées du dépôt

### 4. 📊 Status Monitor (`status-monitor.ps1`)

**Fonction** : Surveillance du statut du site

```powershell
# Vérification ponctuelle
.\status-monitor.ps1

# Surveillance continue
.\status-monitor.ps1 -Continuous -IntervalSeconds 300

# Génération de rapport
.\status-monitor.ps1 -GenerateReport
```

**Fonctionnalités** :
- ✅ Test de disponibilité
- ✅ Mesure des temps de réponse
- ✅ Surveillance continue
- ✅ Alertes automatiques
- ✅ Rapports de performance

## 📋 Workflows Recommandés

### 🔄 Workflow de Développement Quotidien

```powershell
# 1. Validation avant modification
.\wsc-automation.ps1 validate

# 2. Synchronisation avec le dépôt
.\wsc-automation.ps1 sync -CreateBackup

# 3. Déploiement après modification
.\wsc-automation.ps1 deploy -Message "Ajout nouvelle zone"

# 4. Vérification du statut
.\wsc-automation.ps1 monitor
```

### 🚀 Workflow de Déploiement de Production

```powershell
# Processus complet automatisé
.\wsc-automation.ps1 full -Message "Release v1.2.0" -CreateBackup
```

### 🔍 Workflow de Maintenance

```powershell
# Validation approfondie
.\site-validator.ps1 -Detailed -FixLinks

# Surveillance continue pendant 1 heure
.\status-monitor.ps1 -Continuous -IntervalSeconds 60
```

## ⚙️ Configuration

### Variables d'Environnement

Les scripts utilisent les variables suivantes (modifiables dans chaque script) :

```powershell
# Configuration GitHub
$GITHUB_USER = "giundo09"
$REPO_NAME = "WORS-STATE-CITY"
$SITE_URL = "https://giundo09.github.io/WORS-STATE-CITY/"

# Configuration des tests
$CRITICAL_PAGES = @(
    "https://giundo09.github.io/WORS-STATE-CITY/",
    "https://giundo09.github.io/WORS-STATE-CITY/world-state-city.html",
    # ... autres pages critiques
)
```

### Personnalisation

1. **Modifiez les URLs** dans les scripts selon votre configuration
2. **Ajustez les pages critiques** pour la surveillance
3. **Configurez les intervalles** de surveillance selon vos besoins
4. **Personnalisez les messages** de commit par défaut

## 🚨 Gestion des Erreurs

### Codes de Sortie

| Code | Signification | Action |
|------|---------------|--------|
| 0 | Succès | Aucune action requise |
| 1 | Erreur critique | Vérifier les logs |
| 2 | Avertissement | Vérifier la configuration |

### Logs et Rapports

- **Logs** : Sauvegardés dans `site-status.log`
- **Rapports HTML** : Générés automatiquement
- **Rapports de validation** : `site-validation-report.html`
- **Rapports de statut** : `status-report-YYYYMMDD-HHMM.html`

### Résolution des Problèmes Courants

#### ❌ Erreur : "Git n'est pas initialisé"
```powershell
git init
git remote add origin https://github.com/giundo09/WORS-STATE-CITY.git
```

#### ❌ Erreur : "Scripts manquants"
Vérifiez que tous les fichiers `.ps1` sont présents dans le répertoire.

#### ❌ Erreur : "Permissions insuffisantes"
Exécutez PowerShell en tant qu'administrateur.

#### ❌ Erreur : "Site non accessible"
Vérifiez la configuration GitHub Pages et attendez quelques minutes.

## 📊 Monitoring et Alertes

### Surveillance Continue

```powershell
# Surveillance 24/7 avec alertes
.\status-monitor.ps1 -Continuous -IntervalSeconds 300
```

### Métriques Surveillées

- ✅ **Disponibilité** : Statut HTTP des pages
- ✅ **Performance** : Temps de réponse
- ✅ **Intégrité** : Validation des liens
- ✅ **Ressources** : Chargement des CSS/JS

### Alertes Automatiques

- 🚨 **Pages en erreur** : Notification immédiate
- ⚠️ **Temps de réponse élevé** : Alerte si > 5 secondes
- 🔍 **Liens cassés** : Détection automatique
- 📊 **Rapports quotidiens** : Génération automatique

## 🎯 Bonnes Pratiques

### ✅ À Faire

- **Toujours valider** avant de déployer
- **Créer des sauvegardes** pour les modifications importantes
- **Utiliser des messages de commit** descriptifs
- **Surveiller régulièrement** le statut du site
- **Tester sur différentes branches** avant la production

### ❌ À Éviter

- **Déployer sans validation**
- **Ignorer les erreurs** de validation
- **Utiliser des messages de commit** vides
- **Oublier de synchroniser** avec le dépôt distant
- **Négliger la surveillance** du site

## 🔗 Liens Utiles

- **Site Web** : https://giundo09.github.io/WORS-STATE-CITY/
- **Dépôt GitHub** : https://github.com/giundo09/WORS-STATE-CITY
- **Documentation GitHub Pages** : https://docs.github.com/en/pages
- **PowerShell Documentation** : https://docs.microsoft.com/en-us/powershell/

## 📞 Support

### En Cas de Problème

1. **Consultez les logs** générés par les scripts
2. **Vérifiez la configuration** GitHub Pages
3. **Testez les scripts individuellement**
4. **Consultez ce guide** pour les solutions courantes

### Améliorations Futures

- 🔄 **Intégration CI/CD** avec GitHub Actions
- 📱 **Notifications push** pour les alertes
- 🌐 **Tests multi-navigateurs** automatisés
- 📈 **Analytics** et métriques avancées

---

**🎉 Félicitations !** Vous disposez maintenant d'une suite d'automatisation complète pour gérer votre site World State City de manière professionnelle et efficace.
