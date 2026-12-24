import 'package:flutter_test/flutter_test.dart';
import 'package:topup_app/features/topup/domain/rules/monthly_limit_rule.dart';

void main() {
  // instead of repeating all four values in every test
  bool check(
    int amount, {
    bool verified = false,
    int beneficiary = 0,
    int total = 0,
  }) {
    return isWithinMonthlyLimit(
      amount: amount,
      isVerified: verified,
      spentOnBeneficiary: beneficiary,
      spentTotal: total,
    );
  }

  group('isWithinMonthlyLimits', () {
    test('unverified can reach 500 but not pass it', () {
      expect(check(100, beneficiary: 400), isTrue);
      expect(check(100, beneficiary: 401), isFalse);
    });

    test('verified can reach 1000 but not pass it', () {
      expect(check(100, verified: true, beneficiary: 900), isTrue);
      expect(check(100, verified: true, beneficiary: 901), isFalse);
    });

    test('all beneficiaries together can reach 3000 but not pass it', () {
      expect(check(100, total: 2900), isTrue);
      expect(check(100, total: 2901), isFalse);
    });
  });
}
