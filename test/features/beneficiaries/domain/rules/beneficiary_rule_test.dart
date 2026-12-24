import 'package:flutter_test/flutter_test.dart';
import 'package:topup_app/features/beneficiaries/domain/rules/beneficiary_rule.dart';

void main() {
  group('beneficiary rules', () {
    test('allows a 5th beneficiary but not a 6th', () {
      expect(canAddBeneficiary(activeCount: 4), isTrue);
      expect(canAddBeneficiary(activeCount: 5), isFalse);
    });

    test('nickname must be 1 to 20 characters', () {
      expect(isValidNickname('a' * 20), isTrue);
      expect(isValidNickname('a' * 21), isFalse);
      expect(isValidNickname('   '), isFalse);
    });

    test('accepts only UAE mobile numbers', () {
      expect(isValidUaePhone('+971501234567'), isTrue);
      expect(isValidUaePhone('+962791234567'), isFalse);
    });
  });
}
