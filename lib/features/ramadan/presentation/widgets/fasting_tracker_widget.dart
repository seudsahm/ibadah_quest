import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:ibadah_quest/core/theme/ramadan/noor_ramadan_palette.dart';

/// Visual Fasting Tracker (Imsak & Iftar Countdown)
class FastingTrackerWidget extends ConsumerStatefulWidget {
  const FastingTrackerWidget({super.key});

  @override
  ConsumerState<FastingTrackerWidget> createState() =>
      _FastingTrackerWidgetState();
}

class _FastingTrackerWidgetState extends ConsumerState<FastingTrackerWidget> {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  String _targetLabel = "Loading...";
  double _progress = 0.0;
  bool _isFasting = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateState());
    _updateState(); // Immediate update
  }

  void _updateState() {
    final prayerAsync = ref.read(nextPrayerInfoProvider);

    prayerAsync.whenData((info) {
      if (info == null || info.allTimes == null) return;

      final now = DateTime.now();
      final prayerTimes = info.allTimes!;

      final nextFajr = prayerTimes.fajr.isBefore(now)
          ? prayerTimes.fajr.add(const Duration(days: 1))
          : prayerTimes.fajr;

      // Logic:
      // If BEFORE Fajr: Counting down to Fajr (Suhoor time)
      // If BETWEEN Fajr and Maghrib: Counting down to Maghrib (Fasting)
      // If AFTER Maghrib: Counting down to Fajr (Night)

      DateTime target;
      DateTime startPoint;

      if (now.isBefore(prayerTimes.fajr)) {
        // Pre-Fajr (Suhoor)
        _isFasting = false;
        _targetLabel = "Imsak (Fajr)";
        target = prayerTimes.fajr;
        startPoint = DateTime(now.year, now.month, now.day, 0, 0);
      } else if (now.isBefore(prayerTimes.maghrib)) {
        // Fasting
        _isFasting = true;
        _targetLabel = "Iftar (Maghrib)";
        target = prayerTimes.maghrib;
        startPoint = prayerTimes.fajr;
      } else {
        // Post-Iftar
        _isFasting = false;
        _targetLabel = "Next Fajr";
        target = nextFajr;
        startPoint = prayerTimes.maghrib;
      }

      setState(() {
        _remaining = target.difference(now);
        final totalDuration = target.difference(startPoint).inSeconds;
        final elapsed = now.difference(startPoint).inSeconds;

        if (totalDuration > 0) {
          _progress = (elapsed / totalDuration).clamp(0.0, 1.0);
        } else {
          _progress = 0.0;
        }
      });
    });
  }

  String _formatDuration(Duration d) {
    if (d.isNegative) return "00:00:00";
    final h = d.inHours.toString().padLeft(2, '0');
    final m = (d.inMinutes % 60).toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$h:$m:$s";
  }

  @override
  Widget build(BuildContext context) {
    // If we have no data yet
    if (_remaining == Duration.zero && _targetLabel == "Loading...") {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NoorRamadanPalette.midnightStart.withOpacity(0.8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: NoorRamadanPalette.lanternGold.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _isFasting ? "FASTING" : "PREPARING",
                    style: GoogleFonts.outfit(
                      color: NoorRamadanPalette.secondaryText,
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _targetLabel.toUpperCase(),
                    style: GoogleFonts.amiri(
                      color: NoorRamadanPalette.primaryText,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // Countdown Display
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: NoorRamadanPalette.goldGradient,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: NoorRamadanPalette.lanternGlow.withOpacity(0.4),
                      blurRadius: 12,
                    )
                  ],
                ),
                child: Text(
                  _formatDuration(_remaining),
                  style: GoogleFonts.robotoMono(
                    // Monospace for numbers
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Progress Bar
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              LayoutBuilder(builder: (context, constraints) {
                return Container(
                  height: 8,
                  width: constraints.maxWidth * _progress,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          NoorRamadanPalette.lanternGold,
                          NoorRamadanPalette.rubyIftar
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color:
                              NoorRamadanPalette.lanternGold.withOpacity(0.5),
                          blurRadius: 8,
                        )
                      ]),
                );
              }),
              // Indicator Dot
              LayoutBuilder(builder: (context, constraints) {
                return Positioned(
                  left: (constraints.maxWidth * _progress) - 6,
                  top: -2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.white, blurRadius: 4),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
