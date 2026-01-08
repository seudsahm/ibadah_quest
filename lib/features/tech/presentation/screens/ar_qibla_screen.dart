import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ArQiblaScreen extends StatefulWidget {
  const ArQiblaScreen({super.key});

  @override
  State<ArQiblaScreen> createState() => _ArQiblaScreenState();
}

class _ArQiblaScreenState extends State<ArQiblaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Mock Camera View
          Container(
            color: Colors.grey.shade900,
            child: Center(
              child: Icon(Icons.camera_alt, size: 80, color: Colors.white24),
            ),
          ),

          // AR Overlay
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.greenAccent)),
                  child: Text("Qibla is 45° East",
                      style: GoogleFonts.outfit(color: Colors.white)),
                ),
                const SizedBox(height: 20),
                Icon(Icons.arrow_upward,
                    size: 100, color: Colors.greenAccent.withOpacity(0.8)),
                const SizedBox(height: 100),
              ],
            ),
          ),

          // Controls
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  heroTag: 'calib',
                  mini: true,
                  backgroundColor: Colors.white24,
                  onPressed: () {},
                  child: const Icon(Icons.compass_calibration,
                      color: Colors.white),
                ),
                FloatingActionButton(
                  heroTag: 'map',
                  backgroundColor: Colors.greenAccent,
                  onPressed: () {},
                  child: const Icon(Icons.map, color: Colors.black),
                ),
              ],
            ),
          ),

          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          )
        ],
      ),
    );
  }
}
