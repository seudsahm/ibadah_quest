import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HijriReviewScreen extends StatelessWidget {
  const HijriReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: Text("Hijri Review 1445",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Text("Animation Placeholder",
            style: GoogleFonts.outfit(color: Colors.white)),
      ),
    );
  }
}
