const int topUpFee = 3;

bool hasSufficientBalance({required int balance, required int amount}) {
  return balance >= amount + topUpFee;
}
