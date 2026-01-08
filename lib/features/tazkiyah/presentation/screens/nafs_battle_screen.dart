import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

class NafsBattleScreen extends StatefulWidget {
  const NafsBattleScreen({super.key});

  @override
  State<NafsBattleScreen> createState() => _NafsBattleScreenState();
}

class _NafsBattleScreenState extends State<NafsBattleScreen> {
  bool _isActive = false;
  int _secondsLeft = 1200; // 20 minutes default
  Timer? _timer;

  void _toggleSession() {
    HapticFeedback.mediumImpact();
    setState(() {
      _isActive = !_isActive;
    });

    if (_isActive) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted) return;
        setState(() {
          if (_secondsLeft > 0) {
            _secondsLeft--;
          } else {
            _isActive = false;
            _timer?.cancel();
            // Battle Won Logic
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Battle Won! +50 XP")));
          }
        });
      });
    } else {
      _timer?.cancel();
    }
  }

  String get _timerString {
    final minutes = (_secondsLeft / 60).floor().toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Battle Against Nafs",
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isActive ? Colors.redAccent : Colors.white24,
                  width: 4,
                ),
                boxShadow: _isActive
                    ? [
                        BoxShadow(
                            color: Colors.redAccent.withOpacity(0.3),
                            blurRadius: 40,
                            spreadRadius: 10)
                      ]
                    : [],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isActive ? Icons.lock : Icons.lock_open,
                      size: 40,
                      color: _isActive ? Colors.redAccent : Colors.white54,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _timerString,
                      style: GoogleFonts.outfit(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      _isActive ? "FOCUS MODE" : "READY",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: _isActive ? Colors.redAccent : Colors.white54,
                        letterSpacing: 4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 60),
            Text(
              "Challenge: Digital Detox",
              style: GoogleFonts.outfit(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Resist distraction for 20 minutes.",
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.white38,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _toggleSession,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isActive ? Colors.red[900] : Colors.white,
                foregroundColor: _isActive ? Colors.white : Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              child: Text(
                _isActive ? "SURRENDER" : "BEGIN BATTLE",
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
