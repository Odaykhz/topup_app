const int maxBeneficiaries = 5;

bool canAddBeneficiary({required int activeCount}) =>
    activeCount < maxBeneficiaries;

bool isValidNickname(String nickname) {
  final name = nickname.trim();

  return name.isNotEmpty && name.length <= 20;
}

bool isValidUaePhone(String phone) => RegExp(r'^\+9715\d{8}$').hasMatch(phone);
