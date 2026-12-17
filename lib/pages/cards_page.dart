import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../widgets/bank_widgets.dart';

class CardsPage extends StatefulWidget {
  const CardsPage({super.key});

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  bool _isFrozen = false;

  @override
  Widget build(BuildContext context) {
    return BankPageScaffold(
      title: 'My cards',
      subtitle: 'Manage your cards',
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 205,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [BankColors.navy, Color(0xFF287B70)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.account_balance, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'NATIONAL BANK',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.contactless_rounded, color: Colors.white70),
                  ],
                ),
                const Spacer(),
                const Text(
                  '••••  ••••  ••••  4829',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(
                      child: Text(
                        'IVANAH MAZENGA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    Text(
                      'VISA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            child: SwitchListTile(
              value: _isFrozen,
              onChanged: (value) => setState(() => _isFrozen = value),
              secondary: const Icon(Icons.ac_unit_rounded, color: BankColors.navy),
              title: const Text('Freeze card'),
              subtitle: Text(
                _isFrozen
                    ? 'Your card is temporarily frozen'
                    : 'Lock your card temporarily',
              ),
              activeTrackColor: BankColors.green,
            ),
          ),
          const SizedBox(height: 8),
          const BankSettingsRow(
            icon: Icons.lock_outline_rounded,
            title: 'Change card PIN',
          ),
          const BankSettingsRow(
            icon: Icons.tune_rounded,
            title: 'Card spending limits',
          ),
          const BankSettingsRow(
            icon: Icons.history_rounded,
            title: 'Card activity',
          ),
        ],
      ),
    );
  }
}
