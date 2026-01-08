import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:intl/intl.dart';

class AstralClock extends StatefulWidget {
  const AstralClock({super.key});

  @override
  State<AstralClock> createState() => _AstralClockState();
}

class _AstralClockState extends State<AstralClock>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  DateTime _now = DateTime.now();

  // Mock Prayer Times (In real app, fetch from Adhan logic)
  final Map<String, DateTime> _prayers = {
    "Fajr": DateTime.now().copyWith(hour: 5, minute: 0),
    "Dhuhr": DateTime.now().copyWith(hour: 12, minute: 30),
    "Asr": DateTime.now().copyWith(hour: 15, minute: 45),
    "Maghrib": DateTime.now().copyWith(hour: 18, minute: 15),
    "Isha": DateTime.now().copyWith(hour: 19, minute: 45),
  };

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  MapEntry<String, DateTime> _getNextPrayer() {
    for (var entry in _prayers.entries) {
      if (entry.value.isAfter(_now)) {
        return entry;
      }
    }
    return MapEntry("Fajr", _prayers["Fajr"]!.add(const Duration(days: 1)));
  }

  MapEntry<String, DateTime> _getCurrentPrayer() {
    MapEntry<String, DateTime>? last;
    for (var entry in _prayers.entries) {
      if (entry.value.isBefore(_now)) {
        last = entry;
      }
    }
    return last ??
        MapEntry("Isha", _prayers["Isha"]!.subtract(const Duration(days: 1)));
  }

  @override
  Widget build(BuildContext context) {
    final nextPrayer = _getNextPrayer();
    final timeUntil = nextPrayer.value.difference(_now);

    final formattedTime =
        "${timeUntil.inHours.toString().padLeft(2, '0')}:${(timeUntil.inMinutes % 60).toString().padLeft(2, '0')}:${(timeUntil.inSeconds % 60).toString().padLeft(2, '0')}";

    // Theme Logic
    List<Color> gradientColors;
    if (nextPrayer.key == "Maghrib") {
      gradientColors = [const Color(0xFFEA580C), const Color(0xFFFEF3C7)];
    } else if (nextPrayer.key == "Fajr") {
      gradientColors = [const Color(0xFF1E1B4B), const Color(0xFF4338CA)];
    } else {
      gradientColors = [const Color(0xFF0EA5E9), const Color(0xFFE0F2FE)];
    }

    final isDark = nextPrayer.key == "Fajr" ||
        nextPrayer.key == "Maghrib" ||
        nextPrayer.key == "Isha";
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          boxShadow: [
            BoxShadow(
              color: gradientColors.first.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 10),
            )
          ]),
      child: Column(
        children: [
          // Main Clock
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            color: textColor.withOpacity(0.7), size: 16),
                        const SizedBox(width: 4),
                        Text("Makkah, SA",
                            style: GoogleFonts.outfit(
                                color: textColor.withOpacity(0.7),
                                fontSize: 12)),
                      ],
                    ),
                    Text(nextPrayer.key.toUpperCase(),
                        style: GoogleFonts.outfit(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(formattedTime,
                        style: GoogleFonts.outfit(
                            color: textColor,
                            fontSize: 48,
                            fontWeight: FontWeight.w300,
                            letterSpacing: -1)),
                    const SizedBox(width: 8),
                    Text("REMAINING",
                        style: GoogleFonts.outfit(
                            color: textColor.withOpacity(0.5),
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),

          // Divider
          Container(height: 1, color: textColor.withOpacity(0.1)),

          // Full Schedule Strip
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _prayers.entries.map((e) {
                final isNext = e.key == nextPrayer.key;
                return Column(
                  children: [
                    Text(e.key.substring(0, 1),
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            color:
                                isNext ? textColor : textColor.withOpacity(0.5),
                            fontSize: 10)),
                    const SizedBox(height: 2),
                    Text(DateFormat.Hm().format(e.value), // hh:mm
                        style: GoogleFonts.outfit(
                            color:
                                isNext ? textColor : textColor.withOpacity(0.6),
                            fontSize: 10))
                  ],
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
