import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fall_detection_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/hand_detection_camera.dart';

class FallDetectionScreen extends StatefulWidget {
  const FallDetectionScreen({super.key});

  @override
  State<FallDetectionScreen> createState() => _FallDetectionScreenState();
}

class _FallDetectionScreenState extends State<FallDetectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚨 Détection de Chute'),
        elevation: 2,
        actions: [
          Consumer<FallDetectionProvider>(
            builder: (context, fallDetection, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    fallDetection.isMonitoring ? '🟢 Actif' : '⚪ Inactif',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: fallDetection.isMonitoring
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<FallDetectionProvider>(
        builder: (context, fallDetection, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildStatusCard(fallDetection),
                const SizedBox(height: 16),
                _buildCameraFeed(fallDetection),
                const SizedBox(height: 16),
                if (fallDetection.isAlertActive)
                  _buildAlertCountdown(fallDetection),
                if (fallDetection.status == FallStatus.confirmed)
                  _buildConfirmedAlert(),
                const SizedBox(height: 16),
                _buildControlButtons(fallDetection),
                const SizedBox(height: 16),
                _buildInfoCard(),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Consumer<FallDetectionProvider>(
        builder: (context, fallDetection, _) {
          return FloatingActionButton.extended(
            onPressed: () {
              _showEmergencyDialog(context, fallDetection);
            },
            backgroundColor: Colors.red,
            icon: const Icon(Icons.warning),
            label: const Text('ALERTE MANUELLE'),
          );
        },
      ),
    );
  }

  Widget _buildStatusCard(FallDetectionProvider fallDetection) {
    Color statusColor;
    IconData statusIcon;
    String statusText;
    String statusDescription;

    switch (fallDetection.status) {
      case FallStatus.normal:
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        statusText = 'Normal';
        statusDescription = 'Aucune chute détectée';
        break;
      case FallStatus.suspected:
        statusColor = Colors.orange;
        statusIcon = Icons.warning;
        statusText = 'Chute suspectée';
        statusDescription = 'Analyse en cours...';
        break;
      case FallStatus.confirmed:
        statusColor = Colors.red;
        statusIcon = Icons.emergency;
        statusText = 'Chute confirmée';
        statusDescription = 'Alerte envoyée aux contacts';
        break;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            statusColor.withOpacity(0.8),
            statusColor,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              statusIcon,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  statusDescription,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraFeed(FallDetectionProvider fallDetection) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Stack(
        children: [
          // Widget caméra avec détection de mains
          HandDetectionCamera(
            isActive: fallDetection.isMonitoring,
            onHandDetected: (detected) {
              // Callback quand des mains sont détectées
              debugPrint('Mains détectées: $detected');
            },
          ),
          
          // Badge EN DIRECT
          if (fallDetection.isMonitoring)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.fiber_manual_record,
                      color: Colors.white,
                      size: 12,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'EN DIRECT',
                      style: TextStyle(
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
      ),
    );
  }

  Widget _buildAlertCountdown(FallDetectionProvider fallDetection) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.orange,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.timer,
            color: Colors.orange,
            size: 48,
          ),
          const SizedBox(height: 12),
          const Text(
            'Est-ce que ça va ?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Alerte dans ${fallDetection.alertCountdown} secondes',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                fallDetection.cancelAlert();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Alerte annulée'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              icon: const Icon(Icons.check),
              label: const Text('JE VAIS BIEN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.all(16),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmedAlert() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.red,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.emergency,
            color: Colors.red,
            size: 48,
          ),
          const SizedBox(height: 12),
          const Text(
            '🚨 Alerte envoyée',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Les contacts d\'urgence ont été notifiés',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButtons(FallDetectionProvider fallDetection) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              if (fallDetection.isMonitoring) {
                fallDetection.stopMonitoring();
              } else {
                fallDetection.startMonitoring();
              }
            },
            icon: Icon(
              fallDetection.isMonitoring ? Icons.stop : Icons.play_arrow,
            ),
            label: Text(
              fallDetection.isMonitoring
                  ? 'Arrêter surveillance'
                  : 'Démarrer surveillance',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: fallDetection.isMonitoring
                  ? Colors.red
                  : Colors.green,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () {
            fallDetection.simulateFallDetection();
          },
          icon: const Icon(Icons.bug_report),
          label: const Text('Test'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(16),
          ),
        ),
      ],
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
                  'Comment ça fonctionne ?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoItem(
              '1. Surveillance continue',
              'La caméra analyse votre posture en temps réel',
            ),
            _buildInfoItem(
              '2. Détection intelligente',
              'L\'IA détecte les chutes et l\'immobilité',
            ),
            _buildInfoItem(
              '3. Confirmation vocale',
              'Le robot demande si vous allez bien',
            ),
            _buildInfoItem(
              '4. Alerte automatique',
              'Contacts d\'urgence notifiés après 30s',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEmergencyDialog(
    BuildContext context,
    FallDetectionProvider fallDetection,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text('Alerte d\'urgence'),
          ],
        ),
        content: const Text(
          'Voulez-vous déclencher une alerte manuelle ?\n\n'
          'Les contacts d\'urgence seront immédiatement notifiés.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              fallDetection.triggerManualAlert();
              Navigator.pop(context);
              
              // Ajouter à l'historique
              final history = Provider.of<HistoryProvider>(
                context,
                listen: false,
              );
              history.addFallEvent(FallEvent(
                timestamp: DateTime.now(),
                status: 'Alerte manuelle',
                wasAlertSent: true,
                notes: 'Déclenchée par l\'utilisateur',
              ));
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('🚨 Alerte d\'urgence envoyée'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('ENVOYER ALERTE'),
          ),
        ],
      ),
    );
  }
}
