import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medication_provider.dart';
import '../services/voice_service.dart';

class MedicationScreen extends StatelessWidget {
  const MedicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('💊 Rappel de Médicaments'),
        elevation: 2,
      ),
      body: Consumer<MedicationProvider>(
        builder: (context, medicationProvider, _) {
          final todayMeds = medicationProvider.getTodayMedications();
          final stats = medicationProvider.getStatistics();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildStatisticsCard(stats),
                const SizedBox(height: 16),
                _buildTodayMedicationsCard(context, todayMeds),
                const SizedBox(height: 16),
                _buildAllMedicationsCard(context, medicationProvider),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddMedicationDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildStatisticsCard(Map<String, int> stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade400, Colors.blue.shade600],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Aujourd\'hui',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('✅', 'Pris', stats['taken'] ?? 0, Colors.green),
              _buildStatItem('⏰', 'À venir', stats['total']! - stats['taken']! - stats['skipped']!, Colors.orange),
              _buildStatItem('❌', 'Manqués', stats['missed'] ?? 0, Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String icon, String label, int value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            icon,
            style: const TextStyle(fontSize: 24),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildTodayMedicationsCard(
    BuildContext context,
    List<Map<String, dynamic>> todayMeds,
  ) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '📅 Planning du Jour',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),
          if (todayMeds.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'Aucun médicament aujourd\'hui',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todayMeds.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final medData = todayMeds[index];
                final medication = medData['medication'] as Medication;
                final scheduledTime = medData['scheduledTime'] as DateTime;
                final isTaken = medData['isTaken'] as bool;
                final isPast = medData['isPast'] as bool;

                return _buildMedicationTimeItem(
                  context,
                  medication,
                  scheduledTime,
                  isTaken,
                  isPast,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildMedicationTimeItem(
    BuildContext context,
    Medication medication,
    DateTime scheduledTime,
    bool isTaken,
    bool isPast,
  ) {
    Color statusColor = isTaken
        ? Colors.green
        : isPast
            ? Colors.red
            : Colors.orange;

    IconData statusIcon = isTaken
        ? Icons.check_circle
        : isPast
            ? Icons.warning
            : Icons.schedule;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: statusColor.withOpacity(0.2),
        child: Icon(statusIcon, color: statusColor),
      ),
      title: Text(
        medication.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          decoration: isTaken ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${medication.dosage} - ${_formatTime(scheduledTime)}'),
          if (medication.notes != null)
            Text(
              medication.notes!,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
        ],
      ),
      trailing: isTaken
          ? const Chip(
              label: Text('Pris', style: TextStyle(fontSize: 10)),
              backgroundColor: Colors.green,
              labelStyle: TextStyle(color: Colors.white),
              padding: EdgeInsets.symmetric(horizontal: 8),
            )
          : ElevatedButton(
              onPressed: () => _markAsTaken(context, medication, scheduledTime),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: const Text('J\'ai pris'),
            ),
    );
  }

  Widget _buildAllMedicationsCard(
    BuildContext context,
    MedicationProvider provider,
  ) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '💊 Tous les Médicaments',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: provider.medications.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final medication = provider.medications[index];
              return _buildMedicationItem(context, medication, provider);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationItem(
    BuildContext context,
    Medication medication,
    MedicationProvider provider,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: medication.isActive
            ? Colors.blue.withOpacity(0.2)
            : Colors.grey.withOpacity(0.2),
        child: Icon(
          Icons.medication,
          color: medication.isActive ? Colors.blue : Colors.grey,
        ),
      ),
      title: Text(
        medication.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: medication.isActive ? Colors.black : Colors.grey,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${medication.dosage} - ${medication.times.join(", ")}'),
          if (medication.notes != null)
            Text(
              medication.notes!,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Switch(
            value: medication.isActive,
            onChanged: (value) => provider.toggleMedication(medication.id),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _showDeleteDialog(context, medication, provider);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Supprimer'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  void _markAsTaken(
    BuildContext context,
    Medication medication,
    DateTime scheduledTime,
  ) {
    final provider = Provider.of<MedicationProvider>(context, listen: false);
    provider.markAsTaken(medication.id, scheduledTime);

    // Faire parler le robot
    VoiceService.instance.speak('Très bien ! ${medication.name} marqué comme pris.');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ ${medication.name} marqué comme pris'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showAddMedicationDialog(BuildContext context) {
    final nameController = TextEditingController();
    final dosageController = TextEditingController();
    final notesController = TextEditingController();
    final List<TimeOfDay> selectedTimes = [];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter un médicament'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom du médicament',
                  prefixIcon: Icon(Icons.medication),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dosageController,
                decoration: const InputDecoration(
                  labelText: 'Dosage',
                  prefixIcon: Icon(Icons.science),
                  hintText: 'Ex: 100mg, 1 comprimé',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optionnel)',
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) {
                    selectedTimes.add(time);
                  }
                },
                icon: const Icon(Icons.access_time),
                label: const Text('Ajouter une heure'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  dosageController.text.isNotEmpty &&
                  selectedTimes.isNotEmpty) {
                final provider = Provider.of<MedicationProvider>(
                  context,
                  listen: false,
                );

                provider.addMedication(Medication(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  dosage: dosageController.text,
                  times: selectedTimes
                      .map((t) =>
                          '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}')
                      .toList(),
                  notes: notesController.text.isEmpty
                      ? null
                      : notesController.text,
                ));

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('✅ Médicament ajouté'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    Medication medication,
    MedicationProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer le médicament'),
        content: Text('Voulez-vous supprimer ${medication.name} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.deleteMedication(medication.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Médicament supprimé'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}
