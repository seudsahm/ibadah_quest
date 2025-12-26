import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'quiz_service.g.dart';

class QuizQuestion {
  final String id;
  final String category;
  final String difficulty;
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final int xpReward;

  QuizQuestion({
    required this.id,
    required this.category,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.xpReward,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] as String,
      category: json['category'] as String,
      difficulty: json['difficulty'] as String,
      question: json['question'] as String,
      options: List<String>.from(json['options'] as List),
      correctAnswer: json['correct_answer'] as String,
      explanation: json['explanation'] as String,
      xpReward: json['xp_reward'] as int,
    );
  }
}

class QuizSession {
  final List<QuizQuestion> questions;
  int currentIndex;
  int correctAnswers;
  int totalXp;

  QuizSession({
    required this.questions,
    this.currentIndex = 0,
    this.correctAnswers = 0,
    this.totalXp = 0,
  });

  QuizQuestion? get currentQuestion =>
      currentIndex < questions.length ? questions[currentIndex] : null;
  bool get isComplete => currentIndex >= questions.length;
  int get totalQuestions => questions.length;
}

class QuizStats {
  final int totalQuizzesTaken;
  final int totalCorrect;
  final int totalXpEarned;
  final Map<String, int> categoryScores;

  QuizStats({
    required this.totalQuizzesTaken,
    required this.totalCorrect,
    required this.totalXpEarned,
    required this.categoryScores,
  });
}

@riverpod
class QuizService extends _$QuizService {
  static const String _statsKey = 'quiz_stats';

  @override
  FutureOr<List<QuizQuestion>> build() async {
    return _loadQuestions();
  }

  Future<List<QuizQuestion>> _loadQuestions() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/knowledge_quizzes.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => QuizQuestion.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  QuizSession startQuiz({String? category, int count = 5}) {
    final allQuestions = state.valueOrNull ?? [];

    List<QuizQuestion> filtered = allQuestions;
    if (category != null) {
      filtered = allQuestions.where((q) => q.category == category).toList();
    }

    // Shuffle and take 'count' questions
    final shuffled = List<QuizQuestion>.from(filtered)..shuffle(Random());
    final selected = shuffled.take(count).toList();

    return QuizSession(questions: selected);
  }

  bool checkAnswer(QuizSession session, String answer) {
    final current = session.currentQuestion;
    if (current == null) return false;

    final isCorrect = current.correctAnswer == answer;
    if (isCorrect) {
      session.correctAnswers++;
      session.totalXp += current.xpReward;
    }
    session.currentIndex++;

    return isCorrect;
  }

  Future<void> saveQuizResult(QuizSession session) async {
    final prefs = await SharedPreferences.getInstance();

    int totalTaken = prefs.getInt('${_statsKey}_taken') ?? 0;
    int totalCorrect = prefs.getInt('${_statsKey}_correct') ?? 0;
    int totalXp = prefs.getInt('${_statsKey}_xp') ?? 0;

    totalTaken++;
    totalCorrect += session.correctAnswers;
    totalXp += session.totalXp;

    await prefs.setInt('${_statsKey}_taken', totalTaken);
    await prefs.setInt('${_statsKey}_correct', totalCorrect);
    await prefs.setInt('${_statsKey}_xp', totalXp);
  }

  Future<QuizStats> getStats() async {
    final prefs = await SharedPreferences.getInstance();

    return QuizStats(
      totalQuizzesTaken: prefs.getInt('${_statsKey}_taken') ?? 0,
      totalCorrect: prefs.getInt('${_statsKey}_correct') ?? 0,
      totalXpEarned: prefs.getInt('${_statsKey}_xp') ?? 0,
      categoryScores: {},
    );
  }

  List<String> getCategories() {
    final questions = state.valueOrNull ?? [];
    return questions.map((q) => q.category).toSet().toList();
  }
}
