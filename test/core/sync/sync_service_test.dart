import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/sync/sync_status.dart';

void main() {
  group('SyncStatus', () {
    test('has all required states', () {
      expect(SyncStatus.values.length, 4);
      expect(SyncStatus.values, contains(SyncStatus.idle));
      expect(SyncStatus.values, contains(SyncStatus.syncing));
      expect(SyncStatus.values, contains(SyncStatus.success));
      expect(SyncStatus.values, contains(SyncStatus.error));
    });

    test('idle is the default/first state', () {
      expect(SyncStatus.idle.index, 0);
    });

    test('states have correct order for progression', () {
      expect(SyncStatus.idle.index, lessThan(SyncStatus.syncing.index));
      expect(SyncStatus.syncing.index, lessThan(SyncStatus.success.index));
    });
  });
}
