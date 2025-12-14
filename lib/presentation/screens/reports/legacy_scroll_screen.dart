import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/reports/pdf_generator_service.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class LegacyScrollScreen extends ConsumerWidget {
  const LegacyScrollScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(reportDataProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Legacy Scroll'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/ramadan_bg.png'), // Reuse BG
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: reportAsync.when(
              data: (data) => _buildScroll(context, data),
              loading: () =>
                  const CircularProgressIndicator(color: Colors.amber),
              error: (err, stack) => GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child:
                      Text('Error loading scroll: $err', style: AppStyles.body),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScroll(BuildContext context, ReportData data) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: const Color(0xFFF4E4BC), // Parchment color
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
              color: Colors.black45, blurRadius: 20, offset: Offset(0, 10)),
        ],
        border:
            Border.all(color: const Color(0xFF8D6E63), width: 8), // Wood border
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Scroll Header
          Container(
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFF5D4037),
              borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Icon(Icons.history_edu,
                    size: 64, color: Color(0xFF5D4037)),
                const SizedBox(height: 16),
                Text(
                  'Record of Deeds',
                  style: AppStyles.h1.copyWith(
                      color: const Color(0xFF3E2723),
                      fontSize: 28,
                      fontFamily: 'Serif'),
                ),
                const Divider(color: Color(0xFF8D6E63), thickness: 2),
                const SizedBox(height: 24),
                _buildStatRow('Name', data.userName),
                _buildStatRow('Rank', data.rank),
                _buildStatRow('Total XP', '${data.totalXp}'),
                _buildStatRow('Quests Done', '${data.questsCompleted}'),
                const SizedBox(height: 32),
                const Divider(color: Color(0xFF8D6E63), thickness: 2),
                const SizedBox(height: 8),
                Text(
                  'May your efforts be accepted.',
                  style: AppStyles.caption.copyWith(
                      color: const Color(0xFF5D4037),
                      fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),

          // Scroll Footer
          Container(
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFF5D4037),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(4)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF5D4037),
                  fontWeight: FontWeight.bold)),
          Text(value,
              style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF3E2723),
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
