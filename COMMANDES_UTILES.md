# 🛠️ Commandes Utiles - Robot Assistant

## 📱 Commandes Flutter de Base

### Installation et Configuration
```bash
# Vérifier l'installation Flutter
flutter doctor

# Vérifier les appareils disponibles
flutter devices

# Lister les émulateurs
flutter emulators

# Lancer un émulateur
flutter emulators --launch <emulator_id>

# Installer les dépendances
flutter pub get

# Mettre à jour les dépendances
flutter pub upgrade

# Nettoyer le projet
flutter clean
```

### Lancement de l'Application
```bash
# Lancer sur l'appareil par défaut
flutter run

# Lancer sur un appareil spécifique
flutter run -d <device_id>

# Lancer en mode release
flutter run --release

# Lancer en mode profile
flutter run --profile

# Lancer sur Chrome (Web)
flutter run -d chrome

# Lancer sur Windows
flutter run -d windows

# Lancer sur macOS
flutter run -d macos

# Lancer sur Linux
flutter run -d linux
```

### Pendant l'Exécution
```
r    - Hot reload (recharge le code sans perdre l'état)
R    - Hot restart (redémarre l'application)
h    - Afficher l'aide
q    - Quitter
p    - Afficher le widget tree
o    - Basculer entre Android et iOS
```

## 🔍 Analyse et Qualité du Code

### Analyse Statique
```bash
# Analyser le code
flutter analyze

# Analyser avec plus de détails
flutter analyze --verbose

# Analyser un fichier spécifique
flutter analyze lib/main.dart
```

### Formatage du Code
```bash
# Formater tout le projet
dart format .

# Formater un fichier spécifique
dart format lib/main.dart

# Vérifier le formatage sans modifier
dart format --output=none --set-exit-if-changed .
```

### Linting
```bash
# Vérifier les règles de lint
flutter analyze

# Corriger automatiquement les problèmes
dart fix --apply
```

## 🧪 Tests

### Tests Unitaires
```bash
# Lancer tous les tests
flutter test

# Lancer un test spécifique
flutter test test/widget_test.dart

# Lancer les tests avec couverture
flutter test --coverage

# Voir le rapport de couverture
genhtml coverage/lcov.info -o coverage/html
```

### Tests d'Intégration
```bash
# Lancer les tests d'intégration
flutter test integration_test

# Lancer sur un appareil spécifique
flutter test integration_test -d <device_id>
```

### Tests de Performance
```bash
# Profiler l'application
flutter run --profile

# Analyser la performance
flutter run --trace-startup
```

## 📦 Build et Déploiement

### Android
```bash
# Build APK debug
flutter build apk

# Build APK release
flutter build apk --release

# Build APK split par ABI
flutter build apk --split-per-abi

# Build App Bundle (recommandé pour Play Store)
flutter build appbundle --release

# Installer l'APK sur un appareil
flutter install
```

### iOS
```bash
# Build iOS
flutter build ios

# Build iOS release
flutter build ios --release

# Build IPA
flutter build ipa
```

### Web
```bash
# Build Web
flutter build web

# Build Web avec optimisation
flutter build web --release

# Build Web avec source maps
flutter build web --source-maps

# Servir localement
flutter run -d chrome
```

### Windows
```bash
# Build Windows
flutter build windows

# Build Windows release
flutter build windows --release
```

### macOS
```bash
# Build macOS
flutter build macos

# Build macOS release
flutter build macos --release
```

### Linux
```bash
# Build Linux
flutter build linux

# Build Linux release
flutter build linux --release
```

## 🔧 Gestion des Dépendances

### Ajouter des Packages
```bash
# Ajouter un package
flutter pub add <package_name>

# Ajouter un package dev
flutter pub add --dev <package_name>

# Ajouter une version spécifique
flutter pub add <package_name>:<version>

# Exemples
flutter pub add provider
flutter pub add http
flutter pub add shared_preferences
```

### Supprimer des Packages
```bash
# Supprimer un package
flutter pub remove <package_name>
```

### Mettre à Jour
```bash
# Voir les packages obsolètes
flutter pub outdated

# Mettre à jour tous les packages
flutter pub upgrade

# Mettre à jour un package spécifique
flutter pub upgrade <package_name>

# Mettre à jour vers les versions majeures
flutter pub upgrade --major-versions
```

## 🐛 Débogage

### Logs et Debug
```bash
# Afficher les logs
flutter logs

# Afficher les logs d'un appareil spécifique
flutter logs -d <device_id>

# Afficher uniquement les erreurs
flutter logs --level error
```

### Inspection
```bash
# Ouvrir DevTools
flutter pub global activate devtools
flutter pub global run devtools

# Ouvrir l'inspecteur
flutter run --observatory-port=8888
```

### Performance
```bash
# Profiler la performance
flutter run --profile

# Analyser la taille de l'app
flutter build apk --analyze-size

# Tracer le démarrage
flutter run --trace-startup
```

## 🔄 Gestion de Version

### Git
```bash
# Initialiser un repo
git init

# Ajouter tous les fichiers
git add .

# Commit
git commit -m "Message de commit"

# Push
git push origin main

# Créer une branche
git checkout -b feature/nouvelle-fonctionnalite

# Fusionner une branche
git merge feature/nouvelle-fonctionnalite
```

### Tags
```bash
# Créer un tag
git tag -a v1.0.0 -m "Version 1.0.0"

# Pousser les tags
git push --tags

# Lister les tags
git tag
```

## 📊 Outils de Développement

### Flutter DevTools
```bash
# Installer DevTools
flutter pub global activate devtools

# Lancer DevTools
flutter pub global run devtools

# Ouvrir dans le navigateur
flutter run --observatory-port=8888
```

### Générateurs de Code
```bash
# Générer les fichiers (si vous utilisez build_runner)
flutter pub run build_runner build

# Générer en mode watch
flutter pub run build_runner watch

# Nettoyer et régénérer
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🌐 Internationalisation

### Générer les Traductions
```bash
# Générer les fichiers de traduction
flutter gen-l10n

# Avec configuration personnalisée
flutter gen-l10n --arb-dir=lib/l10n --output-dir=lib/generated
```

## 📱 Émulateurs et Appareils

### Android
```bash
# Lister les AVD
emulator -list-avds

# Lancer un AVD
emulator -avd <avd_name>

# Créer un AVD
avdmanager create avd -n <name> -k "system-images;android-30;google_apis;x86_64"
```

### iOS (macOS uniquement)
```bash
# Lister les simulateurs
xcrun simctl list devices

# Lancer un simulateur
open -a Simulator

# Installer l'app sur le simulateur
flutter install -d <simulator_id>
```

## 🔐 Sécurité et Signatures

### Android
```bash
# Générer une clé de signature
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# Vérifier la signature
keytool -list -v -keystore ~/key.jks
```

### iOS
```bash
# Vérifier les certificats
security find-identity -v -p codesigning

# Lister les profils de provisioning
ls ~/Library/MobileDevice/Provisioning\ Profiles/
```

## 📈 Monitoring et Analytics

### Crash Reporting
```bash
# Installer Firebase Crashlytics
flutter pub add firebase_crashlytics

# Installer Firebase Core
flutter pub add firebase_core
```

### Analytics
```bash
# Installer Firebase Analytics
flutter pub add firebase_analytics
```

## 🚀 CI/CD

### GitHub Actions (exemple)
```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## 🔧 Commandes Spécifiques au Projet

### Lancement Rapide
```bash
# Depuis le dossier du projet
cd c:\Users\Roqia\Downloads\salah\salah

# Installer les dépendances
flutter pub get

# Lancer sur Chrome
flutter run -d chrome

# Lancer sur Android
flutter run -d android

# Lancer sur Windows
flutter run -d windows
```

### Développement
```bash
# Mode watch (hot reload automatique)
flutter run

# Avec logs détaillés
flutter run -v

# Avec profiling
flutter run --profile
```

### Build Production
```bash
# Android APK
flutter build apk --release --split-per-abi

# Android App Bundle
flutter build appbundle --release

# Web optimisé
flutter build web --release --web-renderer html

# Windows
flutter build windows --release
```

## 📚 Documentation

### Générer la Documentation
```bash
# Générer la documentation du code
dart doc .

# Ouvrir la documentation
open doc/api/index.html
```

## 🧹 Nettoyage

### Nettoyage Complet
```bash
# Nettoyer Flutter
flutter clean

# Supprimer les dépendances
rm -rf pubspec.lock
rm -rf .dart_tool
rm -rf build

# Réinstaller
flutter pub get
```

### Nettoyage Android
```bash
cd android
./gradlew clean
cd ..
```

### Nettoyage iOS
```bash
cd ios
rm -rf Pods
rm -rf Podfile.lock
pod install
cd ..
```

## 💡 Astuces

### Accélérer le Build
```bash
# Utiliser le cache
flutter build apk --release --build-shared-library

# Désactiver le tree shaking (debug uniquement)
flutter run --no-tree-shake-icons
```

### Déboguer les Problèmes
```bash
# Mode verbose
flutter run -v

# Afficher les traces de stack complètes
flutter run --verbose

# Désactiver le sound null safety (si nécessaire)
flutter run --no-sound-null-safety
```

## 🔗 Liens Utiles

### Documentation Officielle
- Flutter: https://flutter.dev/docs
- Dart: https://dart.dev/guides
- Pub.dev: https://pub.dev

### Outils
- Flutter DevTools: https://flutter.dev/docs/development/tools/devtools
- DartPad: https://dartpad.dev
- Flutter Gallery: https://gallery.flutter.dev

### Communauté
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter
- Reddit: https://reddit.com/r/FlutterDev
- Discord: https://discord.gg/flutter

---

## 📋 Checklist Quotidienne

```bash
# 1. Mettre à jour Flutter
flutter upgrade

# 2. Vérifier l'environnement
flutter doctor

# 3. Nettoyer le projet
flutter clean

# 4. Installer les dépendances
flutter pub get

# 5. Analyser le code
flutter analyze

# 6. Lancer les tests
flutter test

# 7. Lancer l'application
flutter run
```

---

**Bonne programmation !** 🚀
