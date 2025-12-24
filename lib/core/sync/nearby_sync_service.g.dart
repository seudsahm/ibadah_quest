// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearby_sync_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$nearbySyncServiceHash() => r'd9d9ae9132dd0f5d215aa4b86af39d1720ca7f90';

/// Service to handle offline P2P synchronization using Google Nearby Connections.
///
/// Copied from [NearbySyncService].
@ProviderFor(NearbySyncService)
final nearbySyncServiceProvider =
    NotifierProvider<NearbySyncService, NearbyStatus>.internal(
  NearbySyncService.new,
  name: r'nearbySyncServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$nearbySyncServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NearbySyncService = Notifier<NearbyStatus>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
