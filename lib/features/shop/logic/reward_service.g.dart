// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pendingRedemptionsHash() =>
    r'9900c57672bbd7580b5278a71b1f4f58dc54f577';

/// See also [pendingRedemptions].
@ProviderFor(pendingRedemptions)
final pendingRedemptionsProvider =
    AutoDisposeStreamProvider<List<RedemptionEntity>>.internal(
  pendingRedemptions,
  name: r'pendingRedemptionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pendingRedemptionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PendingRedemptionsRef
    = AutoDisposeStreamProviderRef<List<RedemptionEntity>>;
String _$rewardServiceHash() => r'19b372e4e62903e0ece7bf70f1d6ddd4f5ba2732';

/// See also [RewardService].
@ProviderFor(RewardService)
final rewardServiceProvider =
    AsyncNotifierProvider<RewardService, List<RewardEntity>>.internal(
  RewardService.new,
  name: r'rewardServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$rewardServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RewardService = AsyncNotifier<List<RewardEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
