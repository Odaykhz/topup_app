import 'package:flutter_test/flutter_test.dart';
import 'package:topup_app/features/topup/domain/entities/top_up.dart';
import 'package:topup_app/features/topup/domain/rules/spent_rule.dart';

void main() {
  final now = DateTime.now();
  final history = [
    TopUp(
      beneficiaryId: 'Mike',
      amount: 100,
      date: DateTime(2026, 12, 1),
    ), // same month
    TopUp(
      beneficiaryId: 'Steve',
      amount: 50,
      date: DateTime(2026, 12, 20),
    ), // same month
    TopUp(
      beneficiaryId: 'Mike',
      amount: 75,
      date: DateTime(2026, 11, 30),
    ), // last month
    TopUp(
      beneficiaryId: 'Mike',
      amount: 30,
      date: DateTime(2025, 12, 10),
    ), // last year
  ];

  group('spentThisMonth', () {
    test('totals all beneficiaries, ignoring earlier months and years', () {
      expect(spentThisMonth(history, now), 150);
    });
    test('totals only the given beneficiary for the current month', () {
      expect(spentThisMonth(history, now, beneficiaryId: 'Mike'), 100);
    });
  });
}
