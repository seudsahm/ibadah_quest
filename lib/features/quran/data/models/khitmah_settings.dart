import 'package:isar/isar.dart';

part 'khitmah_settings.g.dart';

@collection
class KhitmahSettings {
  Id id = Isar.autoIncrement;

  late int userId;

  int targetCompletions = 1; // Default 1 khitmah

  int currentPagesRead = 0; // Cumulative pages read

  // Precision Tracking (New for F39)
  int lastReadSurah = 1;
  int lastReadAyah = 1;

  // Reading Goals (F21)
  int dailyGoalAyahs = 20; // Default ~1 page
  int dailyAyahsRead = 0; // Reset daily
  DateTime? targetCompletionDate; // User's goal date
  int pagesPerDay = 2; // Auto-calculated based on target date
  int pagesPerPrayer = 0; // Pages to read per prayer slot (5 prayers)

  // Reading streak
  int currentStreak = 0;
  DateTime? lastReadDate;

  // Total Quran stats
  static const int totalPages = 604;
  static const int totalAyahs = 6236;
  static const int totalSurahs = 114;

  // Helper methods for F21 calculations
  int get totalAyahsRead {
    // Calculate based on surah and ayah position
    // This is an approximation - actual implementation needs ayah counts per surah
    return (lastReadSurah - 1) * 50 + lastReadAyah;
  }

  double get completionProgress {
    return (totalAyahsRead / totalAyahs).clamp(0.0, 1.0);
  }

  int get remainingAyahs => totalAyahs - totalAyahsRead;

  int get remainingDays {
    if (targetCompletionDate == null) return 30; // Default
    return targetCompletionDate!
        .difference(DateTime.now())
        .inDays
        .clamp(1, 365);
  }

  int get calculatedDailyAyahs {
    return (remainingAyahs / remainingDays).ceil();
  }
}
