import 'package:flutter/foundation.dart';
import 'dart:async';

enum FallStatus { normal, suspected, confirmed }

class FallDetectionProvider with ChangeNotifier {
  FallStatus _status = FallStatus.normal;
  bool _isMonitoring = false;
  bool _isAlertActive = false;
  int _alertCountdown = 0;
  Timer? _countdownTimer;
  String _cameraFeedUrl = '';
  
  FallStatus get status => _status;
  bool get isMonitoring => _isMonitoring;
  bool get isAlertActive => _isAlertActive;
  int get alertCountdown => _alertCountdown;
  String get cameraFeedUrl => _cameraFeedUrl;
  
  // Démarrer la surveillance
  void startMonitoring() {
    _isMonitoring = true;
    _status = FallStatus.normal;
    notifyListeners();
  }
  
  // Arrêter la surveillance
  void stopMonitoring() {
    _isMonitoring = false;
    _cancelAlert();
    notifyListeners();
  }
  
  // Simuler une détection de chute
  void simulateFallDetection() {
    if (!_isMonitoring) return;
    
    _status = FallStatus.suspected;
    _isAlertActive = true;
    _alertCountdown = 30; // 30 secondes avant alerte automatique
    notifyListeners();
    
    _startCountdown();
  }
  
  // Démarrer le compte à rebours
  void _startCountdown() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_alertCountdown > 0) {
        _alertCountdown--;
        notifyListeners();
      } else {
        _confirmFall();
        timer.cancel();
      }
    });
  }
  
  // Confirmer la chute
  void _confirmFall() {
    _status = FallStatus.confirmed;
    _isAlertActive = false;
    notifyListeners();
    
    // Déclencher l'alerte aux contacts d'urgence
    _sendEmergencyAlert();
  }
  
  // Annuler l'alerte
  void cancelAlert() {
    _cancelAlert();
    _status = FallStatus.normal;
    notifyListeners();
  }
  
  void _cancelAlert() {
    _countdownTimer?.cancel();
    _isAlertActive = false;
    _alertCountdown = 0;
  }
  
  // Alerte manuelle
  void triggerManualAlert() {
    _status = FallStatus.confirmed;
    _sendEmergencyAlert();
    notifyListeners();
  }
  
  // Envoyer une alerte d'urgence
  Future<void> _sendEmergencyAlert() async {
    // Simulation d'envoi d'alerte
    await Future.delayed(const Duration(seconds: 1));
    debugPrint('🚨 ALERTE URGENCE ENVOYÉE');
  }
  
  // Mettre à jour l'URL du flux caméra
  void updateCameraFeedUrl(String url) {
    _cameraFeedUrl = url;
    notifyListeners();
  }
  
  // Réinitialiser l'état
  void resetStatus() {
    _status = FallStatus.normal;
    _cancelAlert();
    notifyListeners();
  }
  
  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }
}
