import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FamilyShuraScreen extends StatefulWidget {
  const FamilyShuraScreen({super.key});

  @override
  State<FamilyShuraScreen> createState() => _FamilyShuraScreenState();
}

class _FamilyShuraScreenState extends State<FamilyShuraScreen> {
  final List<Map<String, dynamic>> _topics = [
    {
      'title': 'Weekend Outing',
      'options': ['Park', 'Museum', 'Hiking'],
      'votes': [2, 1, 0]
    },
    {
      'title': 'Dinner Choice',
      'options': ['Biryani', 'Pizza'],
      'votes': [1, 3]
    },
    {
      'title': 'Charity Project',
      'options': ['Food Drive', 'Donation'],
      'votes': [2, 2]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B), // Indigo 950
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Family Shura Council",
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Next Meeting Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF4338CA)]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month,
                      color: Colors.white, size: 40),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Next Meeting",
                          style: GoogleFonts.outfit(
                              color: Colors.white70, fontSize: 14)),
                      Text("Friday after Maghrib",
                          style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Topics & Voting
            Text("Active Topics",
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ..._topics.map((topic) => Card(
                  color: Colors.white.withOpacity(0.05),
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(topic['title'],
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        ...List.generate((topic['options'] as List).length,
                            (index) {
                          final option = topic['options'][index];
                          final votes = topic['votes'][index];
                          final total = (topic['votes'] as List<int>)
                              .reduce((a, b) => a + b);
                          final pct = total == 0 ? 0.0 : votes / total;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(option,
                                        style: GoogleFonts.outfit(
                                            color: Colors.white70)),
                                    Text("$votes votes",
                                        style: GoogleFonts.outfit(
                                            color: Colors.white38,
                                            fontSize: 12)),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                LinearProgressIndicator(
                                  value: pct,
                                  backgroundColor: Colors.white10,
                                  color: Colors.amber,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.thumb_up_outlined, size: 16),
                            label: const Text("Vote"),
                            style: TextButton.styleFrom(
                                foregroundColor: Colors.amber),
                          ),
                        )
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.amber,
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text("New Topic",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
