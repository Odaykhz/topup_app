import '../entities/top_up.dart';

int spentThisMonth(List<TopUp> history, DateTime now, {String? beneficiaryId}) {
  return history
      .where((e) => e.date.year == now.year && e.date.month == now.month)
      .where((e) => beneficiaryId == null || e.beneficiaryId == beneficiaryId)
      .fold(0, (sum, e) => sum + e.amount);
}
