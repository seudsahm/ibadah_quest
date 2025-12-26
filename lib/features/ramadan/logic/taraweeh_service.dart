import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/ramadan/data/models/taraweeh_log_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'taraweeh_service.g.dart';

@riverpod
class TaraweehService extends _$TaraweehService {
  @override
  FutureOr<TaraweehLogEntity?> build() async {
    final user = ref.watch(familyServiceProvider).value;
    if (user == null) return null;

    final db = await ref.watch(localDbProvider.future);
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);

    // Find today's log
    TaraweehLogEntity? log = await db.taraweehLogEntitys
        .filter()
        .userIdEqualTo(user.id)
        .dateGreaterThan(todayStart.subtract(const Duration(hours: 1)))
        .findFirst();

    return log;
  }

  Future<void> logTaraweeh({
    required int rakaat,
    required bool witr,
    bool atMosque = false,
    int durationMinutes = 0,
    String? notes,
  }) async {
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return;

    final db = await ref.read(localDbProvider.future);
    final today = DateTime.now();

    final log = TaraweehLogEntity()
      ..userId = user.id
      ..date = today
      ..rakaatCompleted = rakaat
      ..completedWitr = witr
      ..prayedAtMosque = atMosque
      ..durationMinutes = durationMinutes
      ..notes = notes
      ..createdAt = DateTime.now();

    await db.writeTxn(() async {
      await db.taraweehLogEntitys.put(log);
    });

    ref.invalidateSelf();
  }

  Future<List<TaraweehLogEntity>> getMonthlyLogs() async {
    final user = ref.read(familyServiceProvider).value;
    if (user == null) return [];

    final db = await ref.read(localDbProvider.future);
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);

    return await db.taraweehLogEntitys
        .filter()
        .userIdEqualTo(user.id)
        .dateGreaterThan(monthStart)
        .sortByDateDesc()
        .findAll();
  }

  int getTotalRakaat() {
    final log = state.valueOrNull;
    return log?.rakaatCompleted ?? 0;
  }
}
