import 'package:flutter/foundation.dart';

/// Defines all downloadable asset packs in the app.
/// Each pack is a separate zip file on Supabase that can be downloaded independently.
enum AssetPack {
  quran,
  seerah,
  stories,
}

/// Configuration for each asset pack
class AssetPackConfig {
  final AssetPack pack;
  final String displayName;
  final String description;
  final String remoteFileName;
  final List<String> requiredFiles;
  final String estimatedSize;

  const AssetPackConfig({
    required this.pack,
    required this.displayName,
    required this.description,
    required this.remoteFileName,
    required this.requiredFiles,
    required this.estimatedSize,
  });

  String get remoteUrl =>
      'https://vgkcepmlnzmeumvbysjj.supabase.co/storage/v1/object/public/app-assets/$remoteFileName';
}

/// Registry of all available asset packs
class AssetRegistry {
  static const String _supabaseBaseUrl =
      'https://vgkcepmlnzmeumvbysjj.supabase.co/storage/v1/object/public/app-assets';

  static final Map<AssetPack, AssetPackConfig> packs = {
    AssetPack.quran: const AssetPackConfig(
      pack: AssetPack.quran,
      displayName: 'Quran',
      description: 'Complete Quran with translations',
      remoteFileName: 'quran.zip',
      requiredFiles: ['quran.db'],
      estimatedSize: '~50 MB',
    ),
    AssetPack.seerah: const AssetPackConfig(
      pack: AssetPack.seerah,
      displayName: 'Seerah',
      description: 'Life of the Prophet ﷺ',
      remoteFileName: 'seerah.zip',
      requiredFiles: ['seeraah.json'],
      estimatedSize: '~2 MB',
    ),
    AssetPack.stories: const AssetPackConfig(
      pack: AssetPack.stories,
      displayName: 'Islamic Stories',
      description: 'Stories of the Prophets',
      remoteFileName: 'stories.zip',
      requiredFiles: ['islamic_stories.json'],
      estimatedSize: '~5 MB',
    ),
  };

  static AssetPackConfig getConfig(AssetPack pack) {
    return packs[pack]!;
  }
}
