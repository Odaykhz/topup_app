import 'package:equatable/equatable.dart';

sealed class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class GetAccountRequested extends AccountEvent {
  const GetAccountRequested();
}

class AddBeneficiaryRequested extends AccountEvent {
  const AddBeneficiaryRequested({required this.nickname, required this.phone});

  final String nickname;
  final String phone;
  @override
  List<Object?> get props => [nickname, phone];
}

class TopUpRequested extends AccountEvent {
  const TopUpRequested({required this.beneficiaryId, required this.amount});
  final String beneficiaryId;
  final int amount;

  @override
  List<Object?> get props => [beneficiaryId, amount];
}
