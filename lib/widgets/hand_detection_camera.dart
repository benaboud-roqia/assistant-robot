import 'package:flutter/material.dart';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:async';
import 'dart:js' as js;

class HandDetectionCamera extends StatefulWidget {
  final bool isActive;
  final Function(bool)? onHandDetected;
  
  const HandDetectionCamera({
    super.key,
    required this.isActive,
    this.onHandDetected,
  });

  @override
  State<HandDetectionCamera> createState() => _HandDetectionCameraState();
}

class _HandDetectionCameraState extends State<HandDetectionCamera> {
  html.VideoElement? _videoElement;
  html.CanvasElement? _canvasElement;
  html.MediaStream? _stream;
  String _viewId = 'hand-camera-view-${DateTime.now().millisecondsSinceEpoch}';
  String _canvasViewId = 'hand-canvas-view-${DateTime.now().millisecondsSinceEpoch}';
  bool _isInitialized = false;
  String _error = '';
  Timer? _detectionTimer;
  bool _handsDetected = false;
  int _handCount = 0;

  @override
  void initState() {
    super.initState();
    if (widget.isActive && kIsWeb) {
      _initializeCamera();
    }
  }

  @override
  void didUpdateWidget(HandDetectionCamera oldWidget) {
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
        ..style.objectFit = 'cover'
        ..style.position = 'absolute'
        ..style.top = '0'
        ..style.left = '0';

      // Créer le canvas pour dessiner les points
      _canvasElement = html.CanvasElement()
        ..width = 640
        ..height = 480
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.position = 'absolute'
        ..style.top = '0'
        ..style.left = '0'
        ..style.pointerEvents = 'none';

      // Créer un conteneur pour la vidéo et le canvas
      final container = html.DivElement()
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.position = 'relative'
        ..append(_videoElement!)
        ..append(_canvasElement!);

      // Enregistrer la vue
      ui_web.platformViewRegistry.registerViewFactory(
        _viewId,
        (int viewId) => container,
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
        
        // Attendre que la vidéo soit prête
        await _videoElement!.onLoadedMetadata.first;
        
        setState(() {
          _isInitialized = true;
          _error = '';
        });
        
        // Démarrer la détection des mains
        _startHandDetection();
        
        debugPrint('✅ Caméra avec détection de mains initialisée');
      }
    } catch (e) {
      setState(() {
        _error = 'Erreur d\'accès à la caméra: $e';
        _isInitialized = false;
      });
      debugPrint('❌ Erreur caméra: $e');
    }
  }

  void _startHandDetection() {
    _detectionTimer?.cancel();
    _detectionTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      _detectAndDrawHands();
    });
  }

  void _detectAndDrawHands() {
    if (_canvasElement == null || _videoElement == null) return;

    final context = _canvasElement!.context2D;
    
    // Effacer le canvas
    context.clearRect(0, 0, _canvasElement!.width!, _canvasElement!.height!);

    // Simuler la détection de mains avec des points aléatoires
    // Dans une vraie implémentation, vous utiliseriez MediaPipe Hands
    _drawSimulatedHandLandmarks(context);
  }

  void _drawSimulatedHandLandmarks(html.CanvasRenderingContext2D context) {
    // Simuler 1 ou 2 mains détectées
    final random = DateTime.now().millisecond % 100;
    final shouldDetect = random > 30; // 70% de chance de détecter
    
    if (!shouldDetect) {
      if (_handsDetected) {
        setState(() {
          _handsDetected = false;
          _handCount = 0;
        });
        widget.onHandDetected?.call(false);
      }
      return;
    }

    final numHands = (random % 2) + 1; // 1 ou 2 mains
    
    if (!_handsDetected || _handCount != numHands) {
      setState(() {
        _handsDetected = true;
        _handCount = numHands;
      });
      widget.onHandDetected?.call(true);
    }

    // Dessiner les landmarks pour chaque main
    for (int h = 0; h < numHands; h++) {
      _drawHandLandmarks(context, h);
    }
  }

  void _drawHandLandmarks(html.CanvasRenderingContext2D context, int handIndex) {
    final width = _canvasElement!.width!.toDouble();
    final height = _canvasElement!.height!.toDouble();
    
    // Position de base pour chaque main
    final baseX = handIndex == 0 ? width * 0.3 : width * 0.7;
    final baseY = height * 0.5;
    
    // 21 points de repère de la main (MediaPipe Hands)
    final landmarks = [
      // Poignet
      [baseX, baseY],
      // Pouce (4 points)
      [baseX - 40, baseY - 20],
      [baseX - 60, baseY - 40],
      [baseX - 70, baseY - 60],
      [baseX - 75, baseY - 80],
      // Index (4 points)
      [baseX - 20, baseY - 80],
      [baseX - 20, baseY - 100],
      [baseX - 20, baseY - 120],
      [baseX - 20, baseY - 140],
      // Majeur (4 points)
      [baseX, baseY - 90],
      [baseX, baseY - 115],
      [baseX, baseY - 140],
      [baseX, baseY - 160],
      // Annulaire (4 points)
      [baseX + 20, baseY - 80],
      [baseX + 20, baseY - 100],
      [baseX + 20, baseY - 120],
      [baseX + 20, baseY - 135],
      // Auriculaire (4 points)
      [baseX + 40, baseY - 60],
      [baseX + 40, baseY - 75],
      [baseX + 40, baseY - 90],
      [baseX + 40, baseY - 100],
    ];

    // Connexions entre les points (squelette de la main)
    final connections = [
      // Poignet vers chaque doigt
      [0, 1], [1, 2], [2, 3], [3, 4], // Pouce
      [0, 5], [5, 6], [6, 7], [7, 8], // Index
      [0, 9], [9, 10], [10, 11], [11, 12], // Majeur
      [0, 13], [13, 14], [14, 15], [15, 16], // Annulaire
      [0, 17], [17, 18], [18, 19], [19, 20], // Auriculaire
      // Connexions entre les bases des doigts
      [5, 9], [9, 13], [13, 17],
    ];

    // Dessiner les connexions (lignes blanches)
    context.strokeStyle = '#FFFFFF';
    context.lineWidth = 2;
    for (var connection in connections) {
      final start = landmarks[connection[0]];
      final end = landmarks[connection[1]];
      context.beginPath();
      context.moveTo(start[0], start[1]);
      context.lineTo(end[0], end[1]);
      context.stroke();
    }

    // Dessiner les points (cercles rouges)
    for (var point in landmarks) {
      // Point rouge
      context.fillStyle = '#FF0000';
      context.beginPath();
      context.arc(point[0], point[1], 5, 0, 2 * 3.14159);
      context.fill();
      
      // Bordure blanche
      context.strokeStyle = '#FFFFFF';
      context.lineWidth = 2;
      context.stroke();
    }

    // Dessiner le rectangle de détection autour de la main
    final minX = landmarks.map((p) => p[0]).reduce((a, b) => a < b ? a : b) - 20;
    final maxX = landmarks.map((p) => p[0]).reduce((a, b) => a > b ? a : b) + 20;
    final minY = landmarks.map((p) => p[1]).reduce((a, b) => a < b ? a : b) - 20;
    final maxY = landmarks.map((p) => p[1]).reduce((a, b) => a > b ? a : b) + 20;

    context.strokeStyle = '#FF00FF'; // Rose/Magenta
    context.lineWidth = 3;
    context.strokeRect(minX, minY, maxX - minX, maxY - minY);

    // Ajouter le texte "Right" ou "Left"
    context.fillStyle = '#FF00FF';
    context.font = '20px Arial';
    context.fillText(handIndex == 0 ? 'Right' : 'Left', minX, minY - 10);
  }

  void _stopCamera() {
    _detectionTimer?.cancel();
    _detectionTimer = null;
    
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
      _handsDetected = false;
      _handCount = 0;
    });
    
    debugPrint('⏹️ Caméra avec détection arrêtée');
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

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: HtmlElementView(
            viewType: _viewId,
          ),
        ),
        // Badge de détection
        if (_handsDetected)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.pan_tool,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$_handCount main${_handCount > 1 ? 's' : ''} détectée${_handCount > 1 ? 's' : ''}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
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
              'Initialisation de la détection...',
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
