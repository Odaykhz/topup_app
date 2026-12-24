import 'package:equatable/equatable.dart';

import '../../../beneficiaries/domain/entities/beneficiary.dart';
import 'top_up.dart';
import 'user.dart';

class Account extends Equatable {
  const Account({
    required this.user,
    required this.beneficiaries,
    required this.history,
     this.isOffline = false,
  });
  final User user;
  final List<Beneficiary> beneficiaries;
  final List<TopUp> history;
  final bool isOffline;

  @override
  // TODO: implement props
  List<Object?> get props => [user, beneficiaries, history, isOffline];
}
