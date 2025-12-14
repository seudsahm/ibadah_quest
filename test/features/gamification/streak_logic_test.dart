import 'package:flutter_test/flutter_test.dart';

// TODO: Implement Logic in features/gamification/logic/streak_manager.dart
class StreakManager {
  int currentStreak = 0;
  DateTime? lastLogDate;

  void logActivity(DateTime activityDate) {
    if (lastLogDate == null) {
      currentStreak = 1;
      lastLogDate = activityDate;
      return;
    }

    final difference = activityDate.difference(lastLogDate!).inDays;

    if (difference == 1) {
      // Perfect consecutive day
      currentStreak++;
    } else if (difference > 1) {
      // Streak broken
      currentStreak = 1; // Reset to 1 (current day)
    }
    // If difference == 0, same day, do nothing

    lastLogDate = activityDate;
  }

  bool repairStreak(int previousStreakCount) {
    // Logic: Restore old streak if user pays 'Tauba' cost
    // For test purposes, we assume payment is handled elsewhere
    currentStreak = previousStreakCount + 1; // Restore + today
    return true;
  }
}

void main() {
  group('Streak Logic System', () {
    late StreakManager streakManager;

    setUp(() {
      streakManager = StreakManager();
    });

    test('First activity starts streak at 1', () {
      final date = DateTime(2025, 1, 1);
      streakManager.logActivity(date);
      expect(streakManager.currentStreak, 1);
    });

    test('Consecutive daily activity increments streak', () {
      // Day 1
      streakManager.logActivity(DateTime(2025, 1, 1));

      // Day 2
      streakManager.logActivity(DateTime(2025, 1, 2));
      expect(streakManager.currentStreak, 2);

      // Day 3
      streakManager.logActivity(DateTime(2025, 1, 3));
      expect(streakManager.currentStreak, 3);
    });

    test('Same day activity does not double count', () {
      streakManager.logActivity(DateTime(2025, 1, 1, 10, 0)); // 10 AM
      streakManager.logActivity(DateTime(2025, 1, 1, 18, 0)); // 6 PM
      expect(streakManager.currentStreak, 1);
    });

    test('Missing a day breaks streak (Aggressive Check)', () {
      streakManager.logActivity(DateTime(2025, 1, 1));
      streakManager.currentStreak = 10; // Simulate 10 days
      streakManager.lastLogDate = DateTime(2025, 1, 1);

      // Log on Jan 3rd (Jan 2nd missed)
      streakManager.logActivity(DateTime(2025, 1, 3));

      // Should reset to 1 (for the new day)
      expect(streakManager.currentStreak, 1);
    });

    test('Streak Repair (Tauba) restores lost progress', () {
      int lostStreak = 50;
      streakManager.currentStreak = 1; // Just restarted

      bool success = streakManager.repairStreak(lostStreak);

      expect(success, true);
      expect(streakManager.currentStreak, 51); // 50 old + 1 new
    });
  });
}
