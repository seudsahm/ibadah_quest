import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/core/services/prayer_time_service.dart';
import 'package:intl/intl.dart';

class PrayerTimesCard extends ConsumerWidget {
  const PrayerTimesCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prayerTimesAsync = ref.watch(allPrayerTimesProvider);

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mosque, color: Colors.amber, size: 20),
              ),
              const SizedBox(width: 12),
              const Text("Prayer Times", style: AppStyles.h3),
              const Spacer(),
              Text(
                DateFormat('EEE, MMM d').format(DateTime.now()),
                style: AppStyles.caption,
              ),
            ],
          ),
          const SizedBox(height: 16),
          prayerTimesAsync.when(
            data: (prayers) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: prayers.map((prayer) {
                return _buildPrayerItem(prayer);
              }).toList(),
            ),
            loading: () => const Center(
              child: SizedBox(
                height: 60,
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
            ),
            error: (err, _) =>
                Text("Unable to load prayer times", style: AppStyles.caption),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerItem(PrayerTimeData prayer) {
    final timeFormat = DateFormat('h:mm');
    final periodFormat = DateFormat('a');

    // Colors based on status
    Color bgColor;
    Color textColor;
    Color timeColor;

    if (prayer.isCurrent) {
      bgColor = Colors.amber.withOpacity(0.3);
      textColor = Colors.amber;
      timeColor = Colors.white;
    } else if (prayer.isPassed) {
      bgColor = Colors.white.withOpacity(0.05);
      textColor = Colors.white38;
      timeColor = Colors.white38;
    } else {
      bgColor = Colors.white.withOpacity(0.1);
      textColor = Colors.white70;
      timeColor = Colors.white;
    }

    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: prayer.isCurrent
              ? Border.all(color: Colors.amber.withOpacity(0.5), width: 1.5)
              : null,
        ),
        child: Column(
          children: [
            // Prayer Icon
            Icon(
              _getPrayerIcon(prayer.name),
              color: textColor,
              size: 18,
            ),
            const SizedBox(height: 4),
            // Prayer Name
            Text(
              prayer.name,
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    prayer.isCurrent ? FontWeight.bold : FontWeight.normal,
                color: textColor,
              ),
            ),
            const SizedBox(height: 2),
            // Time
            Text(
              timeFormat.format(prayer.time),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: timeColor,
              ),
            ),
            Text(
              periodFormat.format(prayer.time).toLowerCase(),
              style: TextStyle(
                fontSize: 8,
                color: timeColor.withOpacity(0.7),
              ),
            ),
            // Current indicator
            if (prayer.isCurrent) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "NOW",
                  style: TextStyle(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getPrayerIcon(String name) {
    switch (name) {
      case 'Fajr':
        return Icons.wb_twilight;
      case 'Dhuhr':
        return Icons.wb_sunny;
      case 'Asr':
        return Icons.sunny_snowing;
      case 'Maghrib':
        return Icons.nightlight_round;
      case 'Isha':
        return Icons.nights_stay;
      default:
        return Icons.access_time;
    }
  }
}
