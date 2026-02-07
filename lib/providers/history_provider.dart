import 'package:flutter/foundation.dart';
import 'sentiment_provider.dart';

class FallEvent {
  final DateTime timestamp;
  final String status;
  final bool wasAlertSent;
  final String? notes;
  
  FallEvent({
    required this.timestamp,
    required this.status,
    required this.wasAlertSent,
    this.notes,
  });
}

class HistoryProvider with ChangeNotifier {
  List<FallEvent> _fallHistory = [];
  List<SentimentAnalysis> _sentimentHistory = [];
  
  List<FallEvent> get fallHistory => _fallHistory;
  List<SentimentAnalysis> get sentimentHistory => _sentimentHistory;
  
  // Ajouter un événement de chute
  void addFallEvent(FallEvent event) {
    _fallHistory.insert(0, event);
    notifyListeners();
  }
  
  // Ajouter une analyse de sentiment
  void addSentimentAnalysis(SentimentAnalysis analysis) {
    _sentimentHistory.insert(0, analysis);
    notifyListeners();
  }
  
  // Obtenir les chutes par période
  List<FallEvent> getFallsByDateRange(DateTime start, DateTime end) {
    return _fallHistory.where((event) {
      return event.timestamp.isAfter(start) && event.timestamp.isBefore(end);
    }).toList();
  }
  
  // Obtenir les sentiments par période
  List<SentimentAnalysis> getSentimentsByDateRange(DateTime start, DateTime end) {
    return _sentimentHistory.where((analysis) {
      return analysis.timestamp.isAfter(start) && analysis.timestamp.isBefore(end);
    }).toList();
  }
  
  // Statistiques des chutes
  Map<String, dynamic> getFallStatistics() {
    return {
      'total': _fallHistory.length,
      'thisWeek': _getFallsInLastDays(7),
      'thisMonth': _getFallsInLastDays(30),
      'alertsSent': _fallHistory.where((e) => e.wasAlertSent).length,
    };
  }
  
  int _getFallsInLastDays(int days) {
    final cutoff = DateTime.now().subtract(Duration(days: days));
    return _fallHistory.where((e) => e.timestamp.isAfter(cutoff)).length;
  }
  
  // Statistiques des sentiments
  Map<String, dynamic> getSentimentStatistics() {
    if (_sentimentHistory.isEmpty) {
      return {
        'total': 0,
        'positive': 0,
        'neutral': 0,
        'negative': 0,
        'positivePercentage': 0.0,
        'negativePercentage': 0.0,
      };
    }
    
    int positive = _sentimentHistory.where((s) => s.sentiment == SentimentType.positive).length;
    int neutral = _sentimentHistory.where((s) => s.sentiment == SentimentType.neutral).length;
    int negative = _sentimentHistory.where((s) => s.sentiment == SentimentType.negative).length;
    int total = _sentimentHistory.length;
    
    return {
      'total': total,
      'positive': positive,
      'neutral': neutral,
      'negative': negative,
      'positivePercentage': (positive / total * 100).toStringAsFixed(1),
      'negativePercentage': (negative / total * 100).toStringAsFixed(1),
    };
  }
  
  // Exporter en CSV
  String exportToCSV(String type) {
    if (type == 'falls') {
      StringBuffer csv = StringBuffer();
      csv.writeln('Date,Heure,Statut,Alerte Envoyée,Notes');
      
      for (var event in _fallHistory) {
        csv.writeln(
          '${event.timestamp.toLocal().toString().split(' ')[0]},'
          '${event.timestamp.toLocal().toString().split(' ')[1].substring(0, 8)},'
          '${event.status},'
          '${event.wasAlertSent ? "Oui" : "Non"},'
          '"${event.notes ?? ""}"'
        );
      }
      
      return csv.toString();
    } else if (type == 'sentiments') {
      StringBuffer csv = StringBuffer();
      csv.writeln('Date,Heure,Texte,Sentiment,Émotion,Confiance,Type');
      
      for (var analysis in _sentimentHistory) {
        csv.writeln(
          '${analysis.timestamp.toLocal().toString().split(' ')[0]},'
          '${analysis.timestamp.toLocal().toString().split(' ')[1].substring(0, 8)},'
          '"${analysis.text}",'
          '${analysis.sentiment.name},'
          '${analysis.emotion.name},'
          '${(analysis.confidence * 100).toStringAsFixed(1)}%,'
          '${analysis.isVoiceInput ? "Voix" : "Texte"}'
        );
      }
      
      return csv.toString();
    }
    
    return '';
  }
  
  // Effacer l'historique
  void clearFallHistory() {
    _fallHistory.clear();
    notifyListeners();
  }
  
  void clearSentimentHistory() {
    _sentimentHistory.clear();
    notifyListeners();
  }
  
  void clearAllHistory() {
    _fallHistory.clear();
    _sentimentHistory.clear();
    notifyListeners();
  }
  
  // Générer des données de test
  void generateTestData() {
    // Générer des chutes de test
    for (int i = 0; i < 10; i++) {
      _fallHistory.add(FallEvent(
        timestamp: DateTime.now().subtract(Duration(days: i * 2)),
        status: i % 3 == 0 ? 'Confirmée' : 'Suspectée',
        wasAlertSent: i % 3 == 0,
        notes: i % 2 == 0 ? 'Chute dans le salon' : null,
      ));
    }
    
    notifyListeners();
  }
}
