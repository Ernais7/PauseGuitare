import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:pauseguitare/theme/app_colors.dart';

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_outlined,
            size: 72,
            color: AppColors.primary,
          ),
          const SizedBox(height: 24),
          const Text(
            'Activez les notifications pour cette application dans les réglages de votre appareil, pour choisir les informations à recevoir.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              AppSettings.openAppSettings(type: AppSettingsType.notification);
            },
            icon: const Icon(Icons.settings_outlined),
            label: const Text('Accéder aux réglages'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
