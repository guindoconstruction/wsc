# World State City - GitHub Pages

## 🏙️ Site Web du Projet World State City

Ce site présente le projet de développement urbain "World State City" - une métropole intelligente du futur.

### 📁 Structure du Site

```
├── index.html                    # Page d'accueil (redirection automatique)
├── world-state-city.html         # Page principale du site
├── site-background.css          # Styles de fond du site
├── auth.js                      # Script d'authentification
│
├── zone-*.html                  # Pages des différentes zones
│   ├── zone-residentielle.html
│   ├── zone-commerciale.html
│   ├── zone-logistique.html
│   ├── zone-ecowas.html
│   ├── zone-touristique.html
│   └── zone-marina.html
│
├── plans-*.html                 # Pages des plans par zone
├── timeline-*.html              # Pages des timelines par zone
├── couts-*.html                 # Pages des coûts par zone
├── financier-*.html             # Pages financières par zone
├── esg-*.html                   # Pages ESG par zone
│
└── zone/                        # Dossier des images
    ├── master-plan.jpg
    ├── arriere-plan-site.png
    └── [dossiers par zone]/
```

### 🚀 Déploiement GitHub Pages

1. **Commitez vos changements :**
   ```bash
   git add .
   git commit -m "Fix GitHub Pages navigation"
   ```

2. **Poussez vers GitHub :**
   ```bash
   git push origin main
   ```

3. **Votre site sera disponible sur :**
   ```
   https://giundo09.github.io/WORS-STATE-CITY/
   ```

### 🔧 Fonctionnalités

- **Redirection automatique** : `index.html` redirige vers `world-state-city.html`
- **Navigation multilingue** : Français, Anglais, Espagnol
- **Design responsive** : Compatible mobile et desktop
- **Images interactives** : Zoom et navigation sur les plans
- **Interface moderne** : Design sombre avec Tailwind CSS

### 📱 Navigation

Le site propose une navigation intuitive entre :
- **Page principale** : Vue d'ensemble du projet
- **Zones** : Détails de chaque zone de développement
- **Plans** : Plans techniques et visuels
- **Timeline** : Calendrier de développement
- **Coûts** : Analyse financière
- **ESG** : Impact environnemental et social

### 🎨 Design

- **Thème sombre** avec arrière-plan personnalisé
- **Couleurs** : Palette bleu/slate pour un look professionnel
- **Typographie** : Police Inter pour une lisibilité optimale
- **Animations** : Transitions fluides et effets hover

### 🔍 Résolution des Problèmes

Si le site ne se charge pas correctement :

1. Vérifiez que tous les fichiers sont présents
2. Assurez-vous que `index.html` redirige vers `world-state-city.html`
3. Vérifiez que les images dans le dossier `zone/` sont accessibles
4. Utilisez le script `deploy-github-pages.bat` pour vérifier la structure

### 📞 Support

Pour toute question ou problème, vérifiez d'abord :
- La console du navigateur pour les erreurs JavaScript
- Les outils de développement pour les ressources manquantes
- La structure des fichiers selon ce README
