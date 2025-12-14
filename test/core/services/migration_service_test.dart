import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/services/migration_service.dart';

void main() {
  group('MigrationService', () {
    test('should perform migration when current version < target version',
        () async {
      final service = MigrationService();
      bool migrationRan = false;

      // Mock migration logic
      service.registerMigration(2, () async {
        migrationRan = true;
      });

      // User is on v1, target is v2
      await service.performMigration(currentVersion: 1, targetVersion: 2);

      expect(migrationRan, true);
    });

    test('should NOT perform migration when versions match', () async {
      final service = MigrationService();
      bool migrationRan = false;

      service.registerMigration(2, () async {
        migrationRan = true;
      });

      // User is on v2, target is v2
      await service.performMigration(currentVersion: 2, targetVersion: 2);

      expect(migrationRan, false);
    });

    test('should run sequential migrations (v1->v2->v3)', () async {
      final service = MigrationService();
      int currentStep = 1;

      service.registerMigration(2, () async => currentStep = 2);
      service.registerMigration(3, () async => currentStep = 3);

      // User on v1, App is v3
      await service.performMigration(currentVersion: 1, targetVersion: 3);

      expect(currentStep, 3);
    });
  });
}
