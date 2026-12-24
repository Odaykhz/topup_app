import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({required super.balance, required super.isVerified});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      balance: json['balance'] as int,
      isVerified: json['isVerified'] as bool,
    );
  }
}