import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/data/local_db.dart';

class CosmeticShopScreen extends ConsumerWidget {
  const CosmeticShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(familyServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text("Bazaar of Barakah",
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: NoorPalette.divineGold.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: NoorPalette.divineGold),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.monetization_on,
                        color: NoorPalette.divineGold, size: 16),
                    const SizedBox(width: 8),
                    Text(
                      userAsync.value?.coins.toString() ?? "0",
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: NoorPalette.divineGold),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Avatar Frames"),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildShopItem(context, ref, "Gold Frame",
                      "assets/frames/gold.png", 500, Colors.amber),
                  _buildShopItem(context, ref, "Emerald Halo",
                      "assets/frames/emerald.png", 300, Colors.green),
                  _buildShopItem(context, ref, "Silver Border",
                      "assets/frames/silver.png", 100, Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _buildSectionTitle("Profile Themes"),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildShopItem(context, ref, "Night Journey",
                      "assets/themes/night.png", 1000, Colors.indigo),
                  _buildShopItem(context, ref, "Desert Dawn",
                      "assets/themes/desert.png", 800, Colors.orange),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget _buildShopItem(BuildContext context, WidgetRef ref, String name,
      String asset, int price, Color color) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2),
            ),
            child: Icon(Icons.person, color: color, size: 40),
          ),
          Text(
            name,
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Purchase logic coming soon!")));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: NoorPalette.divineGold,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 36),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text("$price",
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
