import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sentiment_provider.dart';
import '../providers/history_provider.dart';

class SentimentScreen extends StatefulWidget {
  const SentimentScreen({super.key});

  @override
  State<SentimentScreen> createState() => _SentimentScreenState();
}

class _SentimentScreenState extends State<SentimentScreen> {
  final TextEditingController _textController = TextEditingController();
  bool _isListening = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('😊 Analyse de Sentiment'),
        elevation: 2,
      ),
      body: Consumer<SentimentProvider>(
        builder: (context, sentiment, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildInputCard(sentiment),
                const SizedBox(height: 16),
                if (sentiment.isAnalyzing)
                  _buildAnalyzingIndicator()
                else if (sentiment.currentAnalysis != null)
                  _buildResultCard(sentiment.currentAnalysis!),
                const SizedBox(height: 16),
                _buildRecentAnalyses(sentiment),
                const SizedBox(height: 16),
                _buildInfoCard(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputCard(SentimentProvider sentiment) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comment vous sentez-vous ?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _textController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Exprimez vos émotions ici...\n\n'
                    'Ex: Je me sens heureux aujourd\'hui',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: sentiment.isAnalyzing
                        ? null
                        : () {
                            if (_textController.text.trim().isNotEmpty) {
                              sentiment.analyzeText(_textController.text);
                              
                              // Ajouter à l'historique
                              Future.delayed(const Duration(seconds: 2), () {
                                if (sentiment.currentAnalysis != null) {
                                  final history = Provider.of<HistoryProvider>(
                                    context,
                                    listen: false,
                                  );
                                  history.addSentimentAnalysis(
                                    sentiment.currentAnalysis!,
                                  );
                                }
                              });
                              
                              _textController.clear();
                            }
                          },
                    icon: const Icon(Icons.send),
                    label: const Text('Analyser le texte'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: sentiment.isAnalyzing
                      ? null
                      : () {
                          setState(() {
                            _isListening = !_isListening;
                          });
                          if (_isListening) {
                            // Simuler la reconnaissance vocale
                            Future.delayed(const Duration(seconds: 3), () {
                              if (_isListening) {
                                sentiment.analyzeVoice(
                                  'Je me sens un peu stressé aujourd\'hui',
                                );
                                
                                // Ajouter à l'historique
                                Future.delayed(
                                  const Duration(seconds: 2),
                                  () {
                                    if (sentiment.currentAnalysis != null) {
                                      final history =
                                          Provider.of<HistoryProvider>(
                                        context,
                                        listen: false,
                                      );
                                      history.addSentimentAnalysis(
                                        sentiment.currentAnalysis!,
                                      );
                                    }
                                  },
                                );
                                
                                setState(() {
                                  _isListening = false;
                                });
                              }
                            });
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: _isListening ? Colors.red : null,
                  ),
                  child: Icon(
                    _isListening ? Icons.mic : Icons.mic_none,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyzingIndicator() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Analyse en cours...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(SentimentAnalysis analysis) {
    Color sentimentColor;
    IconData sentimentIcon;
    String sentimentText;

    switch (analysis.sentiment) {
      case SentimentType.positive:
        sentimentColor = Colors.green;
        sentimentIcon = Icons.sentiment_satisfied;
        sentimentText = 'Positif';
        break;
      case SentimentType.neutral:
        sentimentColor = Colors.blue;
        sentimentIcon = Icons.sentiment_neutral;
        sentimentText = 'Neutre';
        break;
      case SentimentType.negative:
        sentimentColor = Colors.red;
        sentimentIcon = Icons.sentiment_dissatisfied;
        sentimentText = 'Négatif';
        break;
    }

    String emotionText = _getEmotionText(analysis.emotion);
    IconData emotionIcon = _getEmotionIcon(analysis.emotion);

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📊 Résultat de l\'analyse',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            
            // Sentiment
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: sentimentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: sentimentColor, width: 2),
              ),
              child: Row(
                children: [
                  Icon(sentimentIcon, color: sentimentColor, size: 40),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sentiment',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          sentimentText,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: sentimentColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Émotion
            if (analysis.emotion != EmotionType.none)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.purple, width: 2),
                ),
                child: Row(
                  children: [
                    Icon(emotionIcon, color: Colors.purple, size: 40),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Émotion détectée',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            emotionText,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            
            const SizedBox(height: 12),
            
            // Confiance
            Row(
              children: [
                const Text(
                  'Confiance : ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '${(analysis.confidence * 100).toStringAsFixed(1)}%',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            LinearProgressIndicator(
              value: analysis.confidence,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(sentimentColor),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            
            const SizedBox(height: 16),
            
            // Réaction du robot
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.smart_toy, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Consumer<SentimentProvider>(
                      builder: (context, sentiment, _) {
                        return Text(
                          sentiment.getRobotReaction(analysis),
                          style: const TextStyle(fontSize: 14),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Type d'entrée
            Row(
              children: [
                Icon(
                  analysis.isVoiceInput ? Icons.mic : Icons.keyboard,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 6),
                Text(
                  analysis.isVoiceInput ? 'Entrée vocale' : 'Entrée texte',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentAnalyses(SentimentProvider sentiment) {
    if (sentiment.history.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📝 Analyses récentes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...sentiment.history.take(3).map((analysis) {
              return _buildHistoryItem(analysis);
            }),
            if (sentiment.history.length > 3)
              TextButton(
                onPressed: () {
                  // Naviguer vers l'historique complet
                },
                child: const Text('Voir tout l\'historique'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(SentimentAnalysis analysis) {
    Color color;
    switch (analysis.sentiment) {
      case SentimentType.positive:
        color = Colors.green;
        break;
      case SentimentType.neutral:
        color = Colors.blue;
        break;
      case SentimentType.negative:
        color = Colors.red;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            _getSentimentIcon(analysis.sentiment),
            color: color,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  analysis.text.length > 50
                      ? '${analysis.text.substring(0, 50)}...'
                      : analysis.text,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatTimestamp(analysis.timestamp),
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue.shade700),
                const SizedBox(width: 8),
                const Text(
                  'À propos de l\'analyse',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'L\'analyse de sentiment utilise l\'intelligence artificielle pour comprendre '
              'votre état émotionnel à partir de vos messages texte ou vocaux.\n\n'
              'Le robot peut détecter :\n'
              '• Sentiment général (positif, neutre, négatif)\n'
              '• Émotions spécifiques (joie, tristesse, colère, stress)\n'
              '• Niveau de confiance de l\'analyse\n\n'
              'Ces informations aident le robot à mieux vous comprendre et vous assister.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getEmotionText(EmotionType emotion) {
    switch (emotion) {
      case EmotionType.joy:
        return 'Joie';
      case EmotionType.sadness:
        return 'Tristesse';
      case EmotionType.anger:
        return 'Colère';
      case EmotionType.stress:
        return 'Stress';
      case EmotionType.calm:
        return 'Calme';
      default:
        return 'Aucune';
    }
  }

  IconData _getEmotionIcon(EmotionType emotion) {
    switch (emotion) {
      case EmotionType.joy:
        return Icons.sentiment_very_satisfied;
      case EmotionType.sadness:
        return Icons.sentiment_very_dissatisfied;
      case EmotionType.anger:
        return Icons.warning;
      case EmotionType.stress:
        return Icons.psychology;
      case EmotionType.calm:
        return Icons.self_improvement;
      default:
        return Icons.help_outline;
    }
  }

  IconData _getSentimentIcon(SentimentType sentiment) {
    switch (sentiment) {
      case SentimentType.positive:
        return Icons.sentiment_satisfied;
      case SentimentType.neutral:
        return Icons.sentiment_neutral;
      case SentimentType.negative:
        return Icons.sentiment_dissatisfied;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inHours < 1) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inDays < 1) {
      return 'Il y a ${difference.inHours}h';
    } else {
      return 'Il y a ${difference.inDays}j';
    }
  }
}
