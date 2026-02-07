import 'package:flutter/foundation.dart';

enum SentimentType { positive, neutral, negative }
enum EmotionType { joy, sadness, anger, stress, calm, none }

class SentimentAnalysis {
  final String text;
  final SentimentType sentiment;
  final EmotionType emotion;
  final double confidence;
  final DateTime timestamp;
  final bool isVoiceInput;
  
  SentimentAnalysis({
    required this.text,
    required this.sentiment,
    required this.emotion,
    required this.confidence,
    required this.timestamp,
    this.isVoiceInput = false,
  });
}

class SentimentProvider with ChangeNotifier {
  SentimentAnalysis? _currentAnalysis;
  List<SentimentAnalysis> _history = [];
  bool _isAnalyzing = false;
  
  SentimentAnalysis? get currentAnalysis => _currentAnalysis;
  List<SentimentAnalysis> get history => _history;
  bool get isAnalyzing => _isAnalyzing;
  
  // Analyser un texte
  Future<void> analyzeText(String text) async {
    if (text.trim().isEmpty) return;
    
    _isAnalyzing = true;
    notifyListeners();
    
    // Simulation d'analyse IA
    await Future.delayed(const Duration(seconds: 2));
    
    final analysis = _performSentimentAnalysis(text, false);
    _currentAnalysis = analysis;
    _history.insert(0, analysis);
    _isAnalyzing = false;
    
    notifyListeners();
  }
  
  // Analyser un message vocal
  Future<void> analyzeVoice(String transcribedText) async {
    if (transcribedText.trim().isEmpty) return;
    
    _isAnalyzing = true;
    notifyListeners();
    
    // Simulation d'analyse IA
    await Future.delayed(const Duration(seconds: 2));
    
    final analysis = _performSentimentAnalysis(transcribedText, true);
    _currentAnalysis = analysis;
    _history.insert(0, analysis);
    _isAnalyzing = false;
    
    notifyListeners();
  }
  
  // Effectuer l'analyse de sentiment
  SentimentAnalysis _performSentimentAnalysis(String text, bool isVoice) {
    text = text.toLowerCase();
    
    // Mots-clés pour détecter les émotions
    final joyKeywords = ['heureux', 'content', 'joie', 'super', 'génial', 'excellent'];
    final sadnessKeywords = ['triste', 'malheureux', 'déprimé', 'seul', 'mélancolique'];
    final angerKeywords = ['colère', 'énervé', 'furieux', 'agacé', 'irrité'];
    final stressKeywords = ['stress', 'anxieux', 'inquiet', 'nerveux', 'tendu'];
    final calmKeywords = ['calme', 'serein', 'paisible', 'détendu', 'tranquille'];
    
    EmotionType emotion = EmotionType.none;
    SentimentType sentiment = SentimentType.neutral;
    double confidence = 0.5;
    
    // Détection d'émotion
    if (joyKeywords.any((keyword) => text.contains(keyword))) {
      emotion = EmotionType.joy;
      sentiment = SentimentType.positive;
      confidence = 0.85;
    } else if (sadnessKeywords.any((keyword) => text.contains(keyword))) {
      emotion = EmotionType.sadness;
      sentiment = SentimentType.negative;
      confidence = 0.80;
    } else if (angerKeywords.any((keyword) => text.contains(keyword))) {
      emotion = EmotionType.anger;
      sentiment = SentimentType.negative;
      confidence = 0.88;
    } else if (stressKeywords.any((keyword) => text.contains(keyword))) {
      emotion = EmotionType.stress;
      sentiment = SentimentType.negative;
      confidence = 0.82;
    } else if (calmKeywords.any((keyword) => text.contains(keyword))) {
      emotion = EmotionType.calm;
      sentiment = SentimentType.positive;
      confidence = 0.78;
    } else {
      // Analyse basique du sentiment
      final positiveWords = ['bien', 'bon', 'oui', 'merci', 'parfait'];
      final negativeWords = ['mal', 'non', 'mauvais', 'problème', 'difficile'];
      
      int positiveCount = positiveWords.where((w) => text.contains(w)).length;
      int negativeCount = negativeWords.where((w) => text.contains(w)).length;
      
      if (positiveCount > negativeCount) {
        sentiment = SentimentType.positive;
        confidence = 0.65;
      } else if (negativeCount > positiveCount) {
        sentiment = SentimentType.negative;
        confidence = 0.65;
      } else {
        sentiment = SentimentType.neutral;
        confidence = 0.60;
      }
    }
    
    return SentimentAnalysis(
      text: text,
      sentiment: sentiment,
      emotion: emotion,
      confidence: confidence,
      timestamp: DateTime.now(),
      isVoiceInput: isVoice,
    );
  }
  
  // Obtenir une réaction du robot basée sur le sentiment
  String getRobotReaction(SentimentAnalysis analysis) {
    switch (analysis.emotion) {
      case EmotionType.joy:
        return 'Je suis content de voir que vous êtes joyeux ! 😊';
      case EmotionType.sadness:
        return 'Je suis là pour vous. Voulez-vous en parler ? 💙';
      case EmotionType.anger:
        return 'Je comprends votre frustration. Prenez une grande respiration. 🌟';
      case EmotionType.stress:
        return 'Essayez de vous détendre. Je suis là pour vous aider. 🧘';
      case EmotionType.calm:
        return 'C\'est bien de vous sentir calme et serein. ☮️';
      default:
        switch (analysis.sentiment) {
          case SentimentType.positive:
            return 'Votre état d\'esprit semble positif ! 👍';
          case SentimentType.negative:
            return 'Je détecte une émotion négative. Comment puis-je aider ? 🤝';
          default:
            return 'Merci pour votre message. Je suis à votre écoute. 🤖';
        }
    }
  }
  
  // Effacer l'historique
  void clearHistory() {
    _history.clear();
    _currentAnalysis = null;
    notifyListeners();
  }
  
  // Obtenir les statistiques
  Map<String, int> getStatistics() {
    Map<String, int> stats = {
      'positive': 0,
      'neutral': 0,
      'negative': 0,
      'joy': 0,
      'sadness': 0,
      'anger': 0,
      'stress': 0,
      'calm': 0,
    };
    
    for (var analysis in _history) {
      stats[analysis.sentiment.name] = (stats[analysis.sentiment.name] ?? 0) + 1;
      if (analysis.emotion != EmotionType.none) {
        stats[analysis.emotion.name] = (stats[analysis.emotion.name] ?? 0) + 1;
      }
    }
    
    return stats;
  }
}
