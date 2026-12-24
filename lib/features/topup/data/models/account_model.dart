import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../domain/entities/account.dart';
import '../../domain/entities/top_up.dart';
import 'user_model.dart';

class AccountModel extends Account {
  const AccountModel({
    required super.user,
    required super.beneficiaries,
    required super.history,
    super.isOffline,
  });

  factory AccountModel.fromJson(
    Map<String, dynamic> json, {
    bool isOffline = false,
  }) {
    return AccountModel(
      user: UserModel.fromJson(json),
      beneficiaries: [
        for (final b in json['beneficiaries'])
          Beneficiary(id: b['id'], nickname: b['nickname'], phone: b['phone']),
      ],
      history: [
        for (final t in json['history'])
          TopUp(
            beneficiaryId: t['beneficiaryId'],
            amount: t['amount'],
            date: DateTime.parse(t['date']),
          ),
      ],
      isOffline: isOffline,
    );
  }
}
