import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/account.dart';
import '../../domain/repositories/account_repository.dart';
import '../../domain/usecases/add_beneficiary_use_case.dart';
import '../../domain/usecases/perform_top_up_usecase.dart';
import 'account_event.dart';
import 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc(this._repository, this._addBeneficiary, this._performTopUp)
    : super(AccountState()) {
    on<GetAccountRequested>((event, emit) async {
      emit(AccountState(account: state.account, isLoading: true));
      await _load(emit);
    });

    on<AddBeneficiaryRequested>((event, emit) async {
      await _run(
        emit,
        (account) => _addBeneficiary.execute(
          account: account,
          nickname: event.nickname,
          phone: event.phone,
        ),
        'beneficiary Added',
      );
    });
    on<TopUpRequested>((event, emit) async {
      await _run(
        emit,
        (account) => _performTopUp.execute(
          account: account,
          beneficiaryId: event.beneficiaryId,
          amount: event.amount,
          topUpDate: DateTime.now(),
        ),
        'Top-up successful',
      );
    });
  }

  final AccountRepository _repository;
  final AddBeneficiaryUsecase _addBeneficiary;
  final PerformTopUpUsecase _performTopUp;

  Future<void> _run(
    Emitter<AccountState> emit,
    Future<Either<Failure, Unit>> Function(Account) action,
    String successMessage,
  ) async {
    final account = state.account;
    if (account == null || state.isLoading) return; // ignore double tabs
    emit(AccountState(account: account, isLoading: true));
    final result = await action(account);

    await result.fold(
      (failure) async => emit(
        AccountState(account: account, message: failure.message, isError: true),
      ),
      (_) => _load(emit, message: successMessage),
    );
  }

  Future<void> _load(Emitter<AccountState> emit, {String? message}) async {
    final result = await _repository.getAccount();
    result.fold(
      (failure) => emit(
        AccountState(
          account: state.account,
          message: failure.message,
          isError: true,
        ),
      ),
      (account) => emit(AccountState(account: account, message: message)),
    );
  }
}
