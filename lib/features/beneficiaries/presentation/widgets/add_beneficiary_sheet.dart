import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../topup/presentation/bloc/account_bloc.dart';
import '../../../topup/presentation/bloc/account_event.dart';
import '../../domain/rules/beneficiary_rule.dart';

class AddBeneficiarySheet extends StatefulWidget {
  const AddBeneficiarySheet({super.key});

  @override
  State<AddBeneficiarySheet> createState() => _AddBeneficiarySheetState();
}

class _AddBeneficiarySheetState extends State<AddBeneficiarySheet> {
  final _formKey = GlobalKey<FormState>();
  final _nicknameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    _nicknameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AccountBloc>().add(
      AddBeneficiaryRequested(
        nickname: _nicknameController.text.trim(),
        phone: _phoneController.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.viewInsetsOf(context).bottom + 32,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nicknameController,
              maxLength: 20,
              decoration: const InputDecoration(labelText: 'Nickname'),
              validator: (value) =>
                  isValidNickname(value ?? '') ? null : 'Enter a nickname',
            ),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'UAE mobile number'),
              validator: (value) => isValidUaePhone((value ?? '').trim())
                  ? null
                  : 'Use the format +9715XXXXXXXX',
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _save, child: Text('Save'))
          ],
        ),
      ),
    );
  }
}
