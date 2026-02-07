# 🤖 Robot Assistant - Application Mobile

## 📱 Vue d'ensemble

Application mobile Flutter complète intégrant :
- 🤖 **Assistant IA** - Chat intelligent avec commandes vocales
- 🚨 **Détection de chute** - Surveillance en temps réel avec alertes automatiques
- 😊 **Analyse de sentiment** - Compréhension des émotions via texte/voix
- 📊 **Historique & Rapports** - Statistiques et graphiques détaillés
- ⚙️ **Paramètres & Sécurité** - Configuration complète du système

## 🏗️ Architecture

```
lib/
├── main.dart                    # Point d'entrée de l'application
├── providers/                   # Gestion d'état (Provider)
│   ├── robot_provider.dart      # État du robot et assistant IA
│   ├── fall_detection_provider.dart  # Détection de chute
│   ├── sentiment_provider.dart  # Analyse de sentiment
│   ├── history_provider.dart    # Historique des événements
│   └── settings_provider.dart   # Paramètres de l'application
└── screens/                     # Écrans de l'application
    ├── home_screen.dart         # Navigation principale
    ├── assistant_screen.dart    # Fragment 1: Assistant IA
    ├── fall_detection_screen.dart  # Fragment 2: Détection de chute
    ├── sentiment_screen.dart    # Fragment 3: Analyse de sentiment
    ├── history_screen.dart      # Fragment 4: Historique & Rapports
    └── settings_screen.dart     # Fragment 5: Paramètres
```

## 🎯 Fonctionnalités par Fragment

### 🟢 Fragment 1 : Assistant IA 🤖
- Chat texte avec l'assistant IA
- Commandes vocales 🎤
- Réponses vocales du robot 🔊
- État du robot (connecté/déconnecté)
- Indicateur de batterie 🔋
- Boutons démarrer/arrêter l'assistant

### 🔴 Fragment 2 : Détection de Chute 🚨
- Flux caméra en temps réel 📷
- Détection automatique de chute
- États : normal / suspectée / confirmée
- Message vocal : "Est-ce que ça va ?"
- Compte à rebours avant alerte (30s)
- Alerte automatique aux contacts d'urgence
- Bouton d'alerte manuelle 📞

### 😊 Fragment 3 : Analyse de Sentiment
- Entrée texte ⌨️
- Entrée voix 🎤
- Analyse IA :
  - Sentiment : positif / neutre / négatif
  - Émotions : stress / tristesse / colère / joie / calme
  - Score de confiance
- Réaction intelligente du robot
- Historique des analyses récentes

### 📊 Fragment 4 : Historique & Rapports
- Historique des chutes avec détails
- Historique des analyses émotionnelles
- Graphiques statistiques :
  - Évolution des chutes (ligne)
  - Répartition des sentiments (camembert)
- Statistiques détaillées
- Export CSV pour chutes et sentiments
- Filtres par date

### ⚙️ Fragment 5 : Paramètres & Sécurité

#### 🔐 Sécurité
- Gestion des contacts d'urgence
- Sensibilité de détection de chute (0-100%)
- Délai avant alerte (10-60 secondes)

#### 🗣️ Assistant
- Langue : Français 🇫🇷 / Arabe 🇩🇿 / Anglais 🇬🇧
- Type de voix : Féminine / Masculine
- Contrôle du volume

#### 📡 Connexion
- Type : Wi-Fi / Bluetooth
- Configuration IP et port
- Test de connexion

#### 🧠 IA
- Activer/désactiver :
  - Assistant IA
  - Détection de chute
  - Analyse de sentiment

#### 🔔 Notifications
- Notifications activées/désactivées
- Son activé/désactivé
- Vibration activée/désactivée

## 🛠️ Technologies Utilisées

### Framework & Langage
- **Flutter** 3.10.4+
- **Dart** ^3.10.4

### Gestion d'état
- **Provider** ^6.1.2

### Communication
- **HTTP** ^1.2.0
- **Dio** ^5.4.0
- **WebSocket** ^3.0.0

### Caméra & Vision
- **Camera** ^0.11.0
- **Image Picker** ^1.0.7

### Audio & Voix
- **Speech to Text** ^7.0.0
- **Flutter TTS** ^4.0.2
- **AudioPlayers** ^6.0.0
- **Record** ^5.0.4

### Graphiques & Visualisation
- **FL Chart** ^0.66.2
- **Syncfusion Charts** ^24.2.9

### Stockage & Données
- **Shared Preferences** ^2.2.2
- **SQLite** ^2.3.2
- **Path Provider** ^2.1.2

### Export & Rapports
- **PDF** ^3.10.8
- **CSV** ^6.0.0

### Utilitaires
- **Permission Handler** ^11.3.0
- **Intl** ^0.19.0
- **Connectivity Plus** ^5.0.2
- **URL Launcher** ^6.2.4
- **Lottie** ^3.0.0

## 🚀 Installation & Lancement

### Prérequis
- Flutter SDK 3.10.4 ou supérieur
- Android Studio / Xcode (pour émulateurs)
- Un appareil physique ou émulateur

### Installation

```bash
# Cloner le projet
cd salah

# Installer les dépendances
flutter pub get

# Vérifier la configuration
flutter doctor

# Lancer l'application
flutter run
```

### Plateformes supportées
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 📝 Configuration Backend (À venir)

L'application est conçue pour se connecter à un backend Python :

```
Backend (Python / FastAPI)
├── Vision (OpenCV / MediaPipe)
├── NLP (HuggingFace)
├── TTS / STT
└── API REST / WebSocket
```

### Endpoints API attendus

```
POST /api/chat              # Chat avec l'assistant
POST /api/analyze-sentiment # Analyse de sentiment
POST /api/detect-fall       # Détection de chute
GET  /api/camera-feed       # Flux caméra
POST /api/emergency-alert   # Alerte d'urgence
```

## 🎨 Design & UX

- **Material Design 3** avec thème clair/sombre
- **Navigation Bottom Bar** pour accès rapide
- **Animations fluides** et transitions
- **Interface responsive** adaptée à tous les écrans
- **Icônes intuitives** et code couleur cohérent
- **Feedback visuel** pour toutes les actions

## 🔒 Sécurité & Confidentialité

- Stockage local sécurisé des paramètres
- Chiffrement des communications (HTTPS/WSS)
- Gestion des permissions Android/iOS
- Contacts d'urgence protégés
- Pas de partage de données sans consentement

## 🧪 Tests

```bash
# Lancer les tests unitaires
flutter test

# Lancer les tests d'intégration
flutter test integration_test

# Générer un rapport de couverture
flutter test --coverage
```

## 📦 Build Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## 🐛 Dépannage

### Problèmes courants

1. **Erreur de dépendances**
   ```bash
   flutter pub get
   flutter pub upgrade
   ```

2. **Problèmes de build**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

3. **Permissions manquantes**
   - Vérifier `AndroidManifest.xml`
   - Vérifier `Info.plist` (iOS)

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT.

## 👥 Auteurs

- Développé avec ❤️ pour l'assistance aux personnes

## 📞 Support

Pour toute question ou problème :
- Ouvrir une issue sur GitHub
- Contacter l'équipe de développement

## 🗺️ Roadmap

### Version 1.1
- [ ] Intégration backend Python
- [ ] Reconnaissance vocale réelle
- [ ] Flux caméra en direct
- [ ] Notifications push

### Version 1.2
- [ ] Mode hors ligne
- [ ] Synchronisation cloud
- [ ] Rapports PDF avancés
- [ ] Support multi-robots

### Version 2.0
- [ ] Machine Learning on-device
- [ ] Reconnaissance faciale
- [ ] Contrôle gestuel
- [ ] Intégration IoT

## 🎓 Documentation supplémentaire

- [Guide d'utilisation](docs/user-guide.md)
- [Documentation API](docs/api-docs.md)
- [Guide de développement](docs/dev-guide.md)

---

**Note** : Cette application est actuellement en version de démonstration avec des fonctionnalités simulées. L'intégration complète avec le backend et le robot physique est en cours de développement.
