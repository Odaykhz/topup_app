import 'package:equatable/equatable.dart';

class TopUp extends Equatable {
  const TopUp({
    required this.beneficiaryId,
    required this.amount,
    required this.date,
  });

  final String beneficiaryId;
  final int amount;
  final DateTime date;

  @override
  // TODO: implement props
  List<Object?> get props => [beneficiaryId, amount, date];
}
