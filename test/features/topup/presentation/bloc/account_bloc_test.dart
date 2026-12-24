import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topup_app/features/topup/domain/entities/account.dart';
import 'package:topup_app/features/topup/domain/entities/user.dart';
import 'package:topup_app/features/topup/domain/repositories/account_repository.dart';
import 'package:topup_app/features/topup/domain/usecases/add_beneficiary_use_case.dart';
import 'package:topup_app/features/topup/domain/usecases/perform_top_up_usecase.dart';
import 'package:topup_app/features/topup/presentation/bloc/account_bloc.dart';
import 'package:topup_app/features/topup/presentation/bloc/account_event.dart';
import 'package:topup_app/features/topup/presentation/bloc/account_state.dart';

class MockAccountRepository extends Mock implements AccountRepository {}

void main() {
  const account = Account(
    user: User(balance: 50, isVerified: false),
    beneficiaries: [],
    history: [],
  );
  late MockAccountRepository repository;

  setUp(() => repository = MockAccountRepository());

  AccountBloc buildBloc() => AccountBloc(
    repository,
    AddBeneficiaryUsecase(repository),
    PerformTopUpUsecase(repository),
  );

  blocTest<AccountBloc, AccountState>(
    'shows loading, then the account',
    build: () {
      when(() => repository.getAccount())
          .thenAnswer((_) async => right(account));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const GetAccountRequested()),
    expect: () => const [
      AccountState(isLoading: true),
      AccountState(account: account),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'rejects a top-up when the balance is too low',
    build: buildBloc,
    seed: () => const AccountState(account: account),
    act: (bloc) =>
        bloc.add(const TopUpRequested(beneficiaryId: '1', amount: 100)),
    expect: () => [
      const AccountState(account: account, isLoading: true),
      isA<AccountState>().having((s) => s.isError, 'isError', true),
    ],
    verify: (_) =>
        verifyNever(() => repository.topUp(beneficiaryId: '1', amount: 100)),
  );
}
