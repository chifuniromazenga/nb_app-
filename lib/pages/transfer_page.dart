import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../widgets/bank_widgets.dart';

class TransferPage extends StatelessWidget {
  const TransferPage({required this.onContinue, super.key});

  final ValueChanged<String> onContinue;

  @override
  Widget build(BuildContext context) {
    return BankPageScaffold(
      title: 'Transfer',
      subtitle: 'Send money securely',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _RecipientCard(
            initials: 'JM',
            name: 'James Mwale',
            detail: '••••  2147  ·  National Bank',
          ),
          const SizedBox(height: 12),
          const _RecipientCard(
            initials: 'CN',
            name: 'Chisomo Nkhoma',
            detail: '••••  9012  ·  Saved recipient',
          ),
          const SizedBox(height: 24),
          const Text('Account number', style: _fieldLabelStyle),
          const SizedBox(height: 8),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Enter account number',
              prefixIcon: Icon(Icons.account_balance_outlined),
            ),
          ),
          const SizedBox(height: 18),
          const Text('Amount', style: _fieldLabelStyle),
          const SizedBox(height: 8),
          const TextField(
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              hintText: '0.00',
              prefixText: 'K ',
              prefixIcon: Icon(Icons.payments_outlined),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () =>
                  onContinue('Transfer details are ready to review.'),
              style: FilledButton.styleFrom(
                backgroundColor: BankColors.navy,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipientCard extends StatelessWidget {
  const _RecipientCard({
    required this.initials,
    required this.name,
    required this.detail,
  });

  final String initials;
  final String name;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE2F2EB),
          child: Text(
            initials,
            style: const TextStyle(
              color: BankColors.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(detail, style: const TextStyle(fontSize: 11)),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}

const _fieldLabelStyle = TextStyle(
  color: BankColors.navy,
  fontSize: 13,
  fontWeight: FontWeight.w600,
);
