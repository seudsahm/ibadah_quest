// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_id_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$deviceIdServiceHash() => r'abcbc0776840d42169488b5f567e62a28727e23f';

/// Service to manage a persistent unique device identifier.
/// This ID is generated once and stored locally, used to attribute
/// data changes during sync.
///
/// Copied from [DeviceIdService].
@ProviderFor(DeviceIdService)
final deviceIdServiceProvider =
    AsyncNotifierProvider<DeviceIdService, String>.internal(
  DeviceIdService.new,
  name: r'deviceIdServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$deviceIdServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DeviceIdService = AsyncNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
