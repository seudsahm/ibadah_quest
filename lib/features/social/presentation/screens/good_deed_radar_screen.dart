import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GoodDeedRadarScreen extends StatefulWidget {
  const GoodDeedRadarScreen({super.key});

  @override
  State<GoodDeedRadarScreen> createState() => _GoodDeedRadarScreenState();
}

class _GoodDeedRadarScreenState extends State<GoodDeedRadarScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _searching = true;
  Map<String, dynamic>? _foundQuest;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat();
    // Simulate finding a quest
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _searching = false;
          _foundQuest = {
            'title': 'The Secret Smile',
            'desc': 'Smile at 3 strangers and say Salam confidently.',
            'rarity': 'Rare',
            'xp': 150
          };
          _controller.stop();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Good Deed Radar",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_searching) ...[
              RotationTransition(
                turns: _controller,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        Colors.green.withOpacity(0.0),
                        Colors.green.withOpacity(0.5)
                      ],
                    ),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text("Scanning Neighborhood...",
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 18)),
            ] else if (_foundQuest != null) ...[
              Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.green.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 5)
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.volunteer_activism,
                        color: Colors.green.shade600, size: 64),
                    const SizedBox(height: 16),
                    Text(_foundQuest!['title'],
                        style: GoogleFonts.outfit(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87)),
                    Text(_foundQuest!['rarity'],
                        style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: Colors.amber.shade800,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(_foundQuest!['desc'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                            fontSize: 16, color: Colors.black54)),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text("Accept Quest"),
                    )
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}
