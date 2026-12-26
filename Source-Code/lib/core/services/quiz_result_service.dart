import '../database/app_database.dart';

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

  Map<String, dynamic> toMap() => {
        'difficulty': difficulty,
        'score': score,
        'total': total,
        'incorrect': incorrect,
        'date_iso': dateIso,
      };

  factory QuizResult.fromMap(Map<String, dynamic> map) => QuizResult(
        difficulty: map['difficulty'] as String? ?? 'Easy',
        score: map['score'] as int? ?? 0,
        total: map['total'] as int? ?? 0,
        incorrect: map['incorrect'] as int? ?? 0,
        dateIso: map['date_iso'] as String? ?? '',
      );
}

class QuizResultService {
  final AppDatabase _db = AppDatabase.instance;

  Future<List<QuizResult>> getResults() async {
    final rows = await _db.getQuizResults(limit: 20);
    return rows.map(QuizResult.fromMap).toList();
  }

  Future<void> saveResult(QuizResult result) async {
    await _db.insertQuizResult(result.toMap());
  }

  Future<void> clearResults() async {
    await _db.deleteAllQuizResults();
  }
}
