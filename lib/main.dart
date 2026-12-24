import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/topup/data/datasources/account_local_data_source.dart';
import 'features/topup/data/datasources/account_remote_data_source.dart';
import 'features/topup/data/mock_client.dart';
import 'features/topup/data/repositories/account_repository_impl.dart';
import 'features/topup/domain/usecases/add_beneficiary_use_case.dart';
import 'features/topup/domain/usecases/perform_top_up_usecase.dart';
import 'features/topup/presentation/bloc/account_bloc.dart';
import 'features/topup/presentation/bloc/account_event.dart';
import 'features/topup/presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final repository = AccountRepositoryImpl(
    AccountRemoteDataSource(createMockDio()),
    AccountLocalDataSource(prefs),
  );
  runApp(
    BlocProvider(
      create: (_) => AccountBloc(
        repository,
        AddBeneficiaryUsecase(repository),
        PerformTopUpUsecase(repository),
      )..add(const GetAccountRequested()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const HomeScreen(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp();
  }
}
