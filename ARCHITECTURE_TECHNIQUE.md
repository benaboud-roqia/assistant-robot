# 🏗️ Architecture Technique - Robot Assistant

## 📐 Vue d'ensemble de l'Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    APPLICATION FLUTTER                       │
│                     (Interface Mobile)                       │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                      BACKEND PYTHON                          │
│                    (FastAPI / Flask)                         │
├─────────────────────────────────────────────────────────────┤
│  • API REST          • WebSocket         • Authentification │
│  • Gestion sessions  • Rate limiting     • Logging          │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                    MODULES IA & VISION                       │
├─────────────────────────────────────────────────────────────┤
│  Vision (OpenCV/MediaPipe)  │  NLP (HuggingFace/spaCy)     │
│  • Détection de chute       │  • Analyse de sentiment      │
│  • Reconnaissance posture   │  • Classification émotions   │
│  • Tracking mouvement       │  • Intent recognition        │
├─────────────────────────────────────────────────────────────┤
│  Audio (TTS/STT)            │  Assistant IA (GPT/LLaMA)    │
│  • Text-to-Speech           │  • Conversation naturelle    │
│  • Speech-to-Text           │  • Contexte utilisateur      │
│  • Synthèse vocale          │  • Réponses personnalisées   │
└─────────────────────────────────────────────────────────────┘
                              ↕
┌─────────────────────────────────────────────────────────────┐
│                    ROBOT PHYSIQUE                            │
├─────────────────────────────────────────────────────────────┤
│  • Caméra HD         • Microphone        • Haut-parleurs    │
│  • Capteurs          • Moteurs           • Batterie          │
│  • Raspberry Pi / Jetson Nano                               │
└─────────────────────────────────────────────────────────────┘
```

## 📱 Architecture Flutter (Frontend)

### Pattern Architectural : Provider + MVVM

```
┌──────────────────────────────────────────────────────────┐
│                         View Layer                        │
│                        (Screens)                          │
├──────────────────────────────────────────────────────────┤
│  • AssistantScreen      • FallDetectionScreen            │
│  • SentimentScreen      • HistoryScreen                  │
│  • SettingsScreen                                        │
└──────────────────────────────────────────────────────────┘
                           ↕ (Consumer/Provider)
┌──────────────────────────────────────────────────────────┐
│                      ViewModel Layer                      │
│                       (Providers)                         │
├──────────────────────────────────────────────────────────┤
│  • RobotProvider           • FallDetectionProvider       │
│  • SentimentProvider       • HistoryProvider             │
│  • SettingsProvider                                      │
│                                                           │
│  Responsabilités :                                       │
│  - Gestion d'état                                        │
│  - Logique métier                                        │
│  - Communication API                                     │
│  - Notifications UI                                      │
└──────────────────────────────────────────────────────────┘
                           ↕
┌──────────────────────────────────────────────────────────┐
│                       Model Layer                         │
│                    (Data Models)                          │
├──────────────────────────────────────────────────────────┤
│  • ChatMessage            • SentimentAnalysis            │
│  • FallEvent              • EmergencyContact             │
│  • Settings               • Statistics                   │
└──────────────────────────────────────────────────────────┘
                           ↕
┌──────────────────────────────────────────────────────────┐
│                      Service Layer                        │
│                   (API & Storage)                         │
├──────────────────────────────────────────────────────────┤
│  • ApiService (HTTP/WebSocket)                           │
│  • StorageService (SQLite/SharedPreferences)             │
│  • CameraService                                         │
│  • AudioService (TTS/STT)                                │
└──────────────────────────────────────────────────────────┘
```

### Flux de Données

#### 1. Flux Unidirectionnel (Provider)
```
User Action → Provider.method() → notifyListeners() → UI Update
```

#### 2. Communication API
```
Provider → ApiService → HTTP/WebSocket → Backend → Response → Provider → UI
```

#### 3. Stockage Local
```
Provider → StorageService → SQLite/SharedPreferences → Disk
```

## 🔧 Détails des Providers

### 1. RobotProvider

**Responsabilités :**
- Gestion de la connexion au robot
- État du robot (connecté/déconnecté)
- Niveau de batterie
- Chat avec l'assistant IA
- Historique des conversations

**État :**
```dart
class RobotProvider {
  RobotStatus _status;              // disconnected, connecting, connected, error
  int _batteryLevel;                // 0-100
  bool _isAssistantActive;          // true/false
  List<ChatMessage> _chatHistory;   // Historique chat
}
```

**Méthodes clés :**
```dart
Future<void> connectToRobot()
void disconnect()
void startAssistant()
void stopAssistant()
Future<void> sendTextMessage(String message)
Future<void> sendVoiceMessage(String transcribedText)
```

### 2. FallDetectionProvider

**Responsabilités :**
- Surveillance de la détection de chute
- Gestion des alertes
- Compte à rebours avant alerte
- Communication avec les contacts d'urgence

**État :**
```dart
class FallDetectionProvider {
  FallStatus _status;           // normal, suspected, confirmed
  bool _isMonitoring;           // Surveillance active
  bool _isAlertActive;          // Alerte en cours
  int _alertCountdown;          // Compte à rebours (secondes)
  String _cameraFeedUrl;        // URL flux caméra
}
```

**Méthodes clés :**
```dart
void startMonitoring()
void stopMonitoring()
void simulateFallDetection()
void cancelAlert()
void triggerManualAlert()
Future<void> _sendEmergencyAlert()
```

### 3. SentimentProvider

**Responsabilités :**
- Analyse de sentiment (texte/voix)
- Détection d'émotions
- Historique des analyses
- Réactions du robot

**État :**
```dart
class SentimentProvider {
  SentimentAnalysis? _currentAnalysis;
  List<SentimentAnalysis> _history;
  bool _isAnalyzing;
}

class SentimentAnalysis {
  String text;
  SentimentType sentiment;      // positive, neutral, negative
  EmotionType emotion;          // joy, sadness, anger, stress, calm
  double confidence;            // 0.0-1.0
  DateTime timestamp;
  bool isVoiceInput;
}
```

**Méthodes clés :**
```dart
Future<void> analyzeText(String text)
Future<void> analyzeVoice(String transcribedText)
String getRobotReaction(SentimentAnalysis analysis)
Map<String, int> getStatistics()
```

### 4. HistoryProvider

**Responsabilités :**
- Stockage des événements (chutes, sentiments)
- Statistiques et rapports
- Export de données (CSV)
- Filtrage par date

**État :**
```dart
class HistoryProvider {
  List<FallEvent> _fallHistory;
  List<SentimentAnalysis> _sentimentHistory;
}
```

**Méthodes clés :**
```dart
void addFallEvent(FallEvent event)
void addSentimentAnalysis(SentimentAnalysis analysis)
List<FallEvent> getFallsByDateRange(DateTime start, DateTime end)
Map<String, dynamic> getFallStatistics()
Map<String, dynamic> getSentimentStatistics()
String exportToCSV(String type)
```

### 5. SettingsProvider

**Responsabilités :**
- Configuration de l'application
- Contacts d'urgence
- Paramètres de détection
- Préférences utilisateur

**État :**
```dart
class SettingsProvider {
  // Sécurité
  List<EmergencyContact> _emergencyContacts;
  double _fallSensitivity;      // 0.0-1.0
  int _alertDelay;              // secondes
  
  // Assistant
  String _language;             // fr, ar, en
  String _voiceType;            // female, male
  double _volume;               // 0.0-1.0
  
  // Connexion
  String _connectionType;       // wifi, bluetooth
  String _robotIpAddress;
  int _robotPort;
  
  // IA
  bool _isAssistantEnabled;
  bool _isFallDetectionEnabled;
  bool _isSentimentAnalysisEnabled;
  
  // Notifications
  bool _notificationsEnabled;
  bool _soundEnabled;
  bool _vibrationEnabled;
}
```

## 🌐 Architecture Backend (Python)

### Stack Technique

```python
# Framework Web
FastAPI / Flask

# Vision & IA
OpenCV          # Traitement d'images
MediaPipe       # Détection de pose
TensorFlow      # Deep Learning
PyTorch         # Modèles IA

# NLP
HuggingFace     # Transformers
spaCy           # NLP avancé
NLTK            # Traitement texte

# Audio
pyttsx3         # Text-to-Speech
SpeechRecognition  # Speech-to-Text
pyaudio         # Audio I/O

# Base de données
PostgreSQL      # Base principale
Redis           # Cache & sessions

# Communication
WebSocket       # Temps réel
MQTT            # IoT messaging
```

### Structure Backend

```
backend/
├── app/
│   ├── __init__.py
│   ├── main.py                 # Point d'entrée FastAPI
│   ├── config.py               # Configuration
│   ├── models/                 # Modèles de données
│   │   ├── user.py
│   │   ├── event.py
│   │   └── sentiment.py
│   ├── routes/                 # Endpoints API
│   │   ├── chat.py
│   │   ├── fall_detection.py
│   │   ├── sentiment.py
│   │   └── camera.py
│   ├── services/               # Logique métier
│   │   ├── ai_assistant.py
│   │   ├── fall_detector.py
│   │   ├── sentiment_analyzer.py
│   │   └── camera_service.py
│   ├── ml/                     # Modèles ML
│   │   ├── fall_detection_model.py
│   │   ├── sentiment_model.py
│   │   └── pose_estimation.py
│   └── utils/                  # Utilitaires
│       ├── logger.py
│       ├── validators.py
│       └── helpers.py
├── tests/
├── requirements.txt
└── docker-compose.yml
```

### API Endpoints

#### Chat & Assistant
```
POST   /api/v1/chat/message
POST   /api/v1/chat/voice
GET    /api/v1/chat/history
DELETE /api/v1/chat/history
```

#### Détection de Chute
```
POST   /api/v1/fall/start-monitoring
POST   /api/v1/fall/stop-monitoring
GET    /api/v1/fall/status
POST   /api/v1/fall/alert
GET    /api/v1/fall/history
```

#### Analyse de Sentiment
```
POST   /api/v1/sentiment/analyze-text
POST   /api/v1/sentiment/analyze-voice
GET    /api/v1/sentiment/history
GET    /api/v1/sentiment/statistics
```

#### Caméra
```
GET    /api/v1/camera/feed          # WebSocket
POST   /api/v1/camera/snapshot
GET    /api/v1/camera/status
```

#### Paramètres
```
GET    /api/v1/settings
PUT    /api/v1/settings
POST   /api/v1/settings/contacts
DELETE /api/v1/settings/contacts/:id
```

### WebSocket Events

```python
# Client → Server
{
  "type": "chat_message",
  "data": {"text": "Bonjour"}
}

{
  "type": "fall_detected",
  "data": {"confidence": 0.95, "timestamp": "..."}
}

# Server → Client
{
  "type": "assistant_response",
  "data": {"text": "Bonjour ! Comment puis-je vous aider ?"}
}

{
  "type": "fall_alert",
  "data": {"status": "suspected", "countdown": 30}
}
```

## 🤖 Détection de Chute - Algorithme

### Pipeline de Traitement

```
1. Capture Vidéo (30 FPS)
         ↓
2. Détection de Pose (MediaPipe)
   - 33 points clés du corps
   - Coordonnées 3D
         ↓
3. Extraction de Features
   - Hauteur du corps
   - Angle du tronc
   - Vitesse de mouvement
   - Position au sol
         ↓
4. Classification (ML Model)
   - Normal
   - Chute suspectée
   - Chute confirmée
         ↓
5. Post-traitement
   - Filtrage temporel
   - Détection d'immobilité
   - Confirmation finale
         ↓
6. Alerte
```

### Modèle ML

```python
# Architecture du modèle
Input: Séquence de poses (30 frames)
  ↓
LSTM (128 units)
  ↓
Dense (64 units, ReLU)
  ↓
Dropout (0.3)
  ↓
Dense (3 units, Softmax)
  ↓
Output: [Normal, Suspected, Confirmed]
```

### Métriques de Performance

- **Précision** : 95%+
- **Rappel** : 92%+
- **Faux positifs** : < 5%
- **Latence** : < 500ms

## 💭 Analyse de Sentiment - Algorithme

### Pipeline NLP

```
1. Prétraitement
   - Tokenization
   - Normalisation
   - Suppression stop words
         ↓
2. Extraction de Features
   - TF-IDF
   - Word Embeddings (Word2Vec/BERT)
   - Sentiment lexicons
         ↓
3. Classification
   - Sentiment : Positive/Neutral/Negative
   - Émotion : Joy/Sadness/Anger/Stress/Calm
         ↓
4. Score de Confiance
   - Probabilités softmax
         ↓
5. Réponse Contextuelle
   - Génération de réponse adaptée
```

### Modèles Utilisés

```python
# Sentiment Analysis
Model: DistilBERT (HuggingFace)
- Fine-tuned sur corpus français
- 3 classes de sentiment
- Accuracy: 89%

# Emotion Detection
Model: RoBERTa
- 5 classes d'émotions
- Multi-label classification
- F1-Score: 0.85
```

## 🔐 Sécurité

### Authentification & Autorisation

```
JWT Tokens
- Access Token (15 min)
- Refresh Token (7 jours)
- Stockage sécurisé (Keychain/KeyStore)
```

### Chiffrement

```
- HTTPS/TLS 1.3 pour toutes les communications
- AES-256 pour données sensibles
- Hashing bcrypt pour mots de passe
```

### Permissions

```dart
// Android
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CALL_PHONE" />

// iOS
NSCameraUsageDescription
NSMicrophoneUsageDescription
NSContactsUsageDescription
```

## 📊 Performance & Optimisation

### Frontend (Flutter)

- **Lazy Loading** : Chargement progressif des données
- **Pagination** : Historique par pages
- **Caching** : Images et données en cache
- **Debouncing** : Limitation des appels API

### Backend (Python)

- **Async/Await** : Traitement asynchrone
- **Connection Pooling** : Réutilisation des connexions DB
- **Caching Redis** : Résultats fréquents en cache
- **Load Balancing** : Distribution de charge

### Optimisation ML

- **Quantization** : Réduction taille modèles
- **TensorRT** : Accélération GPU
- **Batch Processing** : Traitement par lots
- **Model Pruning** : Suppression poids inutiles

## 🧪 Tests

### Tests Flutter

```dart
// Unit Tests
test('RobotProvider connects successfully', () async {
  final provider = RobotProvider();
  await provider.connectToRobot();
  expect(provider.status, RobotStatus.connected);
});

// Widget Tests
testWidgets('AssistantScreen displays chat', (tester) async {
  await tester.pumpWidget(MyApp());
  expect(find.byType(TextField), findsOneWidget);
});

// Integration Tests
testWidgets('Full chat flow', (tester) async {
  // Test complet du flux de chat
});
```

### Tests Backend

```python
# Unit Tests
def test_sentiment_analysis():
    analyzer = SentimentAnalyzer()
    result = analyzer.analyze("Je suis heureux")
    assert result.sentiment == "positive"

# API Tests
def test_chat_endpoint():
    response = client.post("/api/v1/chat/message", 
                          json={"text": "Bonjour"})
    assert response.status_code == 200
```

## 📈 Monitoring & Logging

### Métriques Surveillées

- Temps de réponse API
- Taux d'erreur
- Utilisation CPU/RAM
- Nombre de connexions actives
- Précision des modèles ML

### Outils

- **Prometheus** : Collecte de métriques
- **Grafana** : Visualisation
- **Sentry** : Tracking d'erreurs
- **ELK Stack** : Logs centralisés

## 🚀 Déploiement

### Docker Compose

```yaml
version: '3.8'
services:
  backend:
    build: ./backend
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=postgresql://...
      - REDIS_URL=redis://...
  
  redis:
    image: redis:alpine
  
  postgres:
    image: postgres:14
    volumes:
      - postgres_data:/var/lib/postgresql/data
```

### CI/CD Pipeline

```
1. Push Code → GitHub
2. Run Tests (GitHub Actions)
3. Build Docker Image
4. Push to Registry
5. Deploy to Production
6. Health Check
```

---

**Note** : Cette architecture est évolutive et peut être adaptée selon les besoins spécifiques du projet.
