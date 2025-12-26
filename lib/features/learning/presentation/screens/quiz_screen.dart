import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';
import 'package:ibadah_quest/features/learning/logic/quiz_service.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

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
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Knowledge Quiz", style: AppStyles.h2),
        centerTitle: true,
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
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }

  Widget _buildStartScreen() {
    final categories = ref.read(quizServiceProvider.notifier).getCategories();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.amber.withOpacity(0.2),
            ),
            child: const Icon(Icons.quiz, size: 60, color: Colors.amber),
          ),
          const SizedBox(height: 24),
          const Text("Test Your Knowledge", style: AppStyles.h1),
          const SizedBox(height: 8),
          const Text(
            "Answer quiz questions and earn XP!",
            style: AppStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Category Selection
          const Text("Select Category", style: AppStyles.h3),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildCategoryChip("All", null),
              ...categories
                  .map((cat) => _buildCategoryChip(cat.toUpperCase(), cat)),
            ],
          ),
          const SizedBox(height: 32),

          // Start Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final session =
                    ref.read(quizServiceProvider.notifier).startQuiz(count: 5);
                setState(() => _session = session);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                "START QUIZ",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, String? category) {
    return GestureDetector(
      onTap: () {
        final session = ref
            .read(quizServiceProvider.notifier)
            .startQuiz(category: category, count: 5);
        setState(() => _session = session);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24),
        ),
        child:
            Text(label, style: AppStyles.caption.copyWith(color: Colors.white)),
      ),
    );
  }

  Widget _buildQuizScreen() {
    final session = _session!;
    final question = session.currentQuestion!;
    final progress = (session.currentIndex + 1) / session.totalQuestions;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Progress
          Row(
            children: [
              Text(
                "Question ${session.currentIndex + 1}/${session.totalQuestions}",
                style: AppStyles.caption,
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  question.difficulty.toUpperCase(),
                  style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white24,
              color: Colors.amber,
            ),
          ),
          const SizedBox(height: 24),

          // Question
          GlassCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  question.question,
                  style: AppStyles.h2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    question.category.toUpperCase(),
                    style: const TextStyle(color: Colors.purple, fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Options
          ...question.options.map((option) {
            Color bgColor = Colors.white10;
            Color borderColor = Colors.white24;

            if (_lastAnswerCorrect != null) {
              if (option == question.correctAnswer) {
                bgColor = Colors.greenAccent.withOpacity(0.3);
                borderColor = Colors.greenAccent;
              } else if (option == _selectedAnswer && !_lastAnswerCorrect!) {
                bgColor = Colors.redAccent.withOpacity(0.3);
                borderColor = Colors.redAccent;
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
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor),
                  ),
                  child: Text(option,
                      style: AppStyles.body, textAlign: TextAlign.center),
                ),
              ),
            );
          }),

          // Explanation
          if (_lastAnswerCorrect != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Explanation",
                      style: TextStyle(
                          color: Colors.blue, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(question.explanation, style: AppStyles.caption),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  session.currentIndex + 1 >= session.totalQuestions
                      ? "See Results"
                      : "Next Question",
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _submitAnswer(String answer) {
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
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(
            percentage >= 80
                ? Icons.emoji_events
                : (percentage >= 50 ? Icons.star : Icons.refresh),
            size: 80,
            color: percentage >= 80
                ? Colors.amber
                : (percentage >= 50 ? Colors.blue : Colors.white54),
          ),
          const SizedBox(height: 24),
          Text(
            percentage >= 80
                ? "Excellent!"
                : (percentage >= 50 ? "Good Job!" : "Keep Learning!"),
            style: AppStyles.h1,
          ),
          const SizedBox(height: 16),
          GlassCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  "${session.correctAnswers}/${session.totalQuestions}",
                  style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const Text("Correct Answers", style: AppStyles.caption),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "+${session.totalXp} XP Earned",
                    style: const TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                // Save stats
                await ref
                    .read(quizServiceProvider.notifier)
                    .saveQuizResult(session);

                // Award XP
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
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                "FINISH",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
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
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }
}
