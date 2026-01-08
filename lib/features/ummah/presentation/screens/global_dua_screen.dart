import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GlobalDuaScreen extends StatelessWidget {
  const GlobalDuaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: Text("Duas for the World",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Dua Request Sent!")));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                    image: NetworkImage(
                        "https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/World_map_blank_without_borders.svg/2000px-World_map_blank_without_borders.svg.png"), // Placeholder
                    fit: BoxFit.contain,
                    colorFilter:
                        ColorFilter.mode(Colors.grey, BlendMode.srcATop) // Tint
                    )),
            child: Stack(
              children: [
                // Pins
                const Align(
                    alignment: Alignment(0.2, -0.3),
                    child: Icon(Icons.location_on, color: Colors.amber)),
                const Align(
                    alignment: Alignment(-0.5, 0.1),
                    child: Icon(Icons.location_on, color: Colors.amber)),
                const Align(
                    alignment: Alignment(0.8, 0.5),
                    child: Icon(Icons.location_on, color: Colors.amber)),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Live Requests",
                        style: GoogleFonts.outfit(
                            color: Colors.white54, fontSize: 10)),
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildDuaCard("Sister Maryam (USA)",
                    "Please pray for my mother's health.", 540),
                _buildDuaCard("Brother Ahmed (Palestine)",
                    "Pray for our safety and peace.", 12050),
                _buildDuaCard("Anonymous (India)",
                    "Looking for a job, please make dua.", 32),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDuaCard(String author, String text, int ameens) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(author,
                  style: GoogleFonts.outfit(
                      color: Colors.amber, fontWeight: FontWeight.bold)),
              Icon(Icons.more_horiz, color: Colors.white54, size: 16),
            ],
          ),
          const SizedBox(height: 8),
          Text(text,
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.volunteer_activism,
                  color: Colors.pinkAccent, size: 16),
              const SizedBox(width: 4),
              Text("$ameens Ameens",
                  style:
                      GoogleFonts.outfit(color: Colors.white54, fontSize: 12)),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(80, 30),
                    backgroundColor: Colors.white10,
                    foregroundColor: Colors.white),
                child: const Text("Ameen"),
              )
            ],
          )
        ],
      ),
    );
  }
}
