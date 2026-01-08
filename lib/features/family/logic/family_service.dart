import 'package:ibadah_quest/core/sync/sync_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'family_service.g.dart';

@Riverpod(keepAlive: true)
class FamilyService extends _$FamilyService {
  static const _activeUserKey = 'active_user_id';

  @override
  FutureOr<UserEntity?> build() async {
    final db = await ref.watch(localDbProvider.future);
    final prefs = await SharedPreferences.getInstance();

    final savedId = prefs.getInt(_activeUserKey);
    if (savedId != null) {
      final user = await db.userEntitys.get(savedId);
      if (user != null) return user;
    }

    // Default to first user if none saved
    final firstUser = await db.userEntitys.where().findFirst();
    if (firstUser != null) {
      await prefs.setInt(_activeUserKey, firstUser.id);
      return firstUser;
    }

    return null;
  }

  Future<void> switchProfile(int userId, {String? pin}) async {
    final db = await ref.read(localDbProvider.future);
    final targetUser = await db.userEntitys.get(userId);

    if (targetUser == null) return;

    // Check PIN if target is Admin
    if (targetUser.role == UserRole.admin && targetUser.hashedPin != null) {
      if (pin == null || _hashPin(pin) != targetUser.hashedPin) {
        throw Exception('Invalid PIN for administrator access.');
      }
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_activeUserKey, targetUser.id);

    state = AsyncData(targetUser);
  }

  Future<void> createChildProfile(String name, {String? pin}) async {
    final db = await ref.read(localDbProvider.future);
    final currentAdmin = state.value;

    final newChild = UserEntity()
      ..name = name
      ..role = UserRole.member
      ..familyId = currentAdmin?.familyId ?? 'default_family'
      ..coins = 0
      ..level = 1
      ..hashedPin = pin != null ? _hashPin(pin) : null
      ..currentStreak = 0; // Explicitly set to 1 or 0 to avoid huge defaults

    await db.writeTxn(() => db.userEntitys.put(newChild));

    // Push new child to cloud so siblings can see/other devices can pull
    ref.read(syncServiceProvider.notifier).pushUsers();
  }

  Future<void> setAdminPin(String pin) async {
    final db = await ref.read(localDbProvider.future);
    final user = state.value;
    if (user == null || user.role != UserRole.admin) return;

    user.hashedPin = _hashPin(pin);
    await db.writeTxn(() => db.userEntitys.put(user));
    state = AsyncData(user);
  }

  String _hashPin(String pin) {
    return pin.split('').reversed.join() + 'salt';
  }

  Future<List<UserEntity>> getAllProfiles() async {
    final db = await ref.read(localDbProvider.future);
    return await db.userEntitys.where().findAll();
  }
}
