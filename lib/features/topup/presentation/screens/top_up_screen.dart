import 'package:material_ui/material_ui.dart';

import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../widgets/top_up_sheet.dart';

class TopUpScreen extends StatelessWidget {
  const TopUpScreen({
    super.key,
    required this.beneficiary,
    required this.balance,
  });

  final Beneficiary beneficiary;
  final int balance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top up')),
      body: TopUpSheet(beneficiary: beneficiary, balance: balance),
    );
  }
}
