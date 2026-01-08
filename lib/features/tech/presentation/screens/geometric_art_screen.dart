import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GeometricArtScreen extends StatefulWidget {
  const GeometricArtScreen({super.key});

  @override
  State<GeometricArtScreen> createState() => _GeometricArtScreenState();
}

class _GeometricArtScreenState extends State<GeometricArtScreen> {
  final List<bool> _grid = List.generate(64, (index) => false); // 8x8 Grid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: Text("Geometric Art",
            style: GoogleFonts.outfit(color: Colors.white)),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pattern saved to gallery!")));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      border: Border.all(color: Colors.amber, width: 4),
                      borderRadius: BorderRadius.circular(12)),
                  child: GridView.builder(
                    itemCount: 64,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8),
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _grid[index] = !_grid[index]),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              color: _grid[index]
                                  ? Colors.amber
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                  color: Colors.amber.withOpacity(0.2))),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text("Tap tiles to create your pattern.",
                style: GoogleFonts.outfit(color: Colors.white70)),
          ),
          // Patterns
          SizedBox(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildPreset("Star"),
                _buildPreset("Rosette"),
                _buildPreset("Kufic"),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildPreset(String name) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white24)),
      alignment: Alignment.center,
      child: Text(name, style: GoogleFonts.outfit(color: Colors.white)),
    );
  }
}
