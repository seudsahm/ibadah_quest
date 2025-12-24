import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

part 'device_id_service.g.dart';

/// Service to manage a persistent unique device identifier.
/// This ID is generated once and stored locally, used to attribute
/// data changes during sync.
@Riverpod(keepAlive: true)
class DeviceIdService extends _$DeviceIdService {
  static const _key = 'device_guid';

  @override
  Future<String> build() async {
    final prefs = await SharedPreferences.getInstance();
    var deviceId = prefs.getString(_key);

    if (deviceId == null) {
      deviceId = const Uuid().v4();
      await prefs.setString(_key, deviceId);
      debugPrint('DeviceIdService: Generated new device ID: $deviceId');
    }

    return deviceId;
  }
}
