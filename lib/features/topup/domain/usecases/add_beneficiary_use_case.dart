import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../../beneficiaries/domain/rules/beneficiary_rule.dart';
import '../entities/account.dart';
import '../repositories/account_repository.dart';

class AddBeneficiaryUsecase {
  const AddBeneficiaryUsecase(this._repository);
  final AccountRepository _repository;

  Future<Either<Failure, Unit>> execute({
    required Account account,
    required String nickname,
    required String phone,
  }) async {
    if (!canAddBeneficiary(activeCount: account.beneficiaries.length)) {
      return Left(const Failure('You can add up to 5 beneficiaries'));
    }
    if (!isValidNickname(nickname)) {
      return Left(const Failure('Nickname must be maximim 20 characters'));
    }

    if (!isValidUaePhone(phone)) {
      return Left(
        const Failure('Enter a valid UAE mobile, like +971501234567'),
      );
    }
    if (account.beneficiaries.any((b) => b.phone == phone)) {
      return left(const Failure('This number is already added'));
    }

    return _repository.addBeneficiary(nickname: nickname, phone: phone);
  }
}
