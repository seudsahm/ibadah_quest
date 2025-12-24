import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ibadah_quest/core/sync/device_id_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('DeviceIdService', () {
    setUp(() {
      // Clear shared preferences before each test
      SharedPreferences.setMockInitialValues({});
    });

    test('generates a new UUID on first access', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final deviceId = await container.read(deviceIdServiceProvider.future);

      expect(deviceId, isNotEmpty);
      expect(deviceId.length,
          36); // UUID v4 format: xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
    });

    test('returns the same UUID on subsequent accesses', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final deviceId1 = await container.read(deviceIdServiceProvider.future);

      // Create a new container to simulate app restart
      final container2 = ProviderContainer();
      addTearDown(container2.dispose);

      final deviceId2 = await container2.read(deviceIdServiceProvider.future);

      expect(deviceId1, equals(deviceId2));
    });

    test('uses a pre-existing UUID from SharedPreferences', () async {
      const existingId = 'test-existing-device-id-1234';
      SharedPreferences.setMockInitialValues({'device_guid': existingId});

      final container = ProviderContainer();
      addTearDown(container.dispose);

      final deviceId = await container.read(deviceIdServiceProvider.future);

      expect(deviceId, equals(existingId));
    });
  });
}
