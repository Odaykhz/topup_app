import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/account.dart';
import '../repositories/account_repository.dart';
import '../rules/balance_rule.dart';
import '../rules/monthly_limit_rule.dart';
import '../rules/spent_rule.dart';

class PerformTopUpUsecase {
  const PerformTopUpUsecase(this._repository);
  final AccountRepository _repository;

  Future<Either<Failure, Unit>> execute({
    required Account account,
    required String beneficiaryId,
    required int amount,
    required DateTime topUpDate,
  }) async {
    if (!hasSufficientBalance(balance: account.user.balance, amount: amount)) {
      return Left(const Failure('Not enough balance for the amount and fee'));
    }

    final allowed = isWithinMonthlyLimit(
      amount: amount,
      isVerified: account.user.isVerified,
      spentOnBeneficiary: spentThisMonth(
        account.history,
        topUpDate,
        beneficiaryId: beneficiaryId,
      ),
      spentTotal: spentThisMonth(account.history, topUpDate),
    );

    if (!allowed) return Left(const Failure('Monthly limit reached'));

    return _repository.topUp(beneficiaryId: beneficiaryId, amount: amount);
  }
}
