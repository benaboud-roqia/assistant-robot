import 'package:flutter/foundation.dart';
import 'dart:async';

class Medication {
  final String id;
  final String name;
  final String dosage;
  final List<String> times; // Format: "HH:mm"
  final String frequency; // daily, weekly, etc.
  final String? notes;
  final bool isActive;

  Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.times,
    this.frequency = 'daily',
    this.notes,
    this.isActive = true,
  });

  Medication copyWith({
    String? id,
    String? name,
    String? dosage,
    List<String>? times,
    String? frequency,
    String? notes,
    bool? isActive,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      times: times ?? this.times,
      frequency: frequency ?? this.frequency,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
    );
  }
}

class MedicationIntake {
  final String medicationId;
  final String medicationName;
  final DateTime scheduledTime;
  final DateTime? takenTime;
  final bool isTaken;
  final bool isSkipped;

  MedicationIntake({
    required this.medicationId,
    required this.medicationName,
    required this.scheduledTime,
    this.takenTime,
    this.isTaken = false,
    this.isSkipped = false,
  });
}

class MedicationProvider with ChangeNotifier {
  List<Medication> _medications = [];
  List<MedicationIntake> _intakeHistory = [];
  Timer? _reminderTimer;

  List<Medication> get medications => _medications;
  List<MedicationIntake> get intakeHistory => _intakeHistory;

  MedicationProvider() {
    _startReminderTimer();
    _loadTestData();
  }

  // Charger des données de test
  void _loadTestData() {
    _medications = [
      Medication(
        id: '1',
        name: 'Aspirine',
        dosage: '100mg',
        times: ['08:00', '20:00'],
        notes: 'Prendre avec de l\'eau',
      ),
      Medication(
        id: '2',
        name: 'Vitamine D',
        dosage: '1000 UI',
        times: ['14:00'],
        notes: 'Après le repas',
      ),
      Medication(
        id: '3',
        name: 'Médicament pour la tension',
        dosage: '5mg',
        times: ['09:00', '21:00'],
        notes: 'Important : ne pas oublier',
      ),
    ];
    notifyListeners();
  }

  // Ajouter un médicament
  void addMedication(Medication medication) {
    _medications.add(medication);
    notifyListeners();
  }

  // Modifier un médicament
  void updateMedication(String id, Medication medication) {
    final index = _medications.indexWhere((m) => m.id == id);
    if (index != -1) {
      _medications[index] = medication;
      notifyListeners();
    }
  }

  // Supprimer un médicament
  void deleteMedication(String id) {
    _medications.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  // Activer/désactiver un médicament
  void toggleMedication(String id) {
    final index = _medications.indexWhere((m) => m.id == id);
    if (index != -1) {
      _medications[index] = _medications[index].copyWith(
        isActive: !_medications[index].isActive,
      );
      notifyListeners();
    }
  }

  // Marquer comme pris
  void markAsTaken(String medicationId, DateTime scheduledTime) {
    final medication = _medications.firstWhere((m) => m.id == medicationId);
    
    _intakeHistory.add(MedicationIntake(
      medicationId: medicationId,
      medicationName: medication.name,
      scheduledTime: scheduledTime,
      takenTime: DateTime.now(),
      isTaken: true,
    ));
    
    notifyListeners();
  }

  // Marquer comme oublié
  void markAsSkipped(String medicationId, DateTime scheduledTime) {
    final medication = _medications.firstWhere((m) => m.id == medicationId);
    
    _intakeHistory.add(MedicationIntake(
      medicationId: medicationId,
      medicationName: medication.name,
      scheduledTime: scheduledTime,
      isSkipped: true,
    ));
    
    notifyListeners();
  }

  // Obtenir les médicaments du jour
  List<Map<String, dynamic>> getTodayMedications() {
    final now = DateTime.now();
    final List<Map<String, dynamic>> todayMeds = [];

    for (var medication in _medications.where((m) => m.isActive)) {
      for (var time in medication.times) {
        final parts = time.split(':');
        final scheduledTime = DateTime(
          now.year,
          now.month,
          now.day,
          int.parse(parts[0]),
          int.parse(parts[1]),
        );

        // Vérifier si déjà pris
        final intake = _intakeHistory.firstWhere(
          (i) =>
              i.medicationId == medication.id &&
              i.scheduledTime.year == scheduledTime.year &&
              i.scheduledTime.month == scheduledTime.month &&
              i.scheduledTime.day == scheduledTime.day &&
              i.scheduledTime.hour == scheduledTime.hour &&
              i.scheduledTime.minute == scheduledTime.minute,
          orElse: () => MedicationIntake(
            medicationId: '',
            medicationName: '',
            scheduledTime: scheduledTime,
          ),
        );

        todayMeds.add({
          'medication': medication,
          'scheduledTime': scheduledTime,
          'isTaken': intake.isTaken,
          'isSkipped': intake.isSkipped,
          'isPast': scheduledTime.isBefore(now),
          'isUpcoming': scheduledTime.isAfter(now),
        });
      }
    }

    // Trier par heure
    todayMeds.sort((a, b) =>
        (a['scheduledTime'] as DateTime).compareTo(b['scheduledTime'] as DateTime));

    return todayMeds;
  }

  // Obtenir les prochains rappels
  List<Map<String, dynamic>> getUpcomingReminders() {
    final now = DateTime.now();
    return getTodayMedications()
        .where((m) => m['isUpcoming'] == true && m['isTaken'] == false)
        .toList();
  }

  // Obtenir les médicaments manqués
  List<Map<String, dynamic>> getMissedMedications() {
    return getTodayMedications()
        .where((m) => m['isPast'] == true && m['isTaken'] == false && m['isSkipped'] == false)
        .toList();
  }

  // Statistiques
  Map<String, int> getStatistics() {
    final today = DateTime.now();
    final todayIntakes = _intakeHistory.where((i) =>
        i.scheduledTime.year == today.year &&
        i.scheduledTime.month == today.month &&
        i.scheduledTime.day == today.day);

    return {
      'total': todayIntakes.length,
      'taken': todayIntakes.where((i) => i.isTaken).length,
      'skipped': todayIntakes.where((i) => i.isSkipped).length,
      'missed': getMissedMedications().length,
    };
  }

  // Timer pour les rappels
  void _startReminderTimer() {
    _reminderTimer?.cancel();
    _reminderTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _checkReminders();
    });
  }

  void _checkReminders() {
    final upcoming = getUpcomingReminders();
    for (var med in upcoming) {
      final scheduledTime = med['scheduledTime'] as DateTime;
      final now = DateTime.now();
      final difference = scheduledTime.difference(now).inMinutes;

      // Rappel 5 minutes avant
      if (difference == 5) {
        _sendReminder(med['medication'] as Medication, scheduledTime);
      }
    }
  }

  void _sendReminder(Medication medication, DateTime scheduledTime) {
    debugPrint('🔔 Rappel : ${medication.name} dans 5 minutes');
    // Ici, on pourrait déclencher une notification
    // ou faire parler le robot
  }

  @override
  void dispose() {
    _reminderTimer?.cancel();
    super.dispose();
  }
}
