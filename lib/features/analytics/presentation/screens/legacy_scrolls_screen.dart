import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LegacyScrollsScreen extends StatelessWidget {
  const LegacyScrollsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: Text("Legacy Scrolls",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.description_outlined, size: 100, color: Colors.white24),
            const SizedBox(height: 20),
            Text("Generate PDF Report",
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 20)),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Generating Monthly Legacy Scroll...")));
              },
              icon: const Icon(Icons.download),
              label: const Text("Download Last Month"),
            )
          ],
        ),
      ),
    );
  }
}
