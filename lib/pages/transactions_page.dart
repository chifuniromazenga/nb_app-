import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../widgets/bank_widgets.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BankPageScaffold(
      title: 'Transactions',
      subtitle: 'Your recent account activity',
      child: const Column(
        children: [
          BankDateHeading(label: 'Today'),
          BankTransactionTile(
            icon: Icons.shopping_bag_outlined,
            iconColor: Color(0xFFE99C4B),
            title: 'Fresh Market',
            subtitle: '10:42 AM · Card payment',
            amount: '- K 485.00',
            isIncoming: false,
          ),
          BankTransactionTile(
            icon: Icons.phone_android_rounded,
            iconColor: Color(0xFF4786C6),
            title: 'Airtime top-up',
            subtitle: '9:18 AM · Mobile money',
            amount: '- K 150.00',
            isIncoming: false,
          ),
          SizedBox(height: 18),
          BankDateHeading(label: 'Yesterday'),
          BankTransactionTile(
            icon: Icons.south_west_rounded,
            iconColor: BankColors.green,
            title: 'Salary payment',
            subtitle: '8:15 AM · Bank transfer',
            amount: '+ K 12,500.00',
            isIncoming: true,
          ),
          BankTransactionTile(
            icon: Icons.local_cafe_outlined,
            iconColor: Color(0xFF8A71C8),
            title: 'The Daily Grind',
            subtitle: '7:34 AM · Card payment',
            amount: '- K 95.00',
            isIncoming: false,
          ),
          SizedBox(height: 18),
          BankDateHeading(label: 'Monday, 12 May'),
          BankTransactionTile(
            icon: Icons.electric_bolt_rounded,
            iconColor: Color(0xFFE99C4B),
            title: 'Electricity bill',
            subtitle: '4:28 PM · Bill payment',
            amount: '- K 780.00',
            isIncoming: false,
          ),
        ],
      ),
    );
  }
}
