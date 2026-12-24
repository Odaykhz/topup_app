import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../domain/rules/balance_rule.dart';
import '../bloc/account_bloc.dart';
import '../bloc/account_event.dart';

class TopUpSheet extends StatefulWidget {
  const TopUpSheet({
    super.key,
    required this.beneficiary,
    required this.balance,
  });

  final Beneficiary beneficiary;
  final int balance;
  @override
  State<TopUpSheet> createState() => _TopUpSheetState();
}

class _TopUpSheetState extends State<TopUpSheet> {
  static const _amounts = [5, 10, 20, 30, 50, 75, 100];
  int? _selected;
  @override
  Widget build(BuildContext context) {
    final amount = _selected;
    final theme = Theme.of(context);

    Widget row(String label, String value, [TextStyle? style]) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(widget.beneficiary.nickname),
                    subtitle: Text(widget.beneficiary.phone),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Choose an amount (AED)',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.5,
                    children: [
                      for (final value in _amounts)
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            backgroundColor: value == amount
                                ? theme.colorScheme.primaryContainer
                                : null,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => setState(() => _selected = value),
                          child: Text('$value'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (amount != null)
                    Card.filled(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            row('Amount', 'AED $amount'),
                            row('Fee', 'AED $topUpFee'),
                            const Divider(),
                            row(
                              'Total',
                              'AED ${amount + topUpFee}',
                              theme.textTheme.titleMedium,
                            ),
                            row(
                              'Balance after',
                              'AED ${widget.balance - amount - topUpFee}',
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: amount == null
                    ? null
                    : () {
                        context.read<AccountBloc>().add(
                          TopUpRequested(
                            beneficiaryId: widget.beneficiary.id,
                            amount: amount,
                          ),
                        );
                        Navigator.pop(context);
                      },
                child: const Text('Confirm top-up'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
