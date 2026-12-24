import 'package:equatable/equatable.dart';

import '../../domain/entities/account.dart';

class AccountState extends Equatable {
  const AccountState({
    this.account,
    this.isLoading = false,
    this.message,
    this.isError = false,
  });

  final Account? account;
  final bool isLoading;
  final String? message;
  final bool isError;

  @override
  List<Object?> get props => [account, isLoading, message, isError];
}

