// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recentLogsStreamHash() => r'8c43c864cd3ee68ebf4b382484bf6a2b949f76e6';

/// See also [recentLogsStream].
@ProviderFor(recentLogsStream)
final recentLogsStreamProvider =
    AutoDisposeStreamProvider<List<LogEntity>>.internal(
  recentLogsStream,
  name: r'recentLogsStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recentLogsStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef RecentLogsStreamRef = AutoDisposeStreamProviderRef<List<LogEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
