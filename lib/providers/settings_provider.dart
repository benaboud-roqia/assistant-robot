import 'package:flutter/foundation.dart';

class EmergencyContact {
  final String name;
  final String phone;
  final String relationship;
  
  EmergencyContact({
    required this.name,
    required this.phone,
    required this.relationship,
  });
}

class SettingsProvider with ChangeNotifier {
  // Contacts d'urgence
  List<EmergencyContact> _emergencyContacts = [];
  
  // Paramètres de détection de chute
  double _fallSensitivity = 0.7; // 0.0 à 1.0
  int _alertDelay = 30; // secondes
  
  // Paramètres de l'assistant
  String _language = 'fr'; // fr, ar, en
  String _voiceType = 'female';
  double _volume = 0.8;
  
  // Paramètres de connexion
  String _connectionType = 'wifi'; // wifi, bluetooth
  String _robotIpAddress = '192.168.1.100';
  int _robotPort = 8080;
  
  // Activation des fonctionnalités IA
  bool _isAssistantEnabled = true;
  bool _isFallDetectionEnabled = true;
  bool _isSentimentAnalysisEnabled = true;
  
  // Notifications
  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  
  // Getters
  List<EmergencyContact> get emergencyContacts => _emergencyContacts;
  double get fallSensitivity => _fallSensitivity;
  int get alertDelay => _alertDelay;
  String get language => _language;
  String get voiceType => _voiceType;
  double get volume => _volume;
  String get connectionType => _connectionType;
  String get robotIpAddress => _robotIpAddress;
  int get robotPort => _robotPort;
  bool get isAssistantEnabled => _isAssistantEnabled;
  bool get isFallDetectionEnabled => _isFallDetectionEnabled;
  bool get isSentimentAnalysisEnabled => _isSentimentAnalysisEnabled;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  
  // Contacts d'urgence
  void addEmergencyContact(EmergencyContact contact) {
    _emergencyContacts.add(contact);
    notifyListeners();
  }
  
  void removeEmergencyContact(int index) {
    if (index >= 0 && index < _emergencyContacts.length) {
      _emergencyContacts.removeAt(index);
      notifyListeners();
    }
  }
  
  void updateEmergencyContact(int index, EmergencyContact contact) {
    if (index >= 0 && index < _emergencyContacts.length) {
      _emergencyContacts[index] = contact;
      notifyListeners();
    }
  }
  
  // Détection de chute
  void setFallSensitivity(double value) {
    _fallSensitivity = value.clamp(0.0, 1.0);
    notifyListeners();
  }
  
  void setAlertDelay(int seconds) {
    _alertDelay = seconds.clamp(10, 60);
    notifyListeners();
  }
  
  // Assistant
  void setLanguage(String lang) {
    if (['fr', 'ar', 'en'].contains(lang)) {
      _language = lang;
      notifyListeners();
    }
  }
  
  void setVoiceType(String type) {
    _voiceType = type;
    notifyListeners();
  }
  
  void setVolume(double vol) {
    _volume = vol.clamp(0.0, 1.0);
    notifyListeners();
  }
  
  // Connexion
  void setConnectionType(String type) {
    if (['wifi', 'bluetooth'].contains(type)) {
      _connectionType = type;
      notifyListeners();
    }
  }
  
  void setRobotIpAddress(String ip) {
    _robotIpAddress = ip;
    notifyListeners();
  }
  
  void setRobotPort(int port) {
    _robotPort = port;
    notifyListeners();
  }
  
  // Activation des fonctionnalités
  void toggleAssistant(bool value) {
    _isAssistantEnabled = value;
    notifyListeners();
  }
  
  void toggleFallDetection(bool value) {
    _isFallDetectionEnabled = value;
    notifyListeners();
  }
  
  void toggleSentimentAnalysis(bool value) {
    _isSentimentAnalysisEnabled = value;
    notifyListeners();
  }
  
  // Notifications
  void toggleNotifications(bool value) {
    _notificationsEnabled = value;
    notifyListeners();
  }
  
  void toggleSound(bool value) {
    _soundEnabled = value;
    notifyListeners();
  }
  
  void toggleVibration(bool value) {
    _vibrationEnabled = value;
    notifyListeners();
  }
  
  // Test de connexion
  Future<bool> testRobotConnection() async {
    // Simulation de test de connexion
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
  
  // Réinitialiser aux valeurs par défaut
  void resetToDefaults() {
    _fallSensitivity = 0.7;
    _alertDelay = 30;
    _language = 'fr';
    _voiceType = 'female';
    _volume = 0.8;
    _connectionType = 'wifi';
    _isAssistantEnabled = true;
    _isFallDetectionEnabled = true;
    _isSentimentAnalysisEnabled = true;
    _notificationsEnabled = true;
    _soundEnabled = true;
    _vibrationEnabled = true;
    notifyListeners();
  }
  
  // Charger des contacts de test
  void loadTestContacts() {
    _emergencyContacts = [
      EmergencyContact(
        name: 'Dr. Ahmed',
        phone: '+213 555 123 456',
        relationship: 'Médecin',
      ),
      EmergencyContact(
        name: 'Fatima',
        phone: '+213 555 789 012',
        relationship: 'Famille',
      ),
      EmergencyContact(
        name: 'Urgences',
        phone: '14',
        relationship: 'Services d\'urgence',
      ),
    ];
    notifyListeners();
  }
}
