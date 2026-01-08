// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_download_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$packDownloadStateHash() => r'bf8c3840cc65ebeb380cbb604a375702e8b0621b';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Helper provider to get download state for a specific pack
///
/// Copied from [packDownloadState].
@ProviderFor(packDownloadState)
const packDownloadStateProvider = PackDownloadStateFamily();

/// Helper provider to get download state for a specific pack
///
/// Copied from [packDownloadState].
class PackDownloadStateFamily extends Family<PackDownloadState> {
  /// Helper provider to get download state for a specific pack
  ///
  /// Copied from [packDownloadState].
  const PackDownloadStateFamily();

  /// Helper provider to get download state for a specific pack
  ///
  /// Copied from [packDownloadState].
  PackDownloadStateProvider call(
    AssetPack pack,
  ) {
    return PackDownloadStateProvider(
      pack,
    );
  }

  @override
  PackDownloadStateProvider getProviderOverride(
    covariant PackDownloadStateProvider provider,
  ) {
    return call(
      provider.pack,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'packDownloadStateProvider';
}

/// Helper provider to get download state for a specific pack
///
/// Copied from [packDownloadState].
class PackDownloadStateProvider extends AutoDisposeProvider<PackDownloadState> {
  /// Helper provider to get download state for a specific pack
  ///
  /// Copied from [packDownloadState].
  PackDownloadStateProvider(
    AssetPack pack,
  ) : this._internal(
          (ref) => packDownloadState(
            ref as PackDownloadStateRef,
            pack,
          ),
          from: packDownloadStateProvider,
          name: r'packDownloadStateProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$packDownloadStateHash,
          dependencies: PackDownloadStateFamily._dependencies,
          allTransitiveDependencies:
              PackDownloadStateFamily._allTransitiveDependencies,
          pack: pack,
        );

  PackDownloadStateProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.pack,
  }) : super.internal();

  final AssetPack pack;

  @override
  Override overrideWith(
    PackDownloadState Function(PackDownloadStateRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PackDownloadStateProvider._internal(
        (ref) => create(ref as PackDownloadStateRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        pack: pack,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<PackDownloadState> createElement() {
    return _PackDownloadStateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PackDownloadStateProvider && other.pack == pack;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, pack.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin PackDownloadStateRef on AutoDisposeProviderRef<PackDownloadState> {
  /// The parameter `pack` of this provider.
  AssetPack get pack;
}

class _PackDownloadStateProviderElement
    extends AutoDisposeProviderElement<PackDownloadState>
    with PackDownloadStateRef {
  _PackDownloadStateProviderElement(super.provider);

  @override
  AssetPack get pack => (origin as PackDownloadStateProvider).pack;
}

String _$assetDownloadManagerHash() =>
    r'be26ebd8300211a117c43dce10616a7bd1aa4963';

/// Provider for tracking download states of all packs
///
/// Copied from [AssetDownloadManager].
@ProviderFor(AssetDownloadManager)
final assetDownloadManagerProvider = NotifierProvider<AssetDownloadManager,
    Map<AssetPack, PackDownloadState>>.internal(
  AssetDownloadManager.new,
  name: r'assetDownloadManagerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$assetDownloadManagerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AssetDownloadManager = Notifier<Map<AssetPack, PackDownloadState>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
