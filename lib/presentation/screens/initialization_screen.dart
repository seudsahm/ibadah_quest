import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ibadah_quest/core/services/asset_download_service.dart';
import 'package:ibadah_quest/main.dart'; // Navigation target (AppRoot)

class InitializationScreen extends StatefulWidget {
  const InitializationScreen({super.key});

  @override
  State<InitializationScreen> createState() => _InitializationScreenState();
}

class _InitializationScreenState extends State<InitializationScreen> {
  final AssetDownloadService _downloadService = AssetDownloadService();
  double _progress = 0.0;
  String _status = 'Checking resources...';
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _startInitialization();
  }

  Future<void> _startInitialization() async {
    try {
      // DEBUG: Force re-download to fix potential corrupt/empty files from previous runs
      final docDir = await _downloadService.getApplicationDocumentsDirectory();
      final quranFile = File('${docDir.path}/quran.db');
      if (await quranFile.exists()) {
        final size = await quranFile.length();
        if (size < 1000000) {
          // If less than 1MB, it's definitely corrupt (should be 175MB)
          debugPrint(
              'Optimization: Found corrupt quran.db (${size} bytes). Deleting...');
          await quranFile.delete();
        }
      }

      final assetsExist = await _downloadService.areAssetsDownloaded();

      if (assetsExist) {
        _navigateToHome();
      } else {
        await _downloadAssets();
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = e.toString();
        _status = 'Initialization Failed';
      });
    }
  }

  Future<void> _downloadAssets() async {
    await _downloadService.downloadAndSetupAssets(
      onProgress: (val) {
        setState(() {
          _progress = val;
        });
      },
      onStatusChange: (status) {
        setState(() {
          _status = status;
        });
      },
    );
    _navigateToHome();
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AppRoot()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E), // Dark theme
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo or Icon
              const Icon(
                Icons.mosque_rounded,
                size: 80,
                color: Color(0xFFD4AF37), // Gold
              ),
              const SizedBox(height: 24),

              const Text(
                'IBADAH QUEST',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Cinzel', // Assuming font
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 48),

              if (_hasError) ...[
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 16),
                Text(
                  'Error: $_errorMessage',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _hasError = false;
                      _progress = 0;
                    });
                    _startInitialization();
                  },
                  child: const Text('Retry'),
                )
              ] else ...[
                // Progress Bar
                LinearProgressIndicator(
                  value: _progress,
                  backgroundColor: Colors.white10,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                ),
                const SizedBox(height: 16),
                Text(
                  _status,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Text(
                  '${(_progress * 100).toInt()}%',
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
