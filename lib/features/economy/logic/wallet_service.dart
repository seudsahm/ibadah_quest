class InsufficientFundsException implements Exception {}

class WalletService {
  int _balance = 0;

  int get balance => _balance;

  void addCoins(int amount) {
    if (amount < 0) throw ArgumentError('Cannot add negative coins');
    _balance += amount;
  }

  void spendCoins(int amount) {
    if (amount < 0) throw ArgumentError('Cannot spend negative amount');
    if (_balance < amount) {
      throw InsufficientFundsException();
    }
    _balance -= amount;
  }
}
