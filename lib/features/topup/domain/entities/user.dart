import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({required this.balance, required this.isVerified});
  final int balance;
  final bool isVerified;

  @override
  // TODO: implement props
  List<Object?> get props => [balance, isVerified];
}
