import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'log_provider.g.dart';

@riverpod
Stream<List<LogEntity>> recentLogsStream(RecentLogsStreamRef ref) async* {
  final db = await ref.watch(localDbProvider.future);

  // Watch all logs, sorted by time descending (newest first)
  yield* db.logEntitys
      .where()
      .sortByTimestampDesc()
      .watch(fireImmediately: true);
}
