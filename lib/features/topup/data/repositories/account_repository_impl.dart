import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/account.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_data_source.dart';
import '../datasources/account_remote_data_source.dart';
import '../models/account_model.dart';

class AccountRepositoryImpl implements AccountRepository {
  const AccountRepositoryImpl(this._remote, this._local);
  final AccountRemoteDataSource _remote;
  final AccountLocalDataSource _local;

  @override
  Future<Either<Failure, Account>> getAccount() async {
    // TODO: implement getAccounts
    try {
      final json = await _remote.getAccount();
      final account = AccountModel.fromJson(json);
      await _local.save(json);
      return Right(account);
    } on DioException catch (e, stack) {
      debugPrint('getAccount failed: $e\n$stack');
      final cached = _local.read();
      if (e.response == null && cached != null) {
        return Right(AccountModel.fromJson(cached, isOffline: true));
      }
      return Left(const Failure('Could not load your account'));
    } catch (e, stack) {
      debugPrint('getAccount failed: $e\n$stack');
      return Left(const Failure('Something went wrong'));
    }
  }

  @override
  Future<Either<Failure, Unit>> addBeneficiary({
    // TODO: implement addBeneficiary
    required String nickname,
    required String phone,
  }) => _send(() => _remote.addBeneficiary(nickname: nickname, phone: phone));

  @override
  Future<Either<Failure, Unit>> topUp({
    required String beneficiaryId,
    required int amount,
  }) =>
      _send(() => _remote.topUp(beneficiaryId: beneficiaryId, amount: amount));

  Future<Either<Failure, Unit>> _send(Future<void> Function() request) async {
    try {
      await request();

      return right(unit);
    } on DioException catch (e, stack) {
      debugPrint('getAccount failed: $e\n$stack');
      return left(const Failure('Request failed, please try again'));
    }
  }
}
