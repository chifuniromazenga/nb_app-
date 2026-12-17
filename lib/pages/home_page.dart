import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../widgets/bank_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    required this.onSend,
    required this.onTopUp,
    required this.onPayBills,
    required this.onScan,
    required this.onSeeAll,
    required this.onViewGoals,
    super.key,
  });

  final VoidCallback onSend;
  final VoidCallback onTopUp;
  final VoidCallback onPayBills;
  final VoidCallback onScan;
  final VoidCallback onSeeAll;
  final VoidCallback onViewGoals;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Good morning,',
                      style: TextStyle(color: BankColors.muted, fontSize: 14),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Ivanah Mazenga',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: BankColors.navy,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Notifications',
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: BankColors.navy,
                ),
              ),
              const SizedBox(width: 8),
              const CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFE2F2EB),
                child: Text(
                  'IM',
                  style: TextStyle(
                    color: BankColors.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const _BalanceCard(),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _QuickAction(
                  icon: Icons.arrow_upward_rounded,
                  label: 'Send',
                  color: BankColors.green,
                  onTap: onSend,
                ),
              ),
              Expanded(
                child: _QuickAction(
                  icon: Icons.add_rounded,
                  label: 'Top up',
                  color: const Color(0xFF4786C6),
                  onTap: onTopUp,
                ),
              ),
              Expanded(
                child: _QuickAction(
                  icon: Icons.receipt_long_rounded,
                  label: 'Pay bills',
                  color: const Color(0xFFE99C4B),
                  onTap: onPayBills,
                ),
              ),
              Expanded(
                child: _QuickAction(
                  icon: Icons.qr_code_scanner_rounded,
                  label: 'Scan',
                  color: const Color(0xFF8A71C8),
                  onTap: onScan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          _SectionHeading(
            title: 'Recent transactions',
            action: 'See all',
            onTap: onSeeAll,
          ),
          const SizedBox(height: 10),
          const BankTransactionTile(
            icon: Icons.shopping_bag_outlined,
            iconColor: Color(0xFFE99C4B),
            title: 'Fresh Market',
            subtitle: 'Today, 10:42 AM',
            amount: '- K 485.00',
            isIncoming: false,
          ),
          const BankTransactionTile(
            icon: Icons.south_west_rounded,
            iconColor: BankColors.green,
            title: 'Salary payment',
            subtitle: 'Yesterday, 8:15 AM',
            amount: '+ K 12,500.00',
            isIncoming: true,
          ),
          const BankTransactionTile(
            icon: Icons.phone_android_rounded,
            iconColor: Color(0xFF4786C6),
            title: 'Airtime top-up',
            subtitle: 'Monday, 4:28 PM',
            amount: '- K 150.00',
            isIncoming: false,
          ),
          const SizedBox(height: 20),
          _SectionHeading(
            title: 'Saving for your goals',
            action: 'View goals',
            onTap: onViewGoals,
          ),
          const SizedBox(height: 12),
          const _SavingsGoalCard(),
        ],
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [BankColors.navy, Color(0xFF1E5960)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: BankColors.navy.withValues(alpha: 0.17),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'TOTAL BALANCE',
                  style: TextStyle(
                    color: Color(0xFFB7CFD0),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Icon(
                Icons.more_horiz_rounded,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'K 24,580.50',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Icon(
                Icons.account_balance_wallet_outlined,
                size: 18,
                color: Color(0xFFB7CFD0),
              ),
              const SizedBox(width: 8),
              const Text(
                'Everyday account',
                style: TextStyle(color: Color(0xFFB7CFD0), fontSize: 13),
              ),
              const Spacer(),
              const Text(
                '••••  4829',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.11),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: BankColors.navy,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.action,
    required this.onTap,
  });

  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: BankColors.navy,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: BankColors.green,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          ),
          child: Text(action),
        ),
      ],
    );
  }
}

class _SavingsGoalCard extends StatelessWidget {
  const _SavingsGoalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1D9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.flight_takeoff_rounded,
                  color: Color(0xFFE99C4B),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trip to Zanzibar',
                      style: TextStyle(
                        color: BankColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'K 3,200 of K 5,000',
                      style: TextStyle(color: BankColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Text(
                '64%',
                style: TextStyle(
                  color: BankColors.green,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: const LinearProgressIndicator(
              value: 0.64,
              minHeight: 8,
              backgroundColor: Color(0xFFE9EFF0),
              valueColor: AlwaysStoppedAnimation<Color>(BankColors.green),
            ),
          ),
        ],
      ),
    );
  }
}
