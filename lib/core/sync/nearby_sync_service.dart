import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:nearby_connections/nearby_connections.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'nearby_sync_service.g.dart';

enum NearbyStatus {
  idle,
  advertising,
  discovering,
  connecting,
  connected,
  error
}

/// Service to handle offline P2P synchronization using Google Nearby Connections.
@Riverpod(keepAlive: true)
class NearbySyncService extends _$NearbySyncService {
  final Strategy _strategy = Strategy.P2P_STAR;
  String? _connectedEndpointId;

  @override
  NearbyStatus build() {
    return NearbyStatus.idle;
  }

  /// Starts advertising the device to nearby family members.
  Future<void> startAdvertising(String userName) async {
    state = NearbyStatus.advertising;
    try {
      bool advertising = await Nearby().startAdvertising(
        userName,
        _strategy,
        onConnectionInitiated: (id, info) => _onConnectionInitiated(id, info),
        onConnectionResult: (id, status) => _onConnectionResult(id, status),
        onDisconnected: (id) => _onDisconnected(id),
        serviceId: "com.ibadahquest.sync", // Unique service ID
      );

      if (!advertising) {
        state = NearbyStatus.error;
        debugPrint("NearbySyncService: Failed to start advertising.");
      }
    } catch (e) {
      state = NearbyStatus.error;
      debugPrint("NearbySyncService Error: $e");
    }
  }

  /// Starts discovery for nearby family members who are advertising.
  Future<void> startDiscovery() async {
    state = NearbyStatus.discovering;
    try {
      bool discovery = await Nearby().startDiscovery(
        "com.ibadahquest.sync",
        _strategy,
        onEndpointFound: (id, name, serviceId) {
          // Auto-request connection for demonstration.
          // In a real app, you might show a list to the user.
          debugPrint("NearbySyncService: Endpoint found: $name ($id)");
          _requestConnection(id, name);
        },
        onEndpointLost: (id) {
          debugPrint("NearbySyncService: Endpoint lost: $id");
        },
      );

      if (!discovery) {
        state = NearbyStatus.error;
        debugPrint("NearbySyncService: Failed to start discovery.");
      }
    } catch (e) {
      state = NearbyStatus.error;
      debugPrint("NearbySyncService Error: $e");
    }
  }

  Future<void> _requestConnection(
      String endpointId, String endpointName) async {
    try {
      await Nearby().requestConnection(
        endpointName,
        endpointId,
        onConnectionInitiated: (id, info) => _onConnectionInitiated(id, info),
        onConnectionResult: (id, status) => _onConnectionResult(id, status),
        onDisconnected: (id) => _onDisconnected(id),
      );
    } catch (e) {
      debugPrint("NearbySyncService Request Connection Error: $e");
    }
  }

  void _onConnectionInitiated(String id, ConnectionInfo info) {
    debugPrint(
        "NearbySyncService: Connection initiated with ${info.endpointName}");
    // Auto-accept for now
    Nearby().acceptConnection(
      id,
      onPayLoadRecieved: (endpointId, payload) =>
          _onPayloadReceived(endpointId, payload),
      onPayloadTransferUpdate: (endpointId, update) =>
          _onPayloadTransferUpdate(endpointId, update),
    );
  }

  void _onConnectionResult(String id, Status status) {
    debugPrint("NearbySyncService: Connection result for $id: $status");
    if (status == Status.CONNECTED) {
      _connectedEndpointId = id;
      state = NearbyStatus.connected;
      // Once connected, sync data
      _syncLocalData();
    } else {
      state = NearbyStatus.idle;
    }
  }

  void _onDisconnected(String id) {
    debugPrint("NearbySyncService: Disconnected from $id");
    _connectedEndpointId = null;
    state = NearbyStatus.idle;
  }

  void _onPayloadReceived(String endpointId, Payload payload) async {
    if (payload.type == PayloadType.BYTES) {
      final jsonString = String.fromCharCodes(payload.bytes!);
      final data = jsonDecode(jsonString);

      debugPrint("NearbySyncService: Received payload: $data");

      // Process received user data
      // For now, let's just log it. A real implementation would merge into Isar.
    }
  }

  void _onPayloadTransferUpdate(
      String endpointId, PayloadTransferUpdate update) {
    // Progress updates
  }

  /// Sends local user data to the connected neighbor.
  Future<void> _syncLocalData() async {
    if (_connectedEndpointId == null) return;

    try {
      final db = await ref.read(localDbProvider.future);
      final users = await db.userEntitys.where().findAll();

      // Serialize to minimal JSON for P2P
      final usersJson = users
          .map((u) => {
                'name': u.name,
                'xp': u.xp,
                'level': u.level,
                'familyId': u.familyId,
                'device_guid': u.id, // Simplification
              })
          .toList();

      final jsonString = jsonEncode(usersJson);
      final bytes = Uint8List.fromList(jsonString.codeUnits);

      await Nearby().sendBytesPayload(_connectedEndpointId!, bytes);
      debugPrint("NearbySyncService: Sent local data to neighbor.");
    } catch (e) {
      debugPrint("NearbySyncService Sync Error: $e");
    }
  }

  Future<void> stopAll() async {
    await Nearby().stopAdvertising();
    await Nearby().stopDiscovery();
    await Nearby().stopAllEndpoints();
    state = NearbyStatus.idle;
  }
}
