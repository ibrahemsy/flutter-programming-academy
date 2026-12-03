import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _completedKey = 'completed_lessons';
  static const _scoresKey = 'quiz_scores';
  static const _examsKey = 'passed_exams';

  static Future<void> markCompleted(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedKey) ?? [];
    if (!list.contains(lessonId)) {
      list.add(lessonId);
      await prefs.setStringList(_completedKey, list);
    }
  }

  static Future<bool> isCompleted(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? []).contains(lessonId);
  }

  static Future<Set<String>> getCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? []).toSet();
  }

  static Future<void> saveScore(String lessonId, double score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_scoresKey:$lessonId', score);
  }

  /// Returns the most recently saved score for a lesson, or null if absent.
  static Future<double?> getScore(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('$_scoresKey:$lessonId');
  }

  static Future<void> markExamPassed(String examId, double score) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_examsKey) ?? [];
    if (!list.contains(examId)) {
      list.add(examId);
      await prefs.setStringList(_examsKey, list);
    }
    await prefs.setDouble('$_scoresKey:exam:$examId', score);
  }

  static Future<double?> getExamScore(String examId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('$_scoresKey:exam:$examId');
  }

  static Future<bool> isExamPassed(String examId) async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_examsKey) ?? []).contains(examId);
  }

  static Future<Set<String>> getPassedExams() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_examsKey) ?? []).toSet();
  }

  static Future<bool> isLevelUnlocked(String? requiredExamId) async {
    if (requiredExamId == null || requiredExamId.isEmpty) return true;
    return isExamPassed(requiredExamId);
  }

  static Future<double> getLanguageProgress(List<String> allLessonIds) async {
    if (allLessonIds.isEmpty) return 0.0;
    final completed = await getCompletedLessons();
    return allLessonIds.where((id) => completed.contains(id)).length /
        allLessonIds.length;
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_completedKey);
    await prefs.remove(_examsKey);
    for (final key in prefs.getKeys().where(
      (key) => key.startsWith('$_scoresKey:'),
    )) {
      await prefs.remove(key);
    }
  }
}
