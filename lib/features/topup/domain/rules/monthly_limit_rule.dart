bool isWithinMonthlyLimit({
  required int amount,
  required bool isVerified,
  required int spentOnBeneficiary,
  required int spentTotal,
}) {
  final limit = isVerified ? 1000 : 500;
  return spentOnBeneficiary + amount <= limit && spentTotal + amount <= 3000;
}
