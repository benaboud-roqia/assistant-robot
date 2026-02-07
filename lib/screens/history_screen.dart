import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/history_provider.dart';
import '../providers/sentiment_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTimeRange? _selectedDateRange;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    
    // Générer des données de test au premier lancement
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final history = Provider.of<HistoryProvider>(context, listen: false);
      if (history.fallHistory.isEmpty) {
        history.generateTestData();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📊 Historique & Rapports'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
            tooltip: 'Filtrer par date',
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'export_falls') {
                _exportData('falls');
              } else if (value == 'export_sentiments') {
                _exportData('sentiments');
              } else if (value == 'clear') {
                _showClearDialog();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'export_falls',
                child: Row(
                  children: [
                    Icon(Icons.download),
                    SizedBox(width: 8),
                    Text('Exporter chutes (CSV)'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'export_sentiments',
                child: Row(
                  children: [
                    Icon(Icons.download),
                    SizedBox(width: 8),
                    Text('Exporter sentiments (CSV)'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'clear',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Effacer l\'historique'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.health_and_safety), text: 'Chutes'),
            Tab(icon: Icon(Icons.mood), text: 'Sentiments'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFallsTab(),
          _buildSentimentsTab(),
        ],
      ),
    );
  }

  Widget _buildFallsTab() {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        final stats = history.getFallStatistics();
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStatisticsCard(
                'Statistiques des chutes',
                [
                  _StatItem('Total', '${stats['total']}', Icons.warning),
                  _StatItem(
                    'Cette semaine',
                    '${stats['thisWeek']}',
                    Icons.calendar_today,
                  ),
                  _StatItem(
                    'Ce mois',
                    '${stats['thisMonth']}',
                    Icons.calendar_month,
                  ),
                  _StatItem(
                    'Alertes envoyées',
                    '${stats['alertsSent']}',
                    Icons.notifications_active,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (history.fallHistory.isNotEmpty) ...[
                _buildFallsChart(history),
                const SizedBox(height: 16),
                _buildFallsList(history),
              ] else
                _buildEmptyState('Aucune chute enregistrée'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSentimentsTab() {
    return Consumer<HistoryProvider>(
      builder: (context, history, _) {
        final stats = history.getSentimentStatistics();
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStatisticsCard(
                'Statistiques des sentiments',
                [
                  _StatItem('Total', '${stats['total']}', Icons.analytics),
                  _StatItem(
                    'Positifs',
                    '${stats['positive']} (${stats['positivePercentage']}%)',
                    Icons.sentiment_satisfied,
                    Colors.green,
                  ),
                  _StatItem(
                    'Neutres',
                    '${stats['neutral']}',
                    Icons.sentiment_neutral,
                    Colors.blue,
                  ),
                  _StatItem(
                    'Négatifs',
                    '${stats['negative']} (${stats['negativePercentage']}%)',
                    Icons.sentiment_dissatisfied,
                    Colors.red,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (history.sentimentHistory.isNotEmpty) ...[
                _buildSentimentsPieChart(history),
                const SizedBox(height: 16),
                _buildSentimentsList(history),
              ] else
                _buildEmptyState('Aucune analyse enregistrée'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatisticsCard(String title, List<_StatItem> items) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.5,
              children: items.map((item) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (item.color ?? Colors.blue).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: (item.color ?? Colors.blue).withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item.icon,
                        color: item.color ?? Colors.blue,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item.label,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              item.value,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: item.color ?? Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallsChart(HistoryProvider history) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📈 Évolution des chutes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: _generateFallsSpots(history),
                      isCurved: true,
                      color: Colors.red,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<FlSpot> _generateFallsSpots(HistoryProvider history) {
    final last7Days = List.generate(7, (i) {
      return DateTime.now().subtract(Duration(days: 6 - i));
    });
    
    return last7Days.asMap().entries.map((entry) {
      final day = entry.value;
      final count = history.fallHistory.where((event) {
        return event.timestamp.year == day.year &&
               event.timestamp.month == day.month &&
               event.timestamp.day == day.day;
      }).length;
      
      return FlSpot(entry.key.toDouble(), count.toDouble());
    }).toList();
  }

  Widget _buildSentimentsPieChart(HistoryProvider history) {
    final stats = history.getSentimentStatistics();
    final total = stats['total'] as int;
    
    if (total == 0) return const SizedBox.shrink();
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📊 Répartition des sentiments',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: (stats['positive'] as int).toDouble(),
                      title: '${stats['positive']}',
                      color: Colors.green,
                      radius: 80,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PieChartSectionData(
                      value: (stats['neutral'] as int).toDouble(),
                      title: '${stats['neutral']}',
                      color: Colors.blue,
                      radius: 80,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PieChartSectionData(
                      value: (stats['negative'] as int).toDouble(),
                      title: '${stats['negative']}',
                      color: Colors.red,
                      radius: 80,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem('Positif', Colors.green),
                _buildLegendItem('Neutre', Colors.blue),
                _buildLegendItem('Négatif', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildFallsList(HistoryProvider history) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '📋 Liste des événements',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: history.fallHistory.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final event = history.fallHistory[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: event.wasAlertSent
                      ? Colors.red.shade100
                      : Colors.orange.shade100,
                  child: Icon(
                    event.wasAlertSent ? Icons.emergency : Icons.warning,
                    color: event.wasAlertSent ? Colors.red : Colors.orange,
                  ),
                ),
                title: Text(event.status),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatDateTime(event.timestamp),
                      style: const TextStyle(fontSize: 12),
                    ),
                    if (event.notes != null)
                      Text(
                        event.notes!,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
                trailing: event.wasAlertSent
                    ? const Chip(
                        label: Text('Alerte', style: TextStyle(fontSize: 10)),
                        backgroundColor: Colors.red,
                        labelStyle: TextStyle(color: Colors.white),
                        padding: EdgeInsets.symmetric(horizontal: 8),
                      )
                    : null,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSentimentsList(HistoryProvider history) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '📋 Liste des analyses',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: history.sentimentHistory.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final analysis = history.sentimentHistory[index];
              Color color;
              IconData icon;
              
              switch (analysis.sentiment) {
                case SentimentType.positive:
                  color = Colors.green;
                  icon = Icons.sentiment_satisfied;
                  break;
                case SentimentType.neutral:
                  color = Colors.blue;
                  icon = Icons.sentiment_neutral;
                  break;
                case SentimentType.negative:
                  color = Colors.red;
                  icon = Icons.sentiment_dissatisfied;
                  break;
              }
              
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.2),
                  child: Icon(icon, color: color),
                ),
                title: Text(
                  analysis.text.length > 50
                      ? '${analysis.text.substring(0, 50)}...'
                      : analysis.text,
                ),
                subtitle: Text(
                  _formatDateTime(analysis.timestamp),
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      analysis.isVoiceInput ? Icons.mic : Icons.keyboard,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(analysis.confidence * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} '
        '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _showFilterDialog() {
    // Implémenter le dialogue de filtre par date
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrer par date'),
        content: const Text('Fonctionnalité à venir'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _exportData(String type) {
    final history = Provider.of<HistoryProvider>(context, listen: false);
    final csv = history.exportToCSV(type);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          type == 'falls'
              ? 'Données des chutes exportées'
              : 'Données des sentiments exportées',
        ),
        action: SnackBarAction(
          label: 'Voir',
          onPressed: () {
            // Afficher le CSV
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Données CSV'),
                content: SingleChildScrollView(
                  child: Text(csv),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Fermer'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showClearDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Effacer l\'historique'),
        content: const Text(
          'Voulez-vous vraiment effacer tout l\'historique ?\n'
          'Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              final history = Provider.of<HistoryProvider>(
                context,
                listen: false,
              );
              history.clearAllHistory();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Historique effacé'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Effacer'),
          ),
        ],
      ),
    );
  }
}

class _StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color? color;

  _StatItem(this.label, this.value, this.icon, [this.color]);
}
