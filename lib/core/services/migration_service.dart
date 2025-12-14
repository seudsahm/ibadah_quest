import 'package:flutter/foundation.dart';

typedef MigrationAction = Future<void> Function();

class MigrationService {
  final Map<int, MigrationAction> _migrations = {};

  /// Registers a migration script to be run when upgrading TO [version].
  void registerMigration(int version, MigrationAction action) {
    _migrations[version] = action;
  }

  /// Runs all necessary migrations from [currentVersion] + 1 up to [targetVersion].
  Future<void> performMigration({
    required int currentVersion,
    required int targetVersion,
  }) async {
    if (currentVersion >= targetVersion) {
      debugPrint('Database is up to date (v$currentVersion).');
      return;
    }

    debugPrint(
        'Starting migration from v$currentVersion to v$targetVersion...');

    for (int v = currentVersion + 1; v <= targetVersion; v++) {
      if (_migrations.containsKey(v)) {
        debugPrint('Applying migration v$v...');
        await _migrations[v]!.call();
      } else {
        debugPrint('No migration defined for v$v. Skipping.');
      }
    }

    debugPrint('Migration complete. Now at v$targetVersion.');
  }
}
