import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:isar/isar.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/core/services/season_manager.dart';

part 'scrapbook_service.g.dart';

class SeasonMilestone {
  final String title;
  final String description;
  final DateTime date;
  final int xpEarned;
  final String? iconName;

  SeasonMilestone({
    required this.title,
    required this.description,
    required this.date,
    required this.xpEarned,
    this.iconName,
  });
}

class ScrapbookData {
  final String userName;
  final String seasonName;
  final DateTime seasonStart;
  final DateTime seasonEnd;
  final int totalXp;
  final int questsCompleted;
  final int prayersTracked;
  final List<String> unlockedBadges;
  final List<SeasonMilestone> milestones;
  final int streakAchieved;

  ScrapbookData({
    required this.userName,
    required this.seasonName,
    required this.seasonStart,
    required this.seasonEnd,
    required this.totalXp,
    required this.questsCompleted,
    required this.prayersTracked,
    required this.unlockedBadges,
    required this.milestones,
    required this.streakAchieved,
  });
}

@riverpod
class ScrapbookService extends _$ScrapbookService {
  @override
  FutureOr<void> build() async {}

  Future<ScrapbookData> gatherSeasonData(SeasonID season) async {
    final user = ref.read(userStreamProvider).valueOrNull;
    final isar = await ref.read(localDbProvider.future);

    String seasonName = _getSeasonName(season);
    DateTime now = DateTime.now();
    DateTime seasonStart = DateTime(now.year, now.month - 1, 1);
    DateTime seasonEnd = now;

    // Get all quests (used as proxy for activity)
    final allQuests = await isar.questEntitys.where().findAll();

    // Generate milestones based on achievements
    final milestones = <SeasonMilestone>[];

    if (allQuests.length >= 5) {
      milestones.add(SeasonMilestone(
        title: "First 5 Quests",
        description: "Completed your first 5 quests this season!",
        date: seasonStart.add(const Duration(days: 2)),
        xpEarned: 50,
        iconName: "check_circle",
      ));
    }

    if (allQuests.length >= 10) {
      milestones.add(SeasonMilestone(
        title: "Quest Champion",
        description: "Reached 10 completed quests!",
        date: seasonStart.add(const Duration(days: 7)),
        xpEarned: 100,
        iconName: "emoji_events",
      ));
    }

    if ((user?.currentStreak ?? 0) >= 7) {
      milestones.add(SeasonMilestone(
        title: "Week Warrior",
        description: "Achieved a 7-day consistency streak!",
        date: seasonStart.add(const Duration(days: 7)),
        xpEarned: 75,
        iconName: "local_fire_department",
      ));
    }

    return ScrapbookData(
      userName: user?.name ?? "Traveler",
      seasonName: seasonName,
      seasonStart: seasonStart,
      seasonEnd: seasonEnd,
      totalXp: user?.xp ?? 0,
      questsCompleted: allQuests.length,
      prayersTracked: allQuests.where((q) => q.category == 'salah').length * 5,
      unlockedBadges: [
        "Consistent Worshipper",
        "Quest Explorer",
        "Ramadan Champion"
      ],
      milestones: milestones,
      streakAchieved: user?.currentStreak ?? 0,
    );
  }

  String _getSeasonName(SeasonID season) {
    switch (season) {
      case SeasonID.season_ramadan:
        return "Ramadan Journey";
      case SeasonID.season_eid_adha:
        return "Hajj Season";
      case SeasonID.season_ashura:
        return "Muharram Reflections";
      case SeasonID.season_shaban:
        return "Sha'ban Preparation";
      default:
        return "My Spiritual Journey";
    }
  }

  Future<Uint8List> generateScrapbook(ScrapbookData data) async {
    final pdf = pw.Document();

    // Cover Page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Text(
                "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
                style:
                    pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 40),
              pw.Text(
                data.seasonName,
                style:
                    pw.TextStyle(fontSize: 36, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 16),
              pw.Text(
                "A Spiritual Scrapbook for",
                style: const pw.TextStyle(fontSize: 14),
              ),
              pw.Text(
                data.userName,
                style:
                    pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 40),
              pw.Text(
                "${_formatDate(data.seasonStart)} - ${_formatDate(data.seasonEnd)}",
                style:
                    const pw.TextStyle(fontSize: 12, color: PdfColors.grey600),
              ),
            ],
          );
        },
      ),
    );

    // Stats Page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text("Season Highlights",
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 24),
              _buildStatCard("Total XP Earned", "${data.totalXp}"),
              pw.SizedBox(height: 12),
              _buildStatCard("Quests Completed", "${data.questsCompleted}"),
              pw.SizedBox(height: 12),
              _buildStatCard("Prayers Tracked", "${data.prayersTracked}"),
              pw.SizedBox(height: 12),
              _buildStatCard("Best Streak", "${data.streakAchieved} days"),
              pw.SizedBox(height: 32),
              pw.Text("Badges Unlocked",
                  style: pw.TextStyle(
                      fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 12),
              pw.Wrap(
                spacing: 8,
                runSpacing: 8,
                children: data.unlockedBadges
                    .map((badge) => pw.Container(
                          padding: const pw.EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: pw.BoxDecoration(
                            color: PdfColors.amber100,
                            borderRadius: pw.BorderRadius.circular(16),
                          ),
                          child: pw.Text(badge,
                              style: const pw.TextStyle(fontSize: 10)),
                        ))
                    .toList(),
              ),
            ],
          );
        },
      ),
    );

    // Milestones Page
    if (data.milestones.isNotEmpty) {
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(40),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text("Milestones Achieved",
                    style: pw.TextStyle(
                        fontSize: 24, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 24),
                ...data.milestones.map((m) => pw.Container(
                      margin: const pw.EdgeInsets.only(bottom: 16),
                      padding: const pw.EdgeInsets.all(16),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.grey200,
                        borderRadius: pw.BorderRadius.circular(8),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(m.title,
                                  style: pw.TextStyle(
                                      fontWeight: pw.FontWeight.bold)),
                              pw.Text("+${m.xpEarned} XP",
                                  style: const pw.TextStyle(
                                      color: PdfColors.amber)),
                            ],
                          ),
                          pw.SizedBox(height: 4),
                          pw.Text(m.description,
                              style: const pw.TextStyle(fontSize: 10)),
                          pw.Text(_formatDate(m.date),
                              style: const pw.TextStyle(
                                  fontSize: 9, color: PdfColors.grey600)),
                        ],
                      ),
                    )),
              ],
            );
          },
        ),
      );
    }

    // Closing Page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(
                "جزاكم الله خيرا",
                style:
                    pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
              ),
              pw.SizedBox(height: 16),
              pw.Text(
                "May Allah accept your efforts and\ngrant you the highest ranks in Jannah.",
                style: const pw.TextStyle(fontSize: 14),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 40),
              pw.Text(
                "Generated by Ibadah Quest",
                style:
                    const pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  pw.Widget _buildStatCard(String label, String value) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label),
          pw.Text(value,
              style:
                  pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  Future<File> savePdf(Uint8List pdfBytes, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.pdf');
    await file.writeAsBytes(pdfBytes);
    return file;
  }

  Future<void> sharePdf(File pdfFile) async {
    await Share.shareXFiles([XFile(pdfFile.path)],
        text: 'My Spiritual Scrapbook from Ibadah Quest');
  }
}
