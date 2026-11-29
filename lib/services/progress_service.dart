import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _completedKey = 'completed_lessons';
  static const _scoresKey = 'quiz_scores';

  /// Mark a lesson as completed
  static Future<void> markCompleted(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey) ?? [];
    if (!list.contains(lessonId)) {
      list.add(lessonId);
      await prefs.setStringList(_completedKey, list);
    }
  }

  /// Check if a lesson is completed
  static Future<bool> isCompleted(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey) ?? [];
    return list.contains(lessonId);
  }

  /// Get all completed lesson IDs
  static Future<Set<String>> getCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey) ?? [];
    return list.toSet();
  }

  /// Save quiz score for a lesson (0.0 - 1.0)
  static Future<void> saveScore(String lessonId, double score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_scoresKey:$lessonId', score);
  }

  /// Get quiz score for a lesson
  static Future<double?> getScore(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('$_scoresKey:$lessonId');
  }

  /// Get progress percentage for a language (0.0 - 1.0)
  static Future<double> getLanguageProgress(
    String languageId,
    List<String> allLessonIds,
  ) async {
    if (allLessonIds.isEmpty) return 0.0;
    final completed = await getCompletedLessons();
    final done = allLessonIds.where((id) => completed.contains(id)).length;
    return done / allLessonIds.length;
  }

  /// Clear all progress
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_completedKey);
    final keys = prefs.getKeys().where((k) => k.startsWith('$_scoresKey:'));
    for (final k in keys) {
      await prefs.remove(k);
    }
  }
}
