# 🔐 Système d'Authentification - World State City

## 📋 Vue d'ensemble

Le système d'authentification protège l'accès au site World State City avec une page de connexion sécurisée et une gestion de session avancée.

## 🚀 Fonctionnalités

### ✅ Authentification
- **Page de connexion moderne** avec design responsive
- **Validation des identifiants** en temps réel
- **Gestion des erreurs** avec messages informatifs
- **Animation de chargement** pendant l'authentification

### ✅ Gestion de Session
- **Sessions persistantes** (24h avec "Se souvenir de moi")
- **Sessions temporaires** (8h sans "Se souvenir de moi")
- **Vérification automatique** de l'expiration
- **Déconnexion automatique** en cas d'expiration

### ✅ Sécurité
- **Redirection automatique** vers la page de connexion
- **Protection de toutes les pages** du site
- **Bouton de déconnexion** dans l'en-tête
- **Affichage du nom d'utilisateur** connecté

## 🔑 Identifiants Disponibles

| Identifiant | Mot de passe | Rôle |
|-------------|--------------|------|
| `admin` | `wsc2024` | Administrateur complet |
| `ecowas` | `ecowas2024` | Accès zone ECOWAS |
| `developer` | `dev2024` | Développeur |
| `viewer` | `view2024` | Consultation seule |

## 📁 Fichiers du Système

### `login.html`
- Page de connexion principale
- Interface utilisateur moderne
- Validation des formulaires
- Gestion des erreurs

### `auth.js`
- Script d'authentification global
- Gestion des sessions
- Fonctions utilitaires
- Configuration centralisée

### Modifications dans `index.html`
- Vérification d'authentification au chargement
- Bouton de déconnexion
- Affichage des informations utilisateur

## 🛠️ Utilisation

### Pour les Utilisateurs
1. **Accéder au site** → Redirection automatique vers `login.html`
2. **Saisir les identifiants** → Utiliser un des comptes disponibles
3. **Optionnel** → Cocher "Se souvenir de moi" pour une session de 24h
4. **Se connecter** → Accès au site principal
5. **Se déconnecter** → Bouton "Déconnexion" dans l'en-tête

### Pour les Développeurs

#### Ajouter l'authentification à une nouvelle page :
```html
<script src="auth.js"></script>
```

#### Vérifier l'authentification :
```javascript
if (WSCAuth.isAuthenticated()) {
    // Utilisateur connecté
} else {
    // Redirection automatique vers login.html
}
```

#### Déconnexion programmatique :
```javascript
WSCAuth.logout();
```

## ⚙️ Configuration

### Modifier les identifiants
Éditer le fichier `auth.js` :
```javascript
const VALID_CREDENTIALS = {
    'nouveau_user': 'nouveau_password',
    // ... autres identifiants
};
```

### Modifier la durée des sessions
```javascript
const SESSION_CONFIG = {
    REMEMBER_ME_DURATION: 24 * 60 * 60 * 1000, // 24 heures
    NORMAL_SESSION_DURATION: 8 * 60 * 60 * 1000, // 8 heures
};
```

## 🔒 Sécurité

### ⚠️ Important
- **Ce système est pour la démonstration** - En production, utilisez un système d'authentification sécurisé
- **Les mots de passe sont en clair** - Implémentez le hachage en production
- **Utilisez HTTPS** pour protéger les données en transit
- **Implémentez la validation côté serveur** pour une sécurité renforcée

### Recommandations pour la Production
1. **Backend sécurisé** avec base de données
2. **Hachage des mots de passe** (bcrypt, scrypt)
3. **Tokens JWT** pour les sessions
4. **Validation côté serveur** de toutes les requêtes
5. **Rate limiting** pour éviter les attaques par force brute
6. **Logs de sécurité** pour le monitoring

## 🎨 Personnalisation

### Modifier le design
- **Couleurs** : Modifier les classes Tailwind dans `login.html`
- **Logo** : Remplacer l'icône dans la section logo
- **Messages** : Personnaliser les textes d'erreur et d'information

### Ajouter des fonctionnalités
- **Récupération de mot de passe**
- **Comptes utilisateurs multiples**
- **Permissions par rôle**
- **Audit trail** des connexions

## 🐛 Dépannage

### Problèmes Courants

#### Redirection en boucle
- Vérifier que `auth.js` est bien chargé
- S'assurer que la session n'est pas corrompue

#### Session qui expire trop vite
- Vérifier la configuration `SESSION_CONFIG`
- S'assurer que l'heure système est correcte

#### Bouton de déconnexion non visible
- Vérifier la structure HTML de l'en-tête
- S'assurer que Font Awesome est chargé

### Debug
```javascript
// Vérifier l'état de la session
console.log(WSCAuth.getStoredSession());

// Vérifier l'authentification
console.log(WSCAuth.isAuthenticated());
```

## 📞 Support

Pour toute question ou problème avec le système d'authentification, consultez ce document ou contactez l'équipe de développement.

---

*Système d'authentification World State City - Version 1.0*
