import 'package:equatable/equatable.dart';

class Beneficiary extends Equatable {
  const Beneficiary({
    required this.id,
    required this.nickname,
    required this.phone,
  });
  final String id;
  final String nickname;
  final String phone;

  @override
  // TODO: implement props
  List<Object?> get props => [id, nickname, phone];
}
