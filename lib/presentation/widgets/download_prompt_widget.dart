import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/services/asset_download_service.dart';
import 'package:ibadah_quest/core/services/asset_registry.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

/// A widget that shows a download prompt for an asset pack.
/// When the pack is downloaded, it shows the [child] widget instead.
class DownloadPromptWidget extends ConsumerStatefulWidget {
  final AssetPack pack;
  final Widget child;
  final VoidCallback? onDownloadComplete;

  const DownloadPromptWidget({
    super.key,
    required this.pack,
    required this.child,
    this.onDownloadComplete,
  });

  @override
  ConsumerState<DownloadPromptWidget> createState() =>
      _DownloadPromptWidgetState();
}

class _DownloadPromptWidgetState extends ConsumerState<DownloadPromptWidget> {
  DownloadStatus? _previousStatus;

  @override
  Widget build(BuildContext context) {
    final downloadState = ref.watch(packDownloadStateProvider(widget.pack));
    final config = AssetRegistry.getConfig(widget.pack);

    // Detect when download completes
    if (_previousStatus == DownloadStatus.downloading &&
        downloadState.status == DownloadStatus.downloaded) {
      // Trigger callback after build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onDownloadComplete?.call();
      });
    }
    _previousStatus = downloadState.status;

    switch (downloadState.status) {
      case DownloadStatus.downloaded:
        return widget.child;

      case DownloadStatus.downloading:
        return _buildDownloadingView(context, config, downloadState);

      case DownloadStatus.failed:
        return _buildFailedView(context, ref, config, downloadState);

      case DownloadStatus.notDownloaded:
      default:
        return _buildPromptView(context, ref, config);
    }
  }

  Widget _buildPromptView(
      BuildContext context, WidgetRef ref, AssetPackConfig config) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: NoorPalette.emeraldInk.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.cloud_download_outlined,
                size: 48,
                color: NoorPalette.emeraldInk,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            Text(
              'Download ${config.displayName}',
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: NoorPalette.forestText,
              ),
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              config.description,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: NoorPalette.forestText.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),

            // Size indicator
            Text(
              config.estimatedSize,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: NoorPalette.forestText.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 32),

            // Download button
            ElevatedButton.icon(
              onPressed: () {
                ref
                    .read(assetDownloadManagerProvider.notifier)
                    .downloadPack(widget.pack);
              },
              icon: const Icon(Icons.download),
              label: Text('Download ${config.displayName}'),
              style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDownloadingView(BuildContext context, AssetPackConfig config,
      PackDownloadState downloadState) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Progress indicator
            SizedBox(
              width: 100,
              height: 100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: downloadState.progress,
                    strokeWidth: 6,
                    backgroundColor: NoorPalette.emeraldInk.withOpacity(0.2),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(NoorPalette.emeraldInk),
                  ),
                  Text(
                    '${(downloadState.progress * 100).toInt()}%',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: NoorPalette.forestText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Status text
            Text(
              'Downloading ${config.displayName}...',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: NoorPalette.forestText,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              'Please wait while we prepare your content',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: NoorPalette.forestText.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFailedView(BuildContext context, WidgetRef ref,
      AssetPackConfig config, PackDownloadState downloadState) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            Text(
              'Download Failed',
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: NoorPalette.forestText,
              ),
            ),
            const SizedBox(height: 8),

            // Error message
            Text(
              downloadState.error ?? 'An unknown error occurred',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.red.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 32),

            // Retry button
            ElevatedButton.icon(
              onPressed: () {
                ref
                    .read(assetDownloadManagerProvider.notifier)
                    .downloadPack(widget.pack);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
