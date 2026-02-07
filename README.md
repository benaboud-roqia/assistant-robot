# 🤖 Robot Assistant - Application Mobile

Application Flutter complète pour un assistant robot intelligent avec détection de chute, analyse de sentiment, et rappel de médicaments.

![Flutter](https://img.shields.io/badge/Flutter-3.27.3-blue)
![Dart](https://img.shields.io/badge/Dart-3.6.0-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Fonctionnalités

### 🤖 1. Assistant IA
- Chat texte et vocal avec l'assistant
- Reconnaissance vocale (Speech-to-Text)
- Synthèse vocale (Text-to-Speech)
- Interface moderne avec dégradés et animations
- Suggestions intelligentes
- État du robot en temps réel

### 🚨 2. Détection de Chute
- Flux caméra en temps réel
- **Détection des mains avec 21 points de repère**
- Squelette de la main visualisé
- États : normal / suspectée / confirmée
- Alerte automatique aux contacts d'urgence
- Minuteur avant alerte
- Bouton d'alerte manuelle

### 😊 3. Analyse de Sentiment
- Analyse de texte et voix
- Détection : positif / neutre / négatif
- Émotions : joie / tristesse / colère / stress
- Score de confiance
- Historique des analyses

### 💊 4. Rappel de Médicaments
- Planning quotidien automatique
- Rappels vocaux 5 minutes avant
- Statistiques d'observance
- Ajout/Modification/Suppression
- Activation/Désactivation temporaire

### 📊 5. Historique & Rapports
- Historique des chutes
- Historique des émotions
- Graphiques statistiques
- Filtres par date
- Export PDF/CSV

### ⚙️ 6. Paramètres & Sécurité
- Contacts d'urgence
- Sensibilité de détection
- Langue (FR/AR/EN)
- Configuration robot
- Activation/Désactivation des fonctionnalités

### 🚨 7. Bouton SOS
- Toujours visible (bas à gauche)
- Triple-clic sécurisé
- Alerte automatique
- Partage de position GPS

## 🎨 Captures d'Écran

### Interface Assistant
- Design moderne avec dégradés bleu → violet
- Bulles de messages avec ombres
- Bouton micro animé
- Suggestions intelligentes

### Détection de Mains
- 21 points rouges par main
- Squelette blanc reliant les points
- Rectangle rose autour de chaque main
- Label "Right" / "Left"
- Badge de détection en temps réel

## 🚀 Installation

### Prérequis
- Flutter 3.27.3 ou supérieur
- Dart 3.6.0 ou supérieur
- Chrome (pour le web)
- Android Studio (pour Android)

### Installation
```bash
# Cloner le dépôt
git clone https://github.com/benaboud-roqia/assistant-robot.git

# Aller dans le dossier
cd assistant-robot

# Installer les dépendances
flutter pub get

# Lancer sur Chrome
flutter run -d chrome

# Ou sur Android
flutter run
```

## 📱 Plateformes Supportées

- ✅ Web (Chrome, Edge)
- ✅ Android
- ✅ iOS
- ⚠️ Windows (nécessite NuGet)

## 🏗️ Architecture

### Structure du Projet
```
lib/
├── main.dart                 # Point d'entrée
├── screens/                  # Écrans de l'application
│   ├── home_screen.dart
│   ├── assistant_screen.dart
│   ├── fall_detection_screen.dart
│   ├── sentiment_screen.dart
│   ├── medication_screen.dart
│   ├── history_screen.dart
│   └── settings_screen.dart
├── providers/                # Gestion d'état (Provider)
│   ├── robot_provider.dart
│   ├── fall_detection_provider.dart
│   ├── sentiment_provider.dart
│   ├── medication_provider.dart
│   ├── history_provider.dart
│   └── settings_provider.dart
├── widgets/                  # Widgets réutilisables
│   ├── camera_widget.dart
│   ├── hand_detection_camera.dart
│   └── sos_button.dart
└── services/                 # Services
    ├── camera_service.dart
    └── voice_service.dart
```

### Technologies
- **Framework** : Flutter 3.27.3
- **Langage** : Dart 3.6.0
- **State Management** : Provider
- **UI** : Material Design 3
- **Caméra** : dart:html (Web)
- **Voix** : flutter_tts, speech_to_text
- **Graphiques** : fl_chart, syncfusion_flutter_charts

## 🎯 Utilisation

### Lancer l'Application
```bash
flutter run -d chrome
```

### Tester les Fonctionnalités

1. **Assistant IA** (Onglet 1)
   - Cliquer sur "Démarrer"
   - Taper un message ou utiliser le micro
   - Observer les réponses vocales

2. **Détection de Chute** (Onglet 2)
   - Cliquer sur "Démarrer la surveillance"
   - Autoriser l'accès à la caméra
   - Observer la détection des mains avec points

3. **Rappel de Médicaments** (Onglet 4)
   - Voir le planning du jour
   - Cliquer "J'ai pris" pour confirmer
   - Ajouter un nouveau médicament

4. **Bouton SOS**
   - Localiser en bas à gauche
   - Triple-clic pour déclencher
   - Confirmer l'alerte

## 🔧 Configuration

### Contacts d'Urgence
Aller dans **Paramètres** → **Contacts d'urgence**

### Langue
Aller dans **Paramètres** → **Langue** → Choisir FR/AR/EN

### Sensibilité
Aller dans **Paramètres** → **Sensibilité de détection**

## 📚 Documentation

- `README_APP.md` - Documentation complète
- `GUIDE_UTILISATION.md` - Guide utilisateur
- `ARCHITECTURE_TECHNIQUE.md` - Architecture détaillée
- `DETECTION_MAINS.md` - Guide détection de mains
- `AMELIORATIONS_INTERFACE.md` - Améliorations UI
- `GUIDE_EMULATEUR.md` - Guide plateformes

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :
1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📝 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👥 Auteurs

- **Roqia Benaboud** - *Développement initial* - [benaboud-roqia](https://github.com/benaboud-roqia)

## 🙏 Remerciements

- Flutter Team pour le framework
- MediaPipe pour l'inspiration de la détection de mains
- La communauté Flutter pour les packages

## 📞 Contact

Pour toute question ou suggestion :
- GitHub : [@benaboud-roqia](https://github.com/benaboud-roqia)
- Email : benaboud.roqia@example.com

---

**Fait avec ❤️ en Flutter**
