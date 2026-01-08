import 'dart:io';
import 'package:dio/dio.dart';
import 'package:archive/archive_io.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'asset_registry.dart';

part 'asset_download_service.g.dart';

/// Represents the download state of an asset pack
enum DownloadStatus {
  notDownloaded,
  downloading,
  downloaded,
  failed,
}

/// State for tracking a pack's download progress
class PackDownloadState {
  final DownloadStatus status;
  final double progress;
  final String? error;

  const PackDownloadState({
    this.status = DownloadStatus.notDownloaded,
    this.progress = 0.0,
    this.error,
  });

  PackDownloadState copyWith({
    DownloadStatus? status,
    double? progress,
    String? error,
  }) {
    return PackDownloadState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      error: error,
    );
  }
}

/// Provider for tracking download states of all packs
@Riverpod(keepAlive: true)
class AssetDownloadManager extends _$AssetDownloadManager {
  final Dio _dio = Dio();

  @override
  Map<AssetPack, PackDownloadState> build() {
    // Initialize all packs as not downloaded, then check actual status
    final initialState = <AssetPack, PackDownloadState>{};
    for (final pack in AssetPack.values) {
      initialState[pack] = const PackDownloadState();
    }

    // Check actual download status asynchronously
    _initializeDownloadStatus();

    return initialState;
  }

  Future<void> _initializeDownloadStatus() async {
    for (final pack in AssetPack.values) {
      final isDownloaded = await isPackDownloaded(pack);
      if (isDownloaded) {
        state = {
          ...state,
          pack: const PackDownloadState(
              status: DownloadStatus.downloaded, progress: 1.0),
        };
      }
    }
  }

  /// Check if a specific pack has been downloaded
  Future<bool> isPackDownloaded(AssetPack pack) async {
    try {
      final config = AssetRegistry.getConfig(pack);
      final docDir = await path_provider.getApplicationDocumentsDirectory();

      // Check if all required files exist (search recursively)
      for (final fileName in config.requiredFiles) {
        bool found = false;
        final entities = docDir.listSync(recursive: true);
        for (var entity in entities) {
          if (entity is File &&
              p.basename(entity.path).toLowerCase() == fileName.toLowerCase()) {
            found = true;
            break;
          }
        }
        if (!found) {
          debugPrint(
              'AssetDownloadManager: ${pack.name} missing file: $fileName');
          return false;
        }
      }
      return true;
    } catch (e) {
      debugPrint('AssetDownloadManager: Error checking pack ${pack.name}: $e');
      return false;
    }
  }

  /// Download and extract a specific asset pack
  Future<void> downloadPack(AssetPack pack) async {
    final config = AssetRegistry.getConfig(pack);

    // Update state to downloading
    state = {
      ...state,
      pack: const PackDownloadState(
          status: DownloadStatus.downloading, progress: 0.0),
    };

    try {
      final docDir = await path_provider.getApplicationDocumentsDirectory();
      final zipFile = File(p.join(docDir.path, config.remoteFileName));

      // 1. Download
      debugPrint('AssetDownloadManager: Downloading ${config.displayName}...');
      await _dio.download(
        config.remoteUrl,
        zipFile.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final double progress = (received / total).clamp(0.0, 1.0);
            state = {
              ...state,
              pack: PackDownloadState(
                status: DownloadStatus.downloading,
                progress: progress * 0.8, // 80% for download
              ),
            };
          }
        },
      );

      // 2. Extract
      debugPrint('AssetDownloadManager: Extracting ${config.displayName}...');
      state = {
        ...state,
        pack: const PackDownloadState(
            status: DownloadStatus.downloading, progress: 0.85),
      };

      if (!await zipFile.exists()) {
        throw Exception("Downloaded file not found");
      }

      // Use compute/isolate for unzipping
      await compute(_extractZip, [zipFile.path, docDir.path]);

      // 3. Move files from subdirectory if needed
      await _flattenExtractedFiles(docDir, config.requiredFiles);

      // 4. Cleanup
      if (await zipFile.exists()) {
        await zipFile.delete();
      }

      // 5. Verify
      final success = await isPackDownloaded(pack);
      if (success) {
        state = {
          ...state,
          pack: const PackDownloadState(
              status: DownloadStatus.downloaded, progress: 1.0),
        };
        debugPrint(
            'AssetDownloadManager: ${config.displayName} downloaded successfully!');
      } else {
        throw Exception(
            "Verification failed - files not found after extraction");
      }
    } catch (e) {
      debugPrint(
          'AssetDownloadManager: Error downloading ${config.displayName}: $e');
      state = {
        ...state,
        pack: PackDownloadState(
            status: DownloadStatus.failed, error: e.toString()),
      };
    }
  }

  /// Move files from subdirectories to root if needed
  Future<void> _flattenExtractedFiles(
      Directory docDir, List<String> requiredFiles) async {
    for (final fileName in requiredFiles) {
      final rootFile = File(p.join(docDir.path, fileName));
      if (await rootFile.exists()) continue;

      // Search recursively
      final entities = docDir.listSync(recursive: true);
      for (var entity in entities) {
        if (entity is File &&
            p.basename(entity.path).toLowerCase() == fileName.toLowerCase()) {
          final newPath = p.join(docDir.path, fileName);
          debugPrint('AssetDownloadManager: Moving ${entity.path} -> $newPath');
          await entity.rename(newPath);
          break;
        }
      }
    }
  }

  /// Static function for isolate to extract zip
  static Future<void> _extractZip(List<String> args) async {
    final zipPath = args[0];
    final destPath = args[1];

    try {
      final bytes = File(zipPath).readAsBytesSync();
      final archive = ZipDecoder().decodeBytes(bytes);

      debugPrint(
          'AssetDownloadManager: Extracting ${archive.files.length} files...');
      extractArchiveToDisk(archive, destPath);
    } catch (e) {
      debugPrint('AssetDownloadManager: Error extracting zip: $e');
      rethrow;
    }
  }
}

/// Helper provider to get download state for a specific pack
@riverpod
PackDownloadState packDownloadState(Ref ref, AssetPack pack) {
  final allStates = ref.watch(assetDownloadManagerProvider);
  return allStates[pack] ?? const PackDownloadState();
}

/// Legacy helper for getting documents directory
Future<Directory> getApplicationDocumentsDirectory() =>
    path_provider.getApplicationDocumentsDirectory();
