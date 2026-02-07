import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

class CameraService {
  static CameraService? _instance;
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isInitialized = false;

  CameraService._();

  static CameraService get instance {
    _instance ??= CameraService._();
    return _instance!;
  }

  bool get isInitialized => _isInitialized;
  CameraController? get controller => _controller;

  Future<bool> initialize() async {
    try {
      // Pour le web, la caméra nécessite des permissions spéciales
      if (kIsWeb) {
        debugPrint('⚠️ Caméra non disponible sur le web dans cette version');
        return false;
      }

      _cameras = await availableCameras();
      
      if (_cameras == null || _cameras!.isEmpty) {
        debugPrint('❌ Aucune caméra disponible');
        return false;
      }

      // Utiliser la première caméra disponible
      _controller = CameraController(
        _cameras![0],
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await _controller!.initialize();
      _isInitialized = true;
      debugPrint('✅ Caméra initialisée avec succès');
      return true;
    } catch (e) {
      debugPrint('❌ Erreur d\'initialisation de la caméra: $e');
      return false;
    }
  }

  Future<void> startCamera() async {
    if (_controller != null && _isInitialized) {
      // La caméra est déjà démarrée après l'initialisation
      debugPrint('📹 Caméra démarrée');
    }
  }

  Future<void> stopCamera() async {
    if (_controller != null) {
      await _controller!.dispose();
      _controller = null;
      _isInitialized = false;
      debugPrint('⏹️ Caméra arrêtée');
    }
  }

  void dispose() {
    stopCamera();
  }
}
