import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/core/sync/nearby_sync_service.dart';

void main() {
  group('NearbyStatus', () {
    test('has expected values', () {
      expect(NearbyStatus.values, [
        NearbyStatus.idle,
        NearbyStatus.advertising,
        NearbyStatus.discovering,
        NearbyStatus.connecting,
        NearbyStatus.connected,
        NearbyStatus.error,
      ]);
    });

    test('idle is initial state', () {
      expect(NearbyStatus.idle.index, 0);
    });
  });

  // Note: Full NearbySyncService tests require platform channel mocking
  // which is out of scope for a quick unit test but would be done in
  // integration tests.
}
