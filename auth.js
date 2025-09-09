/**
 * World State City - Authentication System
 * Système d'authentification pour le projet World State City
 */

// Configuration des identifiants (en production, utilisez un système d'authentification sécurisé)
const VALID_CREDENTIALS = {
    'admin': 'wsc2024',
    'ecowas': 'ecowas2024',
    'developer': 'dev2024',
    'viewer': 'view2024'
};

// Configuration des sessions
const SESSION_CONFIG = {
    REMEMBER_ME_DURATION: 24 * 60 * 60 * 1000, // 24 heures
    NORMAL_SESSION_DURATION: 8 * 60 * 60 * 1000, // 8 heures
    SESSION_KEY: 'wsc_session'
};

// URL de login selon l'environnement (local vs production)
const LOCAL_LOGIN_URL = 'login.html';
const PROD_LOGIN_URL = 'https://giundo09.github.io/DATA-ZONE/login.html';
const LOGIN_URL = (function() {
    try {
        const host = window.location.hostname || '';
        const isFile = window.location.protocol === 'file:';
        const isLocalhost = host === 'localhost' || host === '127.0.0.1';
        const isLan = /^192\.168\.|^10\.|^172\.(1[6-9]|2[0-9]|3[0-1])\./.test(host);
        return (isFile || isLocalhost || isLan) ? LOCAL_LOGIN_URL : PROD_LOGIN_URL;
    } catch (_) {
        return LOCAL_LOGIN_URL;
    }
})();

/**
 * Vérifie si l'utilisateur est authentifié
 * @returns {boolean} True si authentifié, false sinon
 */
function isAuthenticated() {
    const session = getStoredSession();
    if (!session) return false;
    
    // Vérifier si la session est encore valide
    const now = Date.now();
    const maxAge = session.remember ? SESSION_CONFIG.REMEMBER_ME_DURATION : SESSION_CONFIG.NORMAL_SESSION_DURATION;
    
    if ((now - session.timestamp) > maxAge) {
        // Session expirée, la supprimer
        clearSession();
        return false;
    }
    
    return true;
}

/**
 * Récupère la session stockée
 * @returns {Object|null} Session ou null
 */
function getStoredSession() {
    const localSession = localStorage.getItem(SESSION_CONFIG.SESSION_KEY);
    const sessionSession = sessionStorage.getItem(SESSION_CONFIG.SESSION_KEY);
    
    if (localSession) {
        try {
            return JSON.parse(localSession);
        } catch (e) {
            localStorage.removeItem(SESSION_CONFIG.SESSION_KEY);
        }
    }
    
    if (sessionSession) {
        try {
            return JSON.parse(sessionSession);
        } catch (e) {
            sessionStorage.removeItem(SESSION_CONFIG.SESSION_KEY);
        }
    }
    
    return null;
}

/**
 * Supprime la session
 */
function clearSession() {
    localStorage.removeItem(SESSION_CONFIG.SESSION_KEY);
    sessionStorage.removeItem(SESSION_CONFIG.SESSION_KEY);
}

/**
 * Authentifie un utilisateur
 * @param {string} username - Nom d'utilisateur
 * @param {string} password - Mot de passe
 * @returns {boolean} True si authentification réussie
 */
function authenticate(username, password) {
    return VALID_CREDENTIALS[username] === password;
}

/**
 * Crée une session pour l'utilisateur
 * @param {string} username - Nom d'utilisateur
 * @param {boolean} remember - Se souvenir de l'utilisateur
 */
function createSession(username, remember = false) {
    const sessionData = {
        username: username,
        timestamp: Date.now(),
        remember: remember
    };
    
    if (remember) {
        localStorage.setItem(SESSION_CONFIG.SESSION_KEY, JSON.stringify(sessionData));
    } else {
        sessionStorage.setItem(SESSION_CONFIG.SESSION_KEY, JSON.stringify(sessionData));
    }
}

/**
 * Déconnecte l'utilisateur
 */
function logout() {
    clearSession();
    window.location.href = LOGIN_URL;
}

/**
 * Redirige vers la page de connexion si non authentifié
 */
function requireAuth() {
    if (!isAuthenticated()) {
        const nextUrl = encodeURIComponent(window.location.href);
        window.location.href = `${LOGIN_URL}?next=${nextUrl}`;
        return false;
    }
    return true;
}

/**
 * Ajoute un bouton de déconnexion à l'en-tête
 */
function addLogoutButton() {
    // Éviter les doublons
    if (document.querySelector('.logout-btn')) return;

    // Trouver la zone d'en-tête la plus pertinente
    const headerRoot =
        document.querySelector('header .flex.justify-between') ||
        document.querySelector('header .h-16') ||
        document.querySelector('header');

    if (!headerRoot) return;

    // Cibler en priorité le bloc de droite (après le sélecteur de langue)
    const languageSelector = headerRoot.querySelector('.language-selector');
    const controlsContainer = languageSelector?.parentElement || headerRoot;

    const logoutBtn = document.createElement('button');
    logoutBtn.type = 'button';
    logoutBtn.setAttribute('aria-label', 'Déconnexion');
    logoutBtn.className = 'logout-btn px-4 py-2 ml-3 order-last bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors text-sm font-medium';
    logoutBtn.innerHTML = '<i class="fas fa-sign-out-alt mr-2"></i>Déconnexion';
    logoutBtn.addEventListener('click', function (e) {
        e.preventDefault();
        logout();
    });

    // Insérer complètement à droite
    if (languageSelector) {
        languageSelector.insertAdjacentElement('afterend', logoutBtn);
    } else {
        controlsContainer.appendChild(logoutBtn);
    }

    // Ajouter aussi un lien de déconnexion dans le footer si présent
    addFooterLogout();
}

function addFooterLogout() {
    if (document.querySelector('.logout-nav-tab')) return;
    const footerNav = document.querySelector('footer .flex.items-center.space-x-1');
    if (!footerNav) return;
    const a = document.createElement('a');
    a.href = '#';
    a.className = 'logout-nav-tab nav-tab';
    a.textContent = 'Déconnexion';
    a.addEventListener('click', function (e) {
        e.preventDefault();
        logout();
    });
    footerNav.appendChild(a);
}

/**
 * Affiche les informations de l'utilisateur connecté
 */
function showUserInfo() {
    const session = getStoredSession();
    if (session) {
        const userInfo = document.createElement('div');
        userInfo.className = 'user-info text-slate-300 text-sm mr-4';
        userInfo.innerHTML = `<i class="fas fa-user mr-1"></i>${session.username}`;
        
        const header = document.querySelector('header .flex.justify-between, header .flex.items-center.justify-between');
        if (header) {
            header.insertBefore(userInfo, header.firstChild);
        }
    }
}

/**
 * Initialise l'authentification sur la page
 */
function initAuth() {
    // Vérifier l'authentification
    if (!requireAuth()) {
        return;
    }
    
    // Ajouter le bouton de déconnexion
    addLogoutButton();
    
    // Afficher les informations utilisateur
    showUserInfo();
    
    // Ajouter Font Awesome si nécessaire
    if (!document.querySelector('link[href*="font-awesome"]')) {
        const fontAwesome = document.createElement('link');
        fontAwesome.rel = 'stylesheet';
        fontAwesome.href = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css';
        document.head.appendChild(fontAwesome);
    }
}

/**
 * Vérifie périodiquement la validité de la session
 */
function startSessionWatcher() {
    setInterval(() => {
        if (!isAuthenticated()) {
            alert('Votre session a expiré. Vous allez être redirigé vers la page de connexion.');
            window.location.href = 'login.html';
        }
    }, 60000); // Vérifier toutes les minutes
}

// Initialiser automatiquement quand le DOM est chargé
document.addEventListener('DOMContentLoaded', function() {
    // Corriger les chemins d'images contenant des espaces/accents pour l'hébergement statique
    try {
        document.querySelectorAll('img[src]').forEach(function(img) {
            const raw = img.getAttribute('src');
            if (!raw) return;
            const needsEncoding = /[^\w\-./:]/.test(raw);
            if (needsEncoding) {
                const encoded = encodeURI(raw);
                if (encoded !== raw) {
                    img.setAttribute('src', encoded);
                }
            }
        });
    } catch (e) { /* noop */ }

    // Ne pas initialiser sur la page de connexion
    if (!window.location.pathname.includes('login.html')) {
        initAuth();
        startSessionWatcher();
    }
    // Patche openImageModal pour encoder les chemins passés en paramètre
    function patchOpenImageModal() {
        if (typeof window.openImageModal === 'function' && !window.openImageModal.__wscPatched) {
            const original = window.openImageModal;
            const wrapped = function(imageSrc, title) {
                try {
                    const encoded = encodeURI(imageSrc);
                    return original.call(window, encoded, title);
                } catch (_) {
                    return original.apply(window, arguments);
                }
            };
            wrapped.__wscPatched = true;
            window.openImageModal = wrapped;
        }
    }
    patchOpenImageModal();
    window.addEventListener('load', patchOpenImageModal);
    setTimeout(patchOpenImageModal, 500);
});

// Exporter les fonctions pour utilisation externe
window.WSCAuth = {
    isAuthenticated,
    authenticate,
    createSession,
    logout,
    requireAuth,
    addLogoutButton,
    showUserInfo,
    initAuth,
    VALID_CREDENTIALS
};
