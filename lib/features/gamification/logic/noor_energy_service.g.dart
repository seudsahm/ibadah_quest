// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'noor_energy_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$energyStatusHash() => r'9b2bd63c026b8b9eb77eb06e93c545f394bec228';

/// Provider for energy status
///
/// Copied from [energyStatus].
@ProviderFor(energyStatus)
final energyStatusProvider = AutoDisposeProvider<EnergyStatus>.internal(
  energyStatus,
  name: r'energyStatusProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$energyStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef EnergyStatusRef = AutoDisposeProviderRef<EnergyStatus>;
String _$energyMultiplierHash() => r'b0a0f75f47331aa257d15f0e1fdd27feeaf1b043';

/// Provider for energy multiplier
///
/// Copied from [energyMultiplier].
@ProviderFor(energyMultiplier)
final energyMultiplierProvider = AutoDisposeProvider<double>.internal(
  energyMultiplier,
  name: r'energyMultiplierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$energyMultiplierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef EnergyMultiplierRef = AutoDisposeProviderRef<double>;
String _$noorEnergyServiceHash() => r'05377272cf2fc273a16718ec0f49dd4bd47a85e9';

/// Noor Energy: Action Limit/Boost System
/// - Daily regeneration (max 100)
/// - Quests cost energy
/// - Low energy = reduced rewards
/// - High energy = bonus multipliers
/// - Special events can boost max energy
///
/// Copied from [NoorEnergyService].
@ProviderFor(NoorEnergyService)
final noorEnergyServiceProvider =
    AsyncNotifierProvider<NoorEnergyService, int>.internal(
  NoorEnergyService.new,
  name: r'noorEnergyServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noorEnergyServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NoorEnergyService = AsyncNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
