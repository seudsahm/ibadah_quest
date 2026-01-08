import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BarakahHubScreen extends StatelessWidget {
  const BarakahHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = [
      {'title': 'Surah Kahf (Audio)', 'size': '15 MB', 'type': 'Audio'},
      {'title': 'Morning Adhkar (PDF)', 'size': '2 MB', 'type': 'PDF'},
      {'title': 'Fiqh of Fasting (Ebook)', 'size': '5 MB', 'type': 'Ebook'},
      {'title': 'Prophetic Duas (List)', 'size': '1 MB', 'type': 'Text'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF111827), // Gray 900
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Barakah Hub (P2P)",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.bluetooth_searching),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Scanning for nearby devices...")));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            color: Colors.indigo.withOpacity(0.1),
            child: Column(
              children: [
                const Icon(Icons.wifi_tethering,
                    color: Colors.indigoAccent, size: 48),
                const SizedBox(height: 12),
                Text("Share Knowledge, Multiply Reward",
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                Text("Send files to nearby family members offline.",
                    style: GoogleFonts.outfit(
                        color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: resources.length,
              itemBuilder: (context, index) {
                final res = resources[index];
                return Card(
                  color: Colors.white.withOpacity(0.05),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                        res['type'] == 'Audio'
                            ? Icons.audiotrack
                            : Icons.picture_as_pdf,
                        color: Colors.white70),
                    title: Text(res['title']!,
                        style: GoogleFonts.outfit(color: Colors.white)),
                    subtitle: Text(res['size']!,
                        style: GoogleFonts.outfit(color: Colors.white38)),
                    trailing: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(
                                "Sending '${res['title']}' via BarakahLink...")));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text("Send"),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
