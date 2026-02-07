import 'package:flutter/foundation.dart';
import 'dart:async';
import '../services/voice_service.dart';

enum RobotStatus { disconnected, connecting, connected, error }

class RobotProvider with ChangeNotifier {
  RobotStatus _status = RobotStatus.disconnected;
  int _batteryLevel = 0;
  bool _isAssistantActive = false;
  String _lastMessage = '';
  List<ChatMessage> _chatHistory = [];
  
  RobotStatus get status => _status;
  int get batteryLevel => _batteryLevel;
  bool get isAssistantActive => _isAssistantActive;
  String get lastMessage => _lastMessage;
  List<ChatMessage> get chatHistory => _chatHistory;
  
  // Connexion au robot
  Future<void> connectToRobot() async {
    _status = RobotStatus.connecting;
    notifyListeners();
    
    try {
      // Simulation de connexion
      await Future.delayed(const Duration(seconds: 2));
      _status = RobotStatus.connected;
      _batteryLevel = 85;
      _addSystemMessage('Robot connecté avec succès');
      notifyListeners();
    } catch (e) {
      _status = RobotStatus.error;
      notifyListeners();
    }
  }
  
  // Déconnexion
  void disconnect() {
    _status = RobotStatus.disconnected;
    _isAssistantActive = false;
    _addSystemMessage('Robot déconnecté');
    notifyListeners();
  }
  
  // Démarrer l'assistant
  void startAssistant() {
    if (_status == RobotStatus.connected) {
      _isAssistantActive = true;
      _addSystemMessage('Assistant IA activé');
      notifyListeners();
    }
  }
  
  // Arrêter l'assistant
  void stopAssistant() {
    _isAssistantActive = false;
    _addSystemMessage('Assistant IA désactivé');
    notifyListeners();
  }
  
  // Envoyer un message texte
  Future<void> sendTextMessage(String message) async {
    if (message.trim().isEmpty) return;
    
    _chatHistory.add(ChatMessage(
      text: message,
      isUser: true,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
    
    // Simulation de réponse IA
    await Future.delayed(const Duration(seconds: 1));
    
    String response = _generateAIResponse(message);
    _chatHistory.add(ChatMessage(
      text: response,
      isUser: false,
      timestamp: DateTime.now(),
    ));
    _lastMessage = response;
    
    // Faire parler le robot
    _speakResponse(response);
    
    notifyListeners();
  }
  
  // Faire parler le robot
  Future<void> _speakResponse(String text) async {
    try {
      final voiceService = VoiceService.instance;
      if (!voiceService.isTtsInitialized) {
        await voiceService.initializeTts();
      }
      await voiceService.speak(text);
    } catch (e) {
      debugPrint('Erreur lors de la synthèse vocale: $e');
    }
  }
  
  // Envoyer un message vocal
  Future<void> sendVoiceMessage(String transcribedText) async {
    await sendTextMessage(transcribedText);
  }
  
  // Générer une réponse IA
  String _generateAIResponse(String message) {
    message = message.toLowerCase();
    
    if (message.contains('bonjour') || message.contains('salut')) {
      return 'Bonjour ! Comment puis-je vous aider aujourd\'hui ?';
    } else if (message.contains('état') || message.contains('status')) {
      return 'Je suis opérationnel. Batterie à $_batteryLevel%. Tous les systèmes fonctionnent normalement.';
    } else if (message.contains('batterie')) {
      return 'Le niveau de batterie est actuellement à $_batteryLevel%.';
    } else if (message.contains('chute')) {
      return 'Le système de détection de chute est actif et surveille en permanence.';
    } else if (message.contains('aide') || message.contains('help')) {
      return 'Je peux vous aider avec :\n- Surveillance de chute\n- Analyse d\'émotions\n- Contrôle du robot\n- Alertes d\'urgence';
    } else if (message.contains('merci')) {
      return 'De rien ! Je suis là pour vous aider.';
    } else {
      return 'Je comprends votre demande. Comment puis-je vous assister davantage ?';
    }
  }
  
  // Ajouter un message système
  void _addSystemMessage(String message) {
    _chatHistory.add(ChatMessage(
      text: message,
      isUser: false,
      isSystem: true,
      timestamp: DateTime.now(),
    ));
  }
  
  // Mettre à jour le niveau de batterie
  void updateBatteryLevel(int level) {
    _batteryLevel = level.clamp(0, 100);
    notifyListeners();
  }
  
  // Effacer l'historique
  void clearChatHistory() {
    _chatHistory.clear();
    notifyListeners();
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final bool isSystem;
  final DateTime timestamp;
  
  ChatMessage({
    required this.text,
    required this.isUser,
    this.isSystem = false,
    required this.timestamp,
  });
}
