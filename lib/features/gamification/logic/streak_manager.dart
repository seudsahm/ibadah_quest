class StreakManager {
  int currentStreak = 0;
  DateTime? lastLogDate;

  void logActivity(DateTime activityDate) {
    if (lastLogDate == null) {
      currentStreak = 1;
      lastLogDate = activityDate;
      return;
    }

    // Reset time to midnight for accurate day comparison
    final last = DateTime(
      lastLogDate!.year,
      lastLogDate!.month,
      lastLogDate!.day,
    );
    final current = DateTime(
      activityDate.year,
      activityDate.month,
      activityDate.day,
    );

    final difference = current.difference(last).inDays;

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
