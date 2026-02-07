# 📹 Guide d'Utilisation de la Caméra

## ✅ Caméra Web Activée !

La caméra est maintenant **fonctionnelle** dans votre application Robot Assistant !

---

## 🎯 Comment Utiliser la Caméra

### 1. Accéder à la Détection de Chute
1. Ouvrir l'application
2. Cliquer sur l'onglet **🚨 Chute** (2ème icône en bas)

### 2. Activer la Surveillance
1. Cliquer sur le bouton **"Démarrer surveillance"**
2. Le navigateur va demander l'autorisation d'accès à la caméra
3. Cliquer sur **"Autoriser"**

### 3. Voir le Flux Vidéo
- ✅ La caméra s'active automatiquement
- ✅ Vous voyez le flux vidéo en temps réel
- ✅ Badge "EN DIRECT" en haut à gauche

---

## 🔧 Autoriser l'Accès à la Caméra

### Sur Chrome

#### Première Fois
Quand vous activez la surveillance, Chrome affiche :
```
┌─────────────────────────────────────┐
│ localhost veut utiliser votre      │
│ caméra                              │
│                                     │
│  [Bloquer]  [Autoriser]            │
└─────────────────────────────────────┘
```
👉 **Cliquez sur "Autoriser"**

#### Si Vous Avez Bloqué par Erreur
1. Cliquer sur l'icône 🔒 ou 🎥 dans la barre d'adresse
2. Trouver "Caméra"
3. Sélectionner "Autoriser"
4. Recharger la page (F5)

#### Vérifier les Permissions
1. Aller dans `chrome://settings/content/camera`
2. Vérifier que localhost est autorisé
3. Si bloqué, le retirer de la liste des sites bloqués

---

## 🎬 Démonstration Complète

### Scénario : Test de Détection de Chute avec Caméra

1. **Lancer l'app**
   ```bash
   flutter run -d chrome
   ```

2. **Aller dans Détection de Chute** 🚨
   - Cliquer sur le 2ème onglet

3. **Démarrer la surveillance**
   - Cliquer sur "Démarrer surveillance"
   - Autoriser l'accès caméra
   - ✅ Le flux vidéo apparaît

4. **Observer**
   - Badge "EN DIRECT" rouge
   - Votre visage dans la caméra
   - Statut : "Normal" (vert)

5. **Tester une chute**
   - Cliquer sur "Test"
   - Observer le changement de statut
   - Compte à rebours démarre

---

## 🔍 États de la Caméra

### 🟢 Caméra Active
```
┌─────────────────────────────────────┐
│  [Flux vidéo en temps réel]        │
│                                     │
│  🔴 EN DIRECT                       │
│                                     │
└─────────────────────────────────────┘
```

### ⚪ Caméra Désactivée
```
┌─────────────────────────────────────┐
│         📹                          │
│    Caméra désactivée                │
└─────────────────────────────────────┘
```

### ⏳ Initialisation
```
┌─────────────────────────────────────┐
│         ⏳                          │
│  Initialisation de la caméra...    │
└─────────────────────────────────────┘
```

### ❌ Erreur
```
┌─────────────────────────────────────┐
│         ⚠️                          │
│  Erreur d'accès à la caméra        │
│  Autorisez l'accès dans Chrome     │
│                                     │
│      [Réessayer]                    │
└─────────────────────────────────────┘
```

---

## 🐛 Résolution de Problèmes

### Problème 1 : La caméra ne s'affiche pas

**Causes possibles** :
- Permission refusée
- Caméra utilisée par une autre application
- Navigateur non compatible

**Solutions** :
1. Vérifier les permissions Chrome
2. Fermer les autres apps utilisant la caméra (Zoom, Teams, etc.)
3. Utiliser Chrome (recommandé) ou Edge
4. Recharger la page (F5)

### Problème 2 : Message "Autoriser l'accès à la caméra"

**Solution** :
1. Cliquer sur l'icône caméra 🎥 dans la barre d'adresse
2. Sélectionner "Toujours autoriser"
3. Recharger la page

### Problème 3 : Écran noir

**Solutions** :
1. Vérifier que la caméra fonctionne (tester avec une autre app)
2. Vérifier l'éclairage de la pièce
3. Arrêter et redémarrer la surveillance
4. Recharger l'application

### Problème 4 : "Caméra déjà utilisée"

**Solution** :
1. Fermer tous les onglets utilisant la caméra
2. Fermer Zoom, Teams, Skype, etc.
3. Relancer l'application

---

## 🔐 Sécurité et Confidentialité

### Où va la vidéo ?

✅ **Aucune vidéo n'est enregistrée**
- Le flux reste dans votre navigateur
- Aucun envoi vers un serveur
- Traitement local uniquement

### Permissions

- La caméra est accessible uniquement quand la surveillance est active
- Vous pouvez révoquer l'accès à tout moment
- Le badge "EN DIRECT" indique quand la caméra est active

### Désactiver la Caméra

Pour arrêter la caméra :
1. Cliquer sur "Arrêter surveillance"
2. Ou fermer l'application
3. Ou changer d'onglet

---

## 💡 Astuces

### Meilleure Qualité Vidéo

1. **Éclairage** : Assurez-vous d'avoir une bonne lumière
2. **Position** : Placez-vous face à la caméra
3. **Distance** : Restez à 1-2 mètres de la caméra
4. **Stabilité** : Évitez les mouvements brusques

### Performance

- La caméra utilise des ressources
- Fermez les autres onglets pour de meilleures performances
- Résolution : 640x480 (optimisé pour le web)

---

## 🎯 Fonctionnalités Actuelles

### ✅ Implémenté
- Flux vidéo en temps réel
- Activation/désactivation automatique
- Badge "EN DIRECT"
- Gestion des erreurs
- Bouton "Réessayer"
- Support Chrome/Edge

### 🔄 À Venir (Backend)
- Détection de chute réelle avec IA
- Analyse de posture
- Enregistrement des incidents
- Alertes automatiques basées sur la vidéo

---

## 📊 Spécifications Techniques

### Configuration Caméra
- **Résolution** : 640x480 (idéal pour le web)
- **FPS** : 30 images/seconde
- **Mode** : Caméra frontale (user)
- **Audio** : Désactivé (pas nécessaire)

### Navigateurs Supportés
- ✅ Chrome 90+
- ✅ Edge 90+
- ✅ Firefox 88+ (peut nécessiter configuration)
- ⚠️ Safari (support limité)

### Plateformes
- ✅ Web (Chrome/Edge)
- ✅ Windows (natif)
- ✅ macOS (natif)
- ✅ Android (natif)
- ✅ iOS (natif)

---

## 🚀 Test Rapide (1 minute)

1. **Lancer l'app** : `flutter run -d chrome`
2. **Aller dans Chute** : Cliquer sur 🚨
3. **Démarrer** : Cliquer "Démarrer surveillance"
4. **Autoriser** : Cliquer "Autoriser" dans Chrome
5. **Vérifier** : Voir votre visage dans la caméra
6. **Tester** : Cliquer "Test" pour simuler une chute

✅ Si vous voyez votre visage, la caméra fonctionne !

---

## 📞 Support

### La caméra ne fonctionne toujours pas ?

1. **Vérifier** :
   - Chrome est à jour
   - Caméra fonctionne dans d'autres apps
   - Permissions sont accordées

2. **Réessayer** :
   ```bash
   # Relancer l'app
   flutter run -d chrome
   ```

3. **Alternative** :
   - Utiliser Edge au lieu de Chrome
   - Tester sur Windows natif : `flutter run -d windows`

---

## 🎉 Résultat

Vous avez maintenant :
- ✅ Caméra web fonctionnelle
- ✅ Flux vidéo en temps réel
- ✅ Badge "EN DIRECT"
- ✅ Gestion des erreurs
- ✅ Interface professionnelle

**La détection de chute est maintenant prête pour l'intégration IA !** 🚀📹

---

**Version** : 1.2.0 avec Caméra Web
**Date** : 7 Février 2026
**Statut** : ✅ Fonctionnel
