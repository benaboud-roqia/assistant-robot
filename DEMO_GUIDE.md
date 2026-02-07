# 🎬 Guide de Démonstration - Robot Assistant

## 🚀 Lancer l'Application

### Option 1 : Émulateur Android
```bash
# Démarrer l'émulateur
flutter emulators --launch <emulator_id>

# Lancer l'application
flutter run
```

### Option 2 : Appareil Physique
```bash
# Vérifier que l'appareil est connecté
flutter devices

# Lancer sur l'appareil
flutter run -d <device_id>
```

### Option 3 : Chrome (Web)
```bash
flutter run -d chrome
```

## 📱 Scénario de Démonstration Complet

### 🎯 Scénario 1 : Première Utilisation (5 minutes)

#### Étape 1 : Accueil & Connexion (1 min)
1. **Ouvrir l'application**
   - L'app s'ouvre sur l'écran Assistant IA
   - Le robot se connecte automatiquement
   - Observer l'indicateur de connexion : 🟠 → 🟢

2. **Vérifier l'état**
   - Indicateur de connexion : **Connecté** (vert)
   - Niveau de batterie : **85%**
   - Carte bleue avec informations du robot

#### Étape 2 : Interaction avec l'Assistant (2 min)
1. **Message d'accueil**
   - Observer le message de bienvenue
   - Voir les suggestions de questions

2. **Tester le chat**
   - Cliquer sur "État du robot"
   - Observer la réponse de l'IA
   - Taper "Bonjour" dans le champ texte
   - Envoyer le message
   - Observer la réponse

3. **Activer l'assistant**
   - Cliquer sur le bouton **Démarrer**
   - Observer le changement d'état : "✓ Assistant actif"

#### Étape 3 : Navigation (2 min)
1. **Explorer les fragments**
   - Cliquer sur l'icône **Chute** (🚨)
   - Cliquer sur l'icône **Sentiment** (😊)
   - Cliquer sur l'icône **Historique** (📊)
   - Cliquer sur l'icône **Paramètres** (⚙️)

### 🎯 Scénario 2 : Détection de Chute (5 minutes)

#### Étape 1 : Configuration (1 min)
1. **Aller dans Paramètres**
   - Cliquer sur l'onglet **Paramètres** (⚙️)
   - Descendre à la section **Sécurité**

2. **Vérifier les contacts d'urgence**
   - Observer les 3 contacts pré-configurés :
     - Dr. Ahmed (Médecin)
     - Fatima (Famille)
     - Urgences (Services d'urgence)

#### Étape 2 : Démarrer la Surveillance (1 min)
1. **Aller dans Détection de Chute**
   - Cliquer sur l'onglet **Chute** (🚨)
   - Observer le statut : **Normal** (vert)

2. **Activer la surveillance**
   - Cliquer sur **Démarrer surveillance**
   - Observer le changement d'état : 🟢 **Actif**
   - Voir l'indicateur "EN DIRECT" sur la caméra

#### Étape 3 : Simuler une Chute (3 min)
1. **Déclencher le test**
   - Cliquer sur le bouton **Test**
   - Observer le changement de statut : **Chute suspectée** (🟠)

2. **Compte à rebours**
   - Observer la carte orange avec le message : "Est-ce que ça va ?"
   - Voir le compte à rebours : 30... 29... 28...
   - Observer le bouton vert **JE VAIS BIEN**

3. **Option A : Annuler l'alerte**
   - Cliquer sur **JE VAIS BIEN**
   - Observer le retour au statut **Normal** (🟢)
   - Message de confirmation : "Alerte annulée"

4. **Option B : Laisser le compte à rebours**
   - Ne rien faire pendant 30 secondes
   - Observer le passage à **Chute confirmée** (🔴)
   - Carte rouge : "🚨 Alerte envoyée"
   - Message : "Les contacts d'urgence ont été notifiés"

#### Étape 4 : Alerte Manuelle (1 min)
1. **Tester l'alerte manuelle**
   - Cliquer sur le bouton rouge **ALERTE MANUELLE** (en bas)
   - Lire le dialogue de confirmation
   - Cliquer sur **ENVOYER ALERTE**
   - Observer le message : "🚨 Alerte d'urgence envoyée"

### 🎯 Scénario 3 : Analyse de Sentiment (4 minutes)

#### Étape 1 : Analyse par Texte (2 min)
1. **Aller dans Sentiment**
   - Cliquer sur l'onglet **Sentiment** (😊)

2. **Tester un sentiment positif**
   - Taper : "Je me sens heureux aujourd'hui"
   - Cliquer sur **Analyser le texte**
   - Observer l'indicateur : "Analyse en cours..."
   - Attendre 2 secondes

3. **Observer les résultats**
   - **Sentiment** : Positif (🟢)
   - **Émotion** : Joie (😄)
   - **Confiance** : ~85%
   - **Réaction du robot** : "Je suis content de voir que vous êtes joyeux ! 😊"

#### Étape 2 : Tester d'autres Émotions (2 min)
1. **Sentiment négatif**
   - Taper : "Je me sens triste et seul"
   - Analyser
   - Observer : Négatif (🔴) + Tristesse (😢)
   - Réaction : "Je suis là pour vous. Voulez-vous en parler ? 💙"

2. **Stress**
   - Taper : "Je suis très stressé par mon travail"
   - Analyser
   - Observer : Négatif (🔴) + Stress (😰)
   - Réaction : "Essayez de vous détendre. Je suis là pour vous aider. 🧘"

3. **Colère**
   - Taper : "Je suis en colère contre cette situation"
   - Analyser
   - Observer : Négatif (🔴) + Colère (😠)
   - Réaction : "Je comprends votre frustration. Prenez une grande respiration. 🌟"

#### Étape 3 : Analyse Vocale (Simulation)
1. **Tester la voix**
   - Cliquer sur le bouton **Microphone** (🎤)
   - Observer le changement de couleur : rouge
   - Attendre 3 secondes (simulation)
   - Message analysé automatiquement : "Je me sens un peu stressé aujourd'hui"
   - Observer les résultats

### 🎯 Scénario 4 : Historique & Rapports (3 minutes)

#### Étape 1 : Consulter l'Historique des Chutes (1 min)
1. **Aller dans Historique**
   - Cliquer sur l'onglet **Historique** (📊)
   - Observer l'onglet **Chutes** (sélectionné par défaut)

2. **Statistiques**
   - **Total** : 10 chutes
   - **Cette semaine** : 2 chutes
   - **Ce mois** : 5 chutes
   - **Alertes envoyées** : 3

3. **Graphique**
   - Observer l'évolution des chutes sur 7 jours

4. **Liste des événements**
   - Faire défiler la liste
   - Observer les détails de chaque chute

#### Étape 2 : Consulter l'Historique des Sentiments (1 min)
1. **Changer d'onglet**
   - Cliquer sur l'onglet **Sentiments**

2. **Statistiques**
   - Observer les pourcentages de sentiments
   - Voir le graphique camembert

3. **Liste des analyses**
   - Voir les analyses récentes
   - Observer les icônes (texte/voix)
   - Voir les scores de confiance

#### Étape 3 : Export de Données (1 min)
1. **Exporter les chutes**
   - Cliquer sur le menu **⋮** (en haut à droite)
   - Sélectionner **Exporter chutes (CSV)**
   - Observer le message de confirmation
   - Cliquer sur **Voir** pour afficher le CSV

2. **Exporter les sentiments**
   - Menu **⋮** → **Exporter sentiments (CSV)**
   - Observer les données au format CSV

### 🎯 Scénario 5 : Configuration Complète (5 minutes)

#### Étape 1 : Contacts d'Urgence (2 min)
1. **Aller dans Paramètres**
   - Cliquer sur l'onglet **Paramètres** (⚙️)

2. **Voir les contacts existants**
   - Observer les 3 contacts pré-configurés

3. **Ajouter un contact**
   - Cliquer sur le bouton **+**
   - Remplir le formulaire :
     - Nom : "Sarah"
     - Téléphone : "+213 555 999 888"
     - Relation : "Amie"
   - Cliquer sur **Ajouter**
   - Observer le nouveau contact dans la liste

4. **Supprimer un contact**
   - Cliquer sur l'icône **Poubelle** (🗑️) d'un contact
   - Confirmer la suppression

#### Étape 2 : Paramètres de Détection (1 min)
1. **Ajuster la sensibilité**
   - Faire glisser le curseur **Sensibilité**
   - Observer la valeur en pourcentage
   - Tester différentes valeurs (50%, 70%, 90%)

2. **Modifier le délai**
   - Cliquer sur le menu déroulant **Délai avant alerte**
   - Sélectionner une valeur (20, 30, 40 secondes)

#### Étape 3 : Configuration de l'Assistant (1 min)
1. **Changer la langue**
   - Cliquer sur le menu **Langue**
   - Sélectionner **العربية (Arabe)** ou **English**
   - Revenir à **Français**

2. **Changer la voix**
   - Sélectionner **Masculine** ou **Féminine**

3. **Ajuster le volume**
   - Faire glisser le curseur de volume
   - Tester différentes valeurs

#### Étape 4 : Connexion au Robot (1 min)
1. **Type de connexion**
   - Sélectionner **Wi-Fi** ou **Bluetooth**

2. **Configuration Wi-Fi**
   - Modifier l'adresse IP : "192.168.1.150"
   - Modifier le port : "8080"
   - Cliquer sur **Tester la connexion**
   - Observer le message : "✓ Connexion réussie"

#### Étape 5 : Activer/Désactiver les Fonctionnalités (30 sec)
1. **Basculer les fonctionnalités IA**
   - Désactiver **Assistant IA**
   - Désactiver **Détection de chute**
   - Désactiver **Analyse de sentiment**
   - Réactiver toutes les fonctionnalités

2. **Notifications**
   - Désactiver/réactiver les notifications
   - Désactiver/réactiver le son
   - Désactiver/réactiver la vibration

## 🎥 Script de Présentation (10 minutes)

### Introduction (1 min)
> "Bonjour, je vais vous présenter **Robot Assistant**, une application mobile complète qui combine sécurité, intelligence artificielle et bien-être."

### Démonstration 1 : Assistant IA (2 min)
> "Commençons par l'assistant IA. Comme vous pouvez le voir, le robot est connecté avec une batterie à 85%. Je peux interagir avec lui par texte ou par voix. Regardez, je lui demande son état... Il répond instantanément avec des informations contextuelles."

### Démonstration 2 : Détection de Chute (3 min)
> "Passons à la fonctionnalité la plus importante : la détection de chute. J'active la surveillance... Maintenant, je simule une chute. Le système détecte immédiatement la chute et demande si tout va bien. Un compte à rebours de 30 secondes démarre. Si je ne réponds pas, les contacts d'urgence sont automatiquement alertés. Mais je peux aussi annuler si tout va bien."

### Démonstration 3 : Analyse de Sentiment (2 min)
> "L'application peut aussi comprendre vos émotions. Je tape 'Je me sens heureux aujourd'hui'... L'IA analyse et détecte un sentiment positif avec l'émotion de joie. Le robot adapte sa réponse pour être encourageant. Testons maintenant avec 'Je suis stressé'... Il détecte le stress et propose de l'aide."

### Démonstration 4 : Historique & Rapports (1 min)
> "Toutes les données sont enregistrées et visualisées dans l'historique. Vous avez des statistiques détaillées, des graphiques d'évolution, et vous pouvez exporter tout au format CSV pour analyse."

### Démonstration 5 : Paramètres (1 min)
> "Enfin, tout est configurable : contacts d'urgence, sensibilité de détection, langue de l'assistant, connexion au robot, et activation des différentes fonctionnalités IA."

### Conclusion (30 sec)
> "Robot Assistant est une solution complète qui combine sécurité, intelligence artificielle et suivi du bien-être, le tout dans une interface moderne et intuitive."

## 📊 Points Clés à Souligner

### 🎯 Fonctionnalités Principales
- ✅ **5 fragments complets** et fonctionnels
- ✅ **Interface moderne** Material Design 3
- ✅ **Navigation intuitive** avec bottom bar
- ✅ **Gestion d'état** avec Provider
- ✅ **Données de test** pré-chargées

### 🤖 Intelligence Artificielle
- ✅ **Chat intelligent** avec réponses contextuelles
- ✅ **Détection de chute** avec algorithme simulé
- ✅ **Analyse de sentiment** avec 5 émotions
- ✅ **Réactions adaptées** du robot

### 📊 Visualisation de Données
- ✅ **Graphiques** (ligne et camembert)
- ✅ **Statistiques** détaillées
- ✅ **Export CSV** pour chutes et sentiments
- ✅ **Historique complet**

### ⚙️ Configuration
- ✅ **Contacts d'urgence** gérables
- ✅ **Paramètres ajustables** (sensibilité, délai, volume)
- ✅ **Multi-langue** (FR, AR, EN)
- ✅ **Connexion configurable** (Wi-Fi, Bluetooth)

## 🐛 Points d'Attention

### Limitations Actuelles
- 📌 Flux caméra simulé (pas de vraie vidéo)
- 📌 Reconnaissance vocale simulée
- 📌 Pas de connexion backend réelle
- 📌 Données de test statiques

### Prochaines Étapes
- 🔄 Intégration backend Python
- 🔄 Flux caméra en temps réel
- 🔄 Reconnaissance vocale réelle
- 🔄 Modèles ML pour détection de chute
- 🔄 API NLP pour analyse de sentiment

## 💡 Conseils pour la Démo

1. **Préparer l'environnement**
   - Charger l'app avant la démo
   - Tester tous les scénarios
   - Avoir un backup (vidéo)

2. **Pendant la démo**
   - Parler clairement
   - Montrer les transitions fluides
   - Souligner les détails (animations, feedback)
   - Expliquer l'architecture si demandé

3. **Questions fréquentes**
   - "Est-ce que ça fonctionne vraiment ?" → Expliquer la simulation
   - "Quelle précision ?" → Mentionner les objectifs (95%+)
   - "Quel matériel ?" → Raspberry Pi / Jetson Nano
   - "Quel coût ?" → À définir selon le matériel

---

**Bonne démonstration !** 🚀
