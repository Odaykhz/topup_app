import 'package:dio/dio.dart';

import '../domain/rules/balance_rule.dart';

Dio createMockDio({bool Function()? isOffline}) {
  // fake database

  final beneficiaries = <Map<String, dynamic>>[
    {'id': '1', 'nickname': 'Mike', 'phone': '+971501234567'},
  ];
  final history = <Map<String, dynamic>>[];
  var balance = 2000;

  final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (request, handler) async {
        await Future.delayed(const Duration(milliseconds: 500));

        if (isOffline?.call() ?? false) {
          return handler.reject(
            DioException.connectionError(
              requestOptions: request,
              reason: 'No Connection!',
            ),
          );
        }
        void reply(int status, [Object? data]) => handler.resolve(
          Response(requestOptions: request, statusCode: status, data: data),
        );

        switch (request.path) {
          case '/account':
            reply(200, {
              'balance': balance,
              'isVerified': false,
              'beneficiaries': beneficiaries,
              'history': history,
            });
          case '/beneficiaries':
            final body = request.data as Map<String, dynamic>;
            beneficiaries.add({'id': '${beneficiaries.length + 1}', ...body});
            reply(201);
          case '/top-ups':
            final body = request.data as Map<String, dynamic>;
            balance -= (body['amount'] as int) + topUpFee;
            history.add({...body, 'date': DateTime.now().toIso8601String()});
            reply(201);
          default:
            handler.reject(
              DioException(requestOptions: request, message: 'Not found'),
            );
        }
      },
    ),
  );

  return dio;
}
