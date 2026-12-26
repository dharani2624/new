import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class QuizResult {
  final String difficulty;
  final int score;
  final int total;
  final int incorrect;
  final String dateIso;

  const QuizResult({
    required this.difficulty,
    required this.score,
    required this.total,
    required this.incorrect,
    required this.dateIso,
  });

  Map<String, dynamic> toJson() => {
        'difficulty': difficulty,
        'score': score,
        'total': total,
        'incorrect': incorrect,
        'dateIso': dateIso,
      };

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
        difficulty: json['difficulty'] as String? ?? 'Easy',
        score: json['score'] as int? ?? 0,
        total: json['total'] as int? ?? 0,
        incorrect: json['incorrect'] as int? ?? 0,
        dateIso: json['dateIso'] as String? ?? '',
      );
}

class QuizResultService {
  static const _storageKey = 'urbania_quiz_results';

  Future<List<QuizResult>> getResults() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? const [];
    final results = <QuizResult>[];
    for (final item in raw) {
      try {
        results.add(
          QuizResult.fromJson(jsonDecode(item) as Map<String, dynamic>),
        );
      } catch (_) {}
    }
    return results;
  }

  Future<void> saveResult(QuizResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_storageKey) ?? const [];
    final updated = [jsonEncode(result.toJson()), ...existing].take(20).toList();
    await prefs.setStringList(_storageKey, updated);
  }

  Future<void> clearResults() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
