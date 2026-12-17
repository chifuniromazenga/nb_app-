import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../widgets/bank_widgets.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BankPageScaffold(
      title: 'Profile',
      subtitle: 'Your account and preferences',
      child: Column(
        children: [
          const SizedBox(height: 8),
          const CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xFFE2F2EB),
            child: Text(
              'IM',
              style: TextStyle(
                color: BankColors.navy,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ivanah Mazenga',
            style: TextStyle(
              color: BankColors.navy,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'ivanah.mazenga@email.com',
            style: TextStyle(color: BankColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 24),
          const BankSettingsRow(
            icon: Icons.person_outline_rounded,
            title: 'Personal information',
          ),
          const BankSettingsRow(
            icon: Icons.security_rounded,
            title: 'Security and privacy',
          ),
          const BankSettingsRow(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
          ),
          const BankSettingsRow(
            icon: Icons.help_outline_rounded,
            title: 'Help and support',
          ),
          const BankSettingsRow(
            icon: Icons.info_outline_rounded,
            title: 'About National Bank',
          ),
        ],
      ),
    );
  }
}
