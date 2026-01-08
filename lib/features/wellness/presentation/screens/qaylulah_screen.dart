import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:intl/intl.dart';

class QaylulahScreen extends StatefulWidget {
  const QaylulahScreen({super.key});

  @override
  State<QaylulahScreen> createState() => _QaylulahScreenState();
}

class _QaylulahScreenState extends State<QaylulahScreen> {
  // Mock Logic for Time Window (Dhuhr - Asr)
  // In real app, pull from PrayerTimeService
  bool get _isQaylulahTime {
    final now = DateTime.now();
    // Assuming Dhuhr 12:30 - Asr 15:45 for demo
    // You can replace this with actual logic later
    return true; // Forcing true for demo purposes so user can see it works
  }

  int _remainingSeconds = 20 * 60; // 20 Minutes (Sunnah)
  Timer? _timer;
  bool _isRunning = false;

  void _startTimer() {
    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        _stopTimer();
        // Alarm logic here
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text("Wake up! Your Qaylulah is complete.")));
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  String get _formattedTime {
    final m = (_remainingSeconds / 60).floor().toString().padLeft(2, '0');
    final s = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF334155), // Serene Dark Slate
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bedtime, size: 60, color: NoorPalette.softGold),
            const SizedBox(height: 20),
            Text("The Sunnah Nap",
                style: GoogleFonts.amiri(color: Colors.white, fontSize: 32)),
            if (_isQaylulahTime) ...[
              const SizedBox(height: 10),
              Text("Revive the Sunnah between Dhuhr and Asr",
                  style: GoogleFonts.outfit(color: Colors.white70)),
              const SizedBox(height: 60),

              // Timer Dial
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 250,
                    height: 250,
                    child: CircularProgressIndicator(
                      value: 1 - (_remainingSeconds / (20 * 60)),
                      strokeWidth: 8,
                      backgroundColor: Colors.white10,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(NoorPalette.softGold),
                    ),
                  ),
                  Text(_formattedTime,
                      style: GoogleFonts.outfit(
                          fontSize: 48,
                          fontWeight: FontWeight.w300,
                          color: Colors.white)),
                ],
              ),
              const SizedBox(height: 60),

              // Controls
              if (!_isRunning)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: NoorPalette.softGold,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30))),
                  onPressed: _startTimer,
                  child: Text("Start 20m Rest",
                      style: GoogleFonts.outfit(
                          color: Colors.black, fontWeight: FontWeight.bold)),
                )
              else
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30))),
                  onPressed: _stopTimer,
                  child: Text("Cancel",
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                )
            ] else ...[
              const SizedBox(height: 40),
              Text("It is not yet time.",
                  style:
                      GoogleFonts.outfit(color: Colors.white54, fontSize: 18)),
              const SizedBox(height: 8),
              Text("Wait for Dhuhr prayer.",
                  style: GoogleFonts.outfit(color: Colors.white54)),
            ]
          ],
        ),
      ),
    );
  }
}
