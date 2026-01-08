import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/learning/logic/quiz_service.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

/// Quiz Screen - Redesigned to match Siraat/Mihrab theme
/// Phase 7: F28 Knowledge Quizzes, F29 Thematic Quiz Arena
class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  QuizSession? _session;
  String? _selectedAnswer;
  bool? _lastAnswerCorrect;

  @override
  Widget build(BuildContext context) {
    final questionsAsync = ref.watch(quizServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Dark slate
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        title: Text(
          "Knowledge Quiz",
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: questionsAsync.when(
        data: (questions) {
          if (_session == null) {
            return _buildStartScreen();
          } else if (_session!.isComplete) {
            return _buildResultScreen();
          } else {
            return _buildQuizScreen();
          }
        },
        loading: () => Center(
          child: CircularProgressIndicator(color: NoorPalette.divineGold),
        ),
        error: (err, _) => Center(
          child: Text(
            "Error: $err",
            style: GoogleFonts.outfit(color: Colors.red),
          ),
        ),
      ),
    );
  }

  Widget _buildStartScreen() {
    final categories = ref.read(quizServiceProvider.notifier).getCategories();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 40),
          // Hero Icon
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  NoorPalette.emeraldInk.withOpacity(0.3),
                  NoorPalette.divineGold.withOpacity(0.1),
                ],
              ),
            ),
            child: Icon(
              Icons.quiz_rounded,
              size: 60,
              color: NoorPalette.divineGold,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Test Your Knowledge",
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Answer questions and earn XP & coins!",
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Category Selection
          Text(
            "Select Category",
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _buildCategoryChip("All Topics", null, Icons.all_inclusive),
              ...categories.map((cat) => _buildCategoryChip(
                  _formatCategory(cat), cat, _getCategoryIcon(cat))),
            ],
          ),
          const SizedBox(height: 40),

          // Start Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                final session =
                    ref.read(quizServiceProvider.notifier).startQuiz(count: 5);
                setState(() => _session = session);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                "START QUIZ",
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatCategory(String cat) {
    return cat.substring(0, 1).toUpperCase() + cat.substring(1);
  }

  IconData _getCategoryIcon(String cat) {
    switch (cat.toLowerCase()) {
      case 'quran':
        return Icons.menu_book_rounded;
      case 'hadith':
        return Icons.auto_stories_rounded;
      case 'fiqh':
        return Icons.gavel_rounded;
      case 'dua':
        return Icons.favorite_rounded;
      case 'seerah':
        return Icons.history_edu_rounded;
      default:
        return Icons.lightbulb_rounded;
    }
  }

  Widget _buildCategoryChip(String label, String? category, IconData icon) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        final session = ref
            .read(quizServiceProvider.notifier)
            .startQuiz(category: category, count: 5);
        setState(() => _session = session);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: NoorPalette.divineGold, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizScreen() {
    final session = _session!;
    final question = session.currentQuestion!;
    final progress = (session.currentIndex + 1) / session.totalQuestions;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Progress Header
          Row(
            children: [
              Text(
                "Question ${session.currentIndex + 1}/${session.totalQuestions}",
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color:
                      _getDifficultyColor(question.difficulty).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  question.difficulty.toUpperCase(),
                  style: GoogleFonts.outfit(
                    color: _getDifficultyColor(question.difficulty),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withOpacity(0.1),
              color: NoorPalette.emeraldInk,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 28),

          // Question Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: NoorPalette.divineGold.withOpacity(0.2),
              ),
            ),
            child: Column(
              children: [
                Text(
                  question.question,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: NoorPalette.emeraldInk.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    question.category.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: NoorPalette.emeraldInk,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Answer Options
          ...question.options.map((option) {
            Color bgColor = const Color(0xFF1E293B);
            Color borderColor = Colors.transparent;
            IconData? trailingIcon;

            if (_lastAnswerCorrect != null) {
              if (option == question.correctAnswer) {
                bgColor = NoorPalette.emeraldInk.withOpacity(0.2);
                borderColor = NoorPalette.emeraldInk;
                trailingIcon = Icons.check_circle;
              } else if (option == _selectedAnswer && !_lastAnswerCorrect!) {
                bgColor = Colors.red.withOpacity(0.2);
                borderColor = Colors.red;
                trailingIcon = Icons.cancel;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: _lastAnswerCorrect == null
                    ? () => _submitAnswer(option)
                    : null,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          option,
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (trailingIcon != null)
                        Icon(
                          trailingIcon,
                          color: option == question.correctAnswer
                              ? NoorPalette.emeraldInk
                              : Colors.red,
                          size: 22,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),

          // Explanation & Next Button
          if (_lastAnswerCorrect != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: NoorPalette.divineGold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb,
                          color: NoorPalette.divineGold, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        "Explanation",
                        style: GoogleFonts.outfit(
                          color: NoorPalette.divineGold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    question.explanation,
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: NoorPalette.emeraldInk,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  session.currentIndex + 1 >= session.totalQuestions
                      ? "See Results"
                      : "Next Question",
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return NoorPalette.emeraldInk;
      case 'medium':
        return NoorPalette.divineGold;
      case 'hard':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  void _submitAnswer(String answer) {
    HapticFeedback.mediumImpact();
    final isCorrect =
        ref.read(quizServiceProvider.notifier).checkAnswer(_session!, answer);
    setState(() {
      _selectedAnswer = answer;
      _lastAnswerCorrect = isCorrect;
    });
  }

  void _nextQuestion() {
    setState(() {
      _selectedAnswer = null;
      _lastAnswerCorrect = null;
    });
  }

  Widget _buildResultScreen() {
    final session = _session!;
    final percentage =
        (session.correctAnswers / session.totalQuestions * 100).round();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 40),
          // Result Icon
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: percentage >= 80
                  ? NoorPalette.divineGold.withOpacity(0.2)
                  : percentage >= 50
                      ? NoorPalette.emeraldInk.withOpacity(0.2)
                      : Colors.red.withOpacity(0.2),
            ),
            child: Icon(
              percentage >= 80
                  ? Icons.emoji_events_rounded
                  : (percentage >= 50
                      ? Icons.star_rounded
                      : Icons.replay_rounded),
              size: 70,
              color: percentage >= 80
                  ? NoorPalette.divineGold
                  : (percentage >= 50 ? NoorPalette.emeraldInk : Colors.red),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            percentage >= 80
                ? "Excellent!"
                : (percentage >= 50 ? "Good Job!" : "Keep Learning!"),
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          // Score Card
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  "${session.correctAnswers}/${session.totalQuestions}",
                  style: GoogleFonts.outfit(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Correct Answers",
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: Colors.white54,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        NoorPalette.divineGold.withOpacity(0.3),
                        NoorPalette.emeraldInk.withOpacity(0.3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    "+${session.totalXp} XP Earned",
                    style: GoogleFonts.outfit(
                      color: NoorPalette.divineGold,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Finish Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                await ref
                    .read(quizServiceProvider.notifier)
                    .saveQuizResult(session);

                if (session.totalXp > 0) {
                  final activeUser = ref.read(familyServiceProvider).value;
                  if (activeUser != null) {
                    final db = await ref.read(localDbProvider.future);
                    await db.writeTxn(() async {
                      activeUser.xp += session.totalXp;
                      await db.userEntitys.put(activeUser);
                    });
                  }
                }
                setState(() => _session = null);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.emeraldInk,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                "FINISH",
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              final newSession =
                  ref.read(quizServiceProvider.notifier).startQuiz(count: 5);
              setState(() {
                _session = newSession;
                _selectedAnswer = null;
                _lastAnswerCorrect = null;
              });
            },
            child: Text(
              "Try Again",
              style: GoogleFonts.outfit(
                color: NoorPalette.divineGold,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
