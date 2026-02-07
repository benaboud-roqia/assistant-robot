import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceService {
  static VoiceService? _instance;
  FlutterTts? _flutterTts;
  stt.SpeechToText? _speech;
  bool _isTtsInitialized = false;
  bool _isSttInitialized = false;

  VoiceService._();

  static VoiceService get instance {
    _instance ??= VoiceService._();
    return _instance!;
  }

  bool get isTtsInitialized => _isTtsInitialized;
  bool get isSttInitialized => _isSttInitialized;

  // Initialiser Text-to-Speech
  Future<bool> initializeTts() async {
    try {
      _flutterTts = FlutterTts();

      if (!kIsWeb) {
        // Configuration pour mobile/desktop
        await _flutterTts!.setLanguage("fr-FR");
        await _flutterTts!.setSpeechRate(0.5);
        await _flutterTts!.setVolume(1.0);
        await _flutterTts!.setPitch(1.0);
      }

      _isTtsInitialized = true;
      debugPrint('✅ Text-to-Speech initialisé');
      return true;
    } catch (e) {
      debugPrint('❌ Erreur TTS: $e');
      return false;
    }
  }

  // Initialiser Speech-to-Text
  Future<bool> initializeStt() async {
    try {
      if (kIsWeb) {
        debugPrint('⚠️ Speech-to-Text non disponible sur le web');
        return false;
      }

      _speech = stt.SpeechToText();
      bool available = await _speech!.initialize(
        onError: (error) => debugPrint('❌ Erreur STT: $error'),
        onStatus: (status) => debugPrint('📊 Status STT: $status'),
      );

      _isSttInitialized = available;
      
      if (available) {
        debugPrint('✅ Speech-to-Text initialisé');
      } else {
        debugPrint('❌ Speech-to-Text non disponible');
      }
      
      return available;
    } catch (e) {
      debugPrint('❌ Erreur STT: $e');
      return false;
    }
  }

  // Parler (Text-to-Speech)
  Future<void> speak(String text) async {
    if (!_isTtsInitialized) {
      await initializeTts();
    }

    try {
      if (_flutterTts != null) {
        await _flutterTts!.speak(text);
        debugPrint('🔊 Parle: $text');
      }
    } catch (e) {
      debugPrint('❌ Erreur lors de la parole: $e');
    }
  }

  // Arrêter de parler
  Future<void> stop() async {
    if (_flutterTts != null) {
      await _flutterTts!.stop();
    }
  }

  // Écouter (Speech-to-Text)
  Future<String?> listen() async {
    if (!_isSttInitialized) {
      bool initialized = await initializeStt();
      if (!initialized) {
        return null;
      }
    }

    try {
      if (_speech != null && _speech!.isAvailable) {
        String recognizedText = '';
        
        await _speech!.listen(
          onResult: (result) {
            recognizedText = result.recognizedWords;
            debugPrint('🎤 Reconnu: $recognizedText');
          },
          localeId: 'fr_FR',
        );

        // Attendre 5 secondes pour l'écoute
        await Future.delayed(const Duration(seconds: 5));
        await _speech!.stop();

        return recognizedText.isNotEmpty ? recognizedText : null;
      }
    } catch (e) {
      debugPrint('❌ Erreur lors de l\'écoute: $e');
    }

    return null;
  }

  // Arrêter l'écoute
  Future<void> stopListening() async {
    if (_speech != null) {
      await _speech!.stop();
    }
  }

  // Vérifier si en train d'écouter
  bool get isListening => _speech?.isListening ?? false;

  // Nettoyer les ressources
  void dispose() {
    _flutterTts?.stop();
    _speech?.stop();
  }
}
