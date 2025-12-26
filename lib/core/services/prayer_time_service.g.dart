// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_time_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$nextPrayerInfoHash() => r'8eb461374d817caed2eea7743271e9ff52074f46';

/// See also [nextPrayerInfo].
@ProviderFor(nextPrayerInfo)
final nextPrayerInfoProvider =
    AutoDisposeFutureProvider<NextPrayerInfo?>.internal(
  nextPrayerInfo,
  name: r'nextPrayerInfoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$nextPrayerInfoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef NextPrayerInfoRef = AutoDisposeFutureProviderRef<NextPrayerInfo?>;
String _$allPrayerTimesHash() => r'30e626ef06b1d3d5e35525ec532db4dce0066354';

/// Provider for all prayer times with status
///
/// Copied from [allPrayerTimes].
@ProviderFor(allPrayerTimes)
final allPrayerTimesProvider =
    AutoDisposeFutureProvider<List<PrayerTimeData>>.internal(
  allPrayerTimes,
  name: r'allPrayerTimesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allPrayerTimesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AllPrayerTimesRef = AutoDisposeFutureProviderRef<List<PrayerTimeData>>;
String _$prayerTimeServiceHash() => r'ef5bb2a9aa79ce9fd05b8304102789834379faa2';

/// See also [PrayerTimeService].
@ProviderFor(PrayerTimeService)
final prayerTimeServiceProvider =
    AutoDisposeAsyncNotifierProvider<PrayerTimeService, PrayerTimes?>.internal(
  PrayerTimeService.new,
  name: r'prayerTimeServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$prayerTimeServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PrayerTimeService = AutoDisposeAsyncNotifier<PrayerTimes?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
