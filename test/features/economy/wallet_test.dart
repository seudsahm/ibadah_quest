import 'package:flutter_test/flutter_test.dart';

// TODO: Implement in features/economy/logic/wallet_service.dart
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

void main() {
  group('Economy/Wallet System', () {
    late WalletService wallet;

    setUp(() {
      wallet = WalletService();
    });

    test('Initial balance is 0', () {
      expect(wallet.balance, 0);
    });

    test('Adding coins works correctly', () {
      wallet.addCoins(10);
      expect(wallet.balance, 10);
      wallet.addCoins(5);
      expect(wallet.balance, 15);
    });

    test('Spending coins reduces balance', () {
      wallet.addCoins(100);
      wallet.spendCoins(40);
      expect(wallet.balance, 60);
    });

    test('Cannot spend more than balance (Atomic integrity)', () {
      wallet.addCoins(10);

      expect(
        () => wallet.spendCoins(20),
        throwsA(isA<InsufficientFundsException>()),
      );

      // Ensure balance wasn't touched after failed transaction
      expect(wallet.balance, 10);
    });

    test('Negative inputs throw errors', () {
      expect(() => wallet.addCoins(-5), throwsArgumentError);
      expect(() => wallet.spendCoins(-5), throwsArgumentError);
    });
  });
}
