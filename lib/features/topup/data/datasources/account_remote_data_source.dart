import 'package:dio/dio.dart';

class AccountRemoteDataSource {
  const AccountRemoteDataSource(this.dio);
  final Dio dio;

  Future<Map<String, dynamic>> getAccount() async {
    final response = await dio.get('/account');
    return response.data as Map<String, dynamic>;
  }

  Future<void> addBeneficiary({
    required String nickname,
    required String phone,
  }) async {
    await dio.post(
      '/beneficiaries',
      data: {'nickname': nickname, 'phone': phone},
    );
  }

  Future<void> topUp({
    required String beneficiaryId,
    required int amount,
  }) async {
    await dio.post(
      '/top-ups',
      data: {'beneficiaryId': beneficiaryId, 'amount': amount},
    );
  }
}
