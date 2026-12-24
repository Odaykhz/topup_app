import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../beneficiaries/domain/rules/beneficiary_rule.dart';
import '../../../beneficiaries/presentation/widgets/add_beneficiary_sheet.dart';
import '../bloc/account_bloc.dart';
import '../bloc/account_event.dart';
import '../bloc/account_state.dart';
import 'top_up_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mobile Top-up')),
      body: BlocConsumer<AccountBloc, AccountState>(
        listenWhen: (before, after) => before.message != after.message,
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        builder: (context, state) {
          final account = state.account;
          if (account == null) {
            return Center(
              child: state.isLoading
                  ? const CircularProgressIndicator()
                  : FilledButton(
                      onPressed: () => context.read<AccountBloc>().add(
                        const GetAccountRequested(),
                      ),
                      child: const Text('Retry'),
                    ),
            );
          }
          return SafeArea(
            child: Column(
              children: [
                if (state.isLoading) const LinearProgressIndicator(),
                if (account.isOffline)
                  const Text('Offline: showing saved data'),
                Card.filled(
                  margin: const EdgeInsets.all(16),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(20),
                    title: const Text('Available balance'),
                    subtitle: Text(
                      'AED ${account.user.balance}',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Beneficiaries',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text('${account.beneficiaries.length}/$maxBeneficiaries'),
                    ],
                  ),
                ),
                Expanded(
                  child: account.beneficiaries.isEmpty
                      ? const Center(child: Text('No beneficiaries yet'))
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: account.beneficiaries.length,
                          itemBuilder: (context, index) {
                            final beneficiary = account.beneficiaries[index];
                            return Card(
                              child: ListTile(
                                leading: const CircleAvatar(
                                  child: Icon(Icons.person),
                                ),
                                title: Text(beneficiary.nickname),
                                subtitle: Text(beneficiary.phone),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: state.isLoading
                                    ? null
                                    : () => Navigator.push(
                                        context,
                                        MaterialPageRoute<void>(
                                          builder: (_) => TopUpScreen(
                                            beneficiary: beneficiary,
                                            balance: account.user.balance,
                                          ),
                                        ),
                                      ),
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: FilledButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Add beneficiary'),
                    onPressed: state.isLoading
                        ? null
                        : () => showModalBottomSheet<void>(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) => const AddBeneficiarySheet(),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
