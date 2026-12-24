import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/account.dart';

abstract class AccountRepository {
  Future<Either<Failure, Account>> getAccount();
  Future<Either<Failure, Unit>> addBeneficiary({
    required String nickname,
    required String phone,
  });
  Future<Either<Failure, Unit>> topUp({
    required String beneficiaryId,
    required int amount,
  });
}
