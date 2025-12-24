import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'wallet_service.g.dart';

class InsufficientFundsException implements Exception {
  final String message;
  InsufficientFundsException([this.message = 'Insufficient Barakah Coins']);
  @override
  String toString() => message;
}

@riverpod
class WalletService extends _$WalletService {
  @override
  FutureOr<int> build() async {
    final activeUser = ref.watch(familyServiceProvider).value;
    return activeUser?.coins ?? 0;
  }

  Future<void> addCoins(int amount) async {
    if (amount < 0) throw ArgumentError('Cannot add negative coins');

    final db = await ref.read(localDbProvider.future);
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    final user = await db.userEntitys.get(activeUser.id);
    if (user != null) {
      user.coins += amount;
      await db.writeTxn(() => db.userEntitys.put(user));
      state = AsyncData(user.coins);
    }
  }

  Future<void> spendCoins(int amount) async {
    if (amount < 0) throw ArgumentError('Cannot spend negative amount');

    final db = await ref.read(localDbProvider.future);
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser == null) return;

    final user = await db.userEntitys.get(activeUser.id);
    if (user == null) return;

    if (user.coins < amount) {
      throw InsufficientFundsException();
    }

    user.coins -= amount;
    await db.writeTxn(() => db.userEntitys.put(user));
    state = AsyncData(user.coins);
  }
}
