import 'package:flutter/material.dart';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart' show kIsWeb;

class CameraWidget extends StatefulWidget {
  final bool isActive;
  
  const CameraWidget({
    super.key,
    required this.isActive,
  });

  @override
  State<CameraWidget> createState() => _CameraWidgetState();
}

class _CameraWidgetState extends State<CameraWidget> {
  html.VideoElement? _videoElement;
  html.MediaStream? _stream;
  String _viewId = 'camera-view-${DateTime.now().millisecondsSinceEpoch}';
  bool _isInitialized = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    if (widget.isActive && kIsWeb) {
      _initializeCamera();
    }
  }

  @override
  void didUpdateWidget(CameraWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive && kIsWeb) {
        _initializeCamera();
      } else {
        _stopCamera();
      }
    }
  }

  Future<void> _initializeCamera() async {
    if (!kIsWeb) return;

    try {
      // Créer l'élément vidéo
      _videoElement = html.VideoElement()
        ..autoplay = true
        ..muted = true
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = 'cover';

      // Enregistrer la vue
      ui_web.platformViewRegistry.registerViewFactory(
        _viewId,
        (int viewId) => _videoElement!,
      );

      // Demander l'accès à la caméra
      final mediaDevices = html.window.navigator.mediaDevices;
      if (mediaDevices != null) {
        _stream = await mediaDevices.getUserMedia({
          'video': {
            'width': {'ideal': 640},
            'height': {'ideal': 480},
            'facingMode': 'user',
          },
          'audio': false,
        });

        _videoElement!.srcObject = _stream;
        
        setState(() {
          _isInitialized = true;
          _error = '';
        });
        
        debugPrint('✅ Caméra web initialisée avec succès');
      }
    } catch (e) {
      setState(() {
        _error = 'Erreur d\'accès à la caméra: $e';
        _isInitialized = false;
      });
      debugPrint('❌ Erreur caméra: $e');
    }
  }

  void _stopCamera() {
    if (_stream != null) {
      _stream!.getTracks().forEach((track) {
        track.stop();
      });
      _stream = null;
    }
    
    if (_videoElement != null) {
      _videoElement!.srcObject = null;
    }
    
    setState(() {
      _isInitialized = false;
    });
    
    debugPrint('⏹️ Caméra arrêtée');
  }

  @override
  void dispose() {
    _stopCamera();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return _buildPlaceholder('Caméra non disponible sur cette plateforme');
    }

    if (!widget.isActive) {
      return _buildPlaceholder('Caméra désactivée');
    }

    if (_error.isNotEmpty) {
      return _buildError(_error);
    }

    if (!_isInitialized) {
      return _buildLoading();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: HtmlElementView(
        viewType: _viewId,
      ),
    );
  }

  Widget _buildPlaceholder(String message) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.videocam_off,
              color: Colors.grey.shade600,
              size: 60,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              'Initialisation de la caméra...',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(String error) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red, width: 2),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 60,
              ),
              const SizedBox(height: 12),
              const Text(
                'Erreur d\'accès à la caméra',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Assurez-vous d\'autoriser l\'accès à la caméra dans votre navigateur',
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _error = '';
                  });
                  _initializeCamera();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Réessayer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
