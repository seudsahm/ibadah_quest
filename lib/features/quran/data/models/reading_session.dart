import 'package:isar/isar.dart';

part 'reading_session.g.dart';

@collection
class ReadingSession {
  Id id = Isar.autoIncrement;

  late int userId;

  late DateTime startTime;
  DateTime? endTime;

  int startSurah = 1;
  int startAyah = 1;

  int endSurah = 1;
  int endAyah = 1;

  int ayahsReadCount = 0;

  // XP gained from this session (calculated based on complexity/time)
  int xpEarned = 0;

  bool isCompleted = false;
}
