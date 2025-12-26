import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/features/quests/data/models/quest_entity.dart';
import 'package:isar/isar.dart';
import 'package:ibadah_quest/data/local_db.dart';

part 'legacy_scroll_service.g.dart';

class LegacyScrollData {
  final String userName;
  final int totalXp;
  final int level;
  final int streak;
  final int questsCompleted;
  final List<String> topBadges;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String seasonName;

  LegacyScrollData({
    required this.userName,
    required this.totalXp,
    required this.level,
    required this.streak,
    required this.questsCompleted,
    required this.topBadges,
    required this.periodStart,
    required this.periodEnd,
    required this.seasonName,
  });
}

@riverpod
class LegacyScrollService extends _$LegacyScrollService {
  @override
  FutureOr<void> build() async {}

  Future<LegacyScrollData> gatherData({
    required DateTime start,
    required DateTime end,
    required String seasonName,
  }) async {
    final user = ref.read(userStreamProvider).valueOrNull;
    final isar = await ref.read(localDbProvider.future);

    // Count completed quests in period
    final completedQuests =
        await isar.questEntitys.filter().isCompletedEqualTo(true).findAll();

    return LegacyScrollData(
      userName: user?.name ?? "Traveler",
      totalXp: user?.xp ?? 0,
      level: user?.level ?? 1,
      streak: user?.streak ?? 0,
      questsCompleted: completedQuests.length,
      topBadges: ["Consistent Worshipper", "Quest Master", "Dhikr Champion"],
      periodStart: start,
      periodEnd: end,
      seasonName: seasonName,
    );
  }

  Future<Uint8List> generatePdf(LegacyScrollData data) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text(
                      "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      "LEGACY SCROLL",
                      style: pw.TextStyle(
                          fontSize: 28, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      data.seasonName,
                      style: pw.TextStyle(fontSize: 16, color: PdfColors.amber),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),

              // User Info
              pw.Container(
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey200,
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("Traveler: ${data.userName}",
                        style: pw.TextStyle(
                            fontSize: 18, fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 8),
                    pw.Text(
                        "Period: ${_formatDate(data.periodStart)} - ${_formatDate(data.periodEnd)}"),
                  ],
                ),
              ),
              pw.SizedBox(height: 24),

              // Stats Section
              pw.Text("SPIRITUAL ACHIEVEMENTS",
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 12),
              _buildStatRow("Total XP Earned", "${data.totalXp}"),
              _buildStatRow("Level Reached", "${data.level}"),
              _buildStatRow("Consistency Streak", "${data.streak} days"),
              _buildStatRow("Quests Completed", "${data.questsCompleted}"),
              pw.SizedBox(height: 24),

              // Badges
              pw.Text("TOP BADGES",
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 8),
              ...data.topBadges.map((badge) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Row(
                      children: [
                        pw.Text("★ ",
                            style: pw.TextStyle(
                                color: PdfColors.amber,
                                fontWeight: pw.FontWeight.bold)),
                        pw.Text(badge),
                      ],
                    ),
                  )),
              pw.SizedBox(height: 30),

              // Footer
              pw.Divider(),
              pw.SizedBox(height: 12),
              pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text(
                      "May Allah accept your efforts and grant you",
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                    pw.Text(
                      "the highest ranks in Jannah. Ameen.",
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      "Generated by Ibadah Quest",
                      style:
                          pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  pw.Widget _buildStatRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label),
          pw.Text(value, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  Future<File> savePdf(Uint8List pdfBytes, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.pdf');
    await file.writeAsBytes(pdfBytes);
    return file;
  }

  Future<void> sharePdf(File pdfFile) async {
    await Share.shareXFiles([XFile(pdfFile.path)],
        text: 'My Ibadah Quest Legacy Scroll');
  }
}
