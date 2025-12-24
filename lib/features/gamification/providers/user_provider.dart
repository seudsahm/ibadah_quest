import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
Stream<UserEntity?> userStream(UserStreamRef ref) async* {
  final db = await ref.watch(localDbProvider.future);
  final activeUser = ref.watch(familyServiceProvider).value;

  if (activeUser == null) {
    yield null;
    return;
  }

  // Watch the specific active user by ID
  yield* db.userEntitys
      .where()
      .idEqualTo(activeUser.id)
      .watch(fireImmediately: true)
      .map((users) => users.isEmpty ? null : users.first);
}
