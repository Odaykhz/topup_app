import 'package:flutter_test/flutter_test.dart';
import 'package:topup_app/features/topup/domain/rules/balance_rule.dart';

void main() {
  group('hasSufficientBalance', () {
    test('allows when balance covers amount and fees', () {
      expect(hasSufficientBalance(balance: 103, amount: 100), isTrue);
    });
    test('rejects when balance covers the amount but not the fee', () {
      expect(hasSufficientBalance(balance: 102, amount: 100), isFalse);
    });
  });
}
