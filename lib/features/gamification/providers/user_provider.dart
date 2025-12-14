import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
Stream<UserEntity?> userStream(UserStreamRef ref) async* {
  final db = await ref.watch(localDbProvider.future);

  // Watch the first user.
  // If no user exists, we might want to create one or yield null.
  // For now, yield null and let Onboarding handle creation if missing.
  yield* db.userEntitys.where().watch(fireImmediately: true).map((users) {
    if (users.isEmpty) return null;
    return users.first;
  });
}
