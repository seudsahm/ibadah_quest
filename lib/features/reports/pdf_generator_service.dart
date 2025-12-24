import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/log_entity.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pdf_generator_service.g.dart';

class ReportData {
  final String userName;
  final int totalXp;
  final int questsCompleted;
  final int level;
  final String rank; // e.g. Musafir, Mumin, Zahid

  ReportData({
    required this.userName,
    required this.totalXp,
    required this.questsCompleted,
    required this.level,
    required this.rank,
  });
}

@riverpod
Future<ReportData> reportData(ReportDataRef ref) async {
  final db = await ref.watch(localDbProvider.future);

  // Fetch User
  final user = await db.userEntitys.where().findFirst();
  final safeUser = user ?? UserEntity(); // Fallback

  // Fetch Logs
  final completedCount = await db.logEntitys.count();

  // Determine Rank based on Level
  String rank = 'Musafir';
  if (safeUser.level >= 5) rank = 'Mumin';
  if (safeUser.level >= 10) rank = 'Mohsin';
  if (safeUser.level >= 20) rank = 'Zahid';
  if (safeUser.level >= 50) rank = 'Wali';

  return ReportData(
    userName: safeUser.name,
    totalXp: safeUser.xp,
    questsCompleted: completedCount,
    level: safeUser.level,
    rank: rank,
  );
}
