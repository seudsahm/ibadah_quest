class WidgetDataService {
  // Uses UserDefaults (iOS) or SharedPreferences (Android)
  // to sync data to Home Screen Widgets

  Future<void> updateWidgetData({
    required int currentLevel,
    required String nextPrayer,
  }) async {
    // Stub: Logic to write to 'group.ibadah_quest.widget' suite
    print('Updating Widget: Lvl $currentLevel, Next: $nextPrayer');
  }
}
