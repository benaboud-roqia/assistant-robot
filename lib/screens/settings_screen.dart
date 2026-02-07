import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    // Charger des contacts de test
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settings = Provider.of<SettingsProvider>(context, listen: false);
      if (settings.emergencyContacts.isEmpty) {
        settings.loadTestContacts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⚙️ Paramètres'),
        elevation: 2,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'reset') {
                _showResetDialog();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'reset',
                child: Row(
                  children: [
                    Icon(Icons.restore),
                    SizedBox(width: 8),
                    Text('Réinitialiser'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionTitle('🔐 Sécurité'),
              _buildEmergencyContactsCard(settings),
              const SizedBox(height: 12),
              _buildFallDetectionCard(settings),
              const SizedBox(height: 24),
              
              _buildSectionTitle('🗣️ Assistant'),
              _buildAssistantCard(settings),
              const SizedBox(height: 24),
              
              _buildSectionTitle('📡 Connexion'),
              _buildConnectionCard(settings),
              const SizedBox(height: 24),
              
              _buildSectionTitle('🧠 Intelligence Artificielle'),
              _buildAICard(settings),
              const SizedBox(height: 24),
              
              _buildSectionTitle('🔔 Notifications'),
              _buildNotificationsCard(settings),
              const SizedBox(height: 24),
              
              _buildAboutCard(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue.shade700,
        ),
      ),
    );
  }

  Widget _buildEmergencyContactsCard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.contact_phone, color: Colors.red),
            title: const Text(
              'Contacts d\'urgence',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${settings.emergencyContacts.length} contact(s)'),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => _showAddContactDialog(settings),
            ),
          ),
          const Divider(height: 1),
          ...settings.emergencyContacts.asMap().entries.map((entry) {
            final index = entry.key;
            final contact = entry.value;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.red.shade100,
                child: Text(
                  contact.name[0].toUpperCase(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
              title: Text(contact.name),
              subtitle: Text('${contact.phone} • ${contact.relationship}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  _showDeleteContactDialog(settings, index, contact.name);
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFallDetectionCard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.health_and_safety, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'Détection de chute',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Sensibilité
            const Text(
              'Sensibilité de détection',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                const Text('Faible', style: TextStyle(fontSize: 12)),
                Expanded(
                  child: Slider(
                    value: settings.fallSensitivity,
                    onChanged: (value) {
                      settings.setFallSensitivity(value);
                    },
                    divisions: 10,
                    label: '${(settings.fallSensitivity * 100).toInt()}%',
                  ),
                ),
                const Text('Élevée', style: TextStyle(fontSize: 12)),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Délai avant alerte
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Délai avant alerte',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                DropdownButton<int>(
                  value: settings.alertDelay,
                  items: [10, 20, 30, 40, 50, 60].map((seconds) {
                    return DropdownMenuItem(
                      value: seconds,
                      child: Text('$seconds secondes'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      settings.setAlertDelay(value);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssistantCard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.smart_toy, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Configuration de l\'assistant',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Langue
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Langue',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                DropdownButton<String>(
                  value: settings.language,
                  items: const [
                    DropdownMenuItem(value: 'fr', child: Text('🇫🇷 Français')),
                    DropdownMenuItem(value: 'ar', child: Text('🇩🇿 العربية')),
                    DropdownMenuItem(value: 'en', child: Text('🇬🇧 English')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      settings.setLanguage(value);
                    }
                  },
                ),
              ],
            ),
            
            const Divider(),
            
            // Type de voix
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Voix du robot',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                DropdownButton<String>(
                  value: settings.voiceType,
                  items: const [
                    DropdownMenuItem(value: 'female', child: Text('Féminine')),
                    DropdownMenuItem(value: 'male', child: Text('Masculine')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      settings.setVoiceType(value);
                    }
                  },
                ),
              ],
            ),
            
            const Divider(),
            
            // Volume
            const Text(
              'Volume',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                const Icon(Icons.volume_down, size: 20),
                Expanded(
                  child: Slider(
                    value: settings.volume,
                    onChanged: (value) {
                      settings.setVolume(value);
                    },
                    divisions: 10,
                    label: '${(settings.volume * 100).toInt()}%',
                  ),
                ),
                const Icon(Icons.volume_up, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectionCard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.wifi, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Connexion au robot',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Type de connexion
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Wi-Fi'),
                    value: 'wifi',
                    groupValue: settings.connectionType,
                    onChanged: (value) {
                      if (value != null) {
                        settings.setConnectionType(value);
                      }
                    },
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Bluetooth'),
                    value: 'bluetooth',
                    groupValue: settings.connectionType,
                    onChanged: (value) {
                      if (value != null) {
                        settings.setConnectionType(value);
                      }
                    },
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
            
            if (settings.connectionType == 'wifi') ...[
              const Divider(),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Adresse IP du robot',
                  hintText: '192.168.1.100',
                  prefixIcon: Icon(Icons.computer),
                ),
                controller: TextEditingController(
                  text: settings.robotIpAddress,
                ),
                onChanged: (value) {
                  settings.setRobotIpAddress(value);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Port',
                  hintText: '8080',
                  prefixIcon: Icon(Icons.settings_ethernet),
                ),
                keyboardType: TextInputType.number,
                controller: TextEditingController(
                  text: settings.robotPort.toString(),
                ),
                onChanged: (value) {
                  final port = int.tryParse(value);
                  if (port != null) {
                    settings.setRobotPort(port);
                  }
                },
              ),
            ],
            
            const SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  // Tester la connexion
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                  
                  final success = await settings.testRobotConnection();
                  
                  if (mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          success
                              ? '✓ Connexion réussie'
                              : '✗ Échec de la connexion',
                        ),
                        backgroundColor: success ? Colors.green : Colors.red,
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Tester la connexion'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAICard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.smart_toy, color: Colors.blue),
            title: const Text('Assistant IA'),
            subtitle: const Text('Activer l\'assistant intelligent'),
            value: settings.isAssistantEnabled,
            onChanged: (value) {
              settings.toggleAssistant(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(Icons.health_and_safety, color: Colors.red),
            title: const Text('Détection de chute'),
            subtitle: const Text('Surveillance automatique des chutes'),
            value: settings.isFallDetectionEnabled,
            onChanged: (value) {
              settings.toggleFallDetection(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(Icons.mood, color: Colors.purple),
            title: const Text('Analyse de sentiment'),
            subtitle: const Text('Comprendre vos émotions'),
            value: settings.isSentimentAnalysisEnabled,
            onChanged: (value) {
              settings.toggleSentimentAnalysis(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsCard(SettingsProvider settings) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.notifications, color: Colors.orange),
            title: const Text('Notifications'),
            subtitle: const Text('Recevoir des notifications'),
            value: settings.notificationsEnabled,
            onChanged: (value) {
              settings.toggleNotifications(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(Icons.volume_up, color: Colors.blue),
            title: const Text('Son'),
            subtitle: const Text('Activer les sons'),
            value: settings.soundEnabled,
            onChanged: (value) {
              settings.toggleSound(value);
            },
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(Icons.vibration, color: Colors.green),
            title: const Text('Vibration'),
            subtitle: const Text('Activer les vibrations'),
            value: settings.vibrationEnabled,
            onChanged: (value) {
              settings.toggleVibration(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard() {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.info, color: Colors.blue),
            title: const Text('À propos'),
            subtitle: const Text('Robot Assistant v1.0.0'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Robot Assistant',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(Icons.smart_toy, size: 48),
                children: [
                  const Text(
                    'Application de surveillance et d\'assistance intelligente '
                    'avec détection de chute, analyse de sentiment et assistant IA.',
                  ),
                ],
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.help, color: Colors.green),
            title: const Text('Aide & Support'),
            onTap: () {
              // Ouvrir l'aide
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.privacy_tip, color: Colors.purple),
            title: const Text('Confidentialité'),
            onTap: () {
              // Ouvrir la politique de confidentialité
            },
          ),
        ],
      ),
    );
  }

  void _showAddContactDialog(SettingsProvider settings) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final relationshipController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter un contact'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Téléphone',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: relationshipController,
                decoration: const InputDecoration(
                  labelText: 'Relation',
                  prefixIcon: Icon(Icons.family_restroom),
                  hintText: 'Ex: Famille, Médecin',
                ),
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
                  phoneController.text.isNotEmpty &&
                  relationshipController.text.isNotEmpty) {
                settings.addEmergencyContact(EmergencyContact(
                  name: nameController.text,
                  phone: phoneController.text,
                  relationship: relationshipController.text,
                ));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Contact ajouté'),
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

  void _showDeleteContactDialog(
    SettingsProvider settings,
    int index,
    String name,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer le contact'),
        content: Text('Voulez-vous supprimer $name ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              settings.removeEmergencyContact(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Contact supprimé'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Réinitialiser les paramètres'),
        content: const Text(
          'Voulez-vous restaurer les paramètres par défaut ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              final settings = Provider.of<SettingsProvider>(
                context,
                listen: false,
              );
              settings.resetToDefaults();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Paramètres réinitialisés'),
                ),
              );
            },
            child: const Text('Réinitialiser'),
          ),
        ],
      ),
    );
  }
}
