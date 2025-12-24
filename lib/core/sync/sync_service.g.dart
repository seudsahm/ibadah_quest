// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$syncServiceHash() => r'39dbae55a87521ee5a09839c93fa9d9b4c312ea3';

/// Service to synchronize local Isar data with Supabase.
/// Implements a Last-Write-Wins (LWW) conflict resolution strategy.
///
/// Copied from [SyncService].
@ProviderFor(SyncService)
final syncServiceProvider = NotifierProvider<SyncService, SyncStatus>.internal(
  SyncService.new,
  name: r'syncServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$syncServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SyncService = Notifier<SyncStatus>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
