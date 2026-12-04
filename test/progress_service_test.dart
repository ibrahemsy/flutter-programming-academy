import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/services/progress_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('clearAll removes completed lessons, passed exams, and all saved scores',
      () async {
    final prefs = await SharedPreferences.getInstance();
    await ProgressService.markCompleted('lesson-1');
    await ProgressService.markExamPassed('exam-1', 92);
    await ProgressService.saveScore('lesson-1', 85);

    expect(await ProgressService.isCompleted('lesson-1'), isTrue);
    expect(await ProgressService.isExamPassed('exam-1'), isTrue);
    expect(prefs.getDouble('quiz_scores:lesson-1'), 85);
    expect(prefs.getDouble('quiz_scores:exam:exam-1'), 92);

    await ProgressService.clearAll();

    expect(await ProgressService.getCompletedLessons(), isEmpty);
    expect(await ProgressService.getPassedExams(), isEmpty);
    expect(prefs.getDouble('quiz_scores:lesson-1'), isNull);
    expect(prefs.getDouble('quiz_scores:exam:exam-1'), isNull);
  });

  test('language progress is calculated from completed lesson IDs', () async {
    await ProgressService.markCompleted('lesson-1');
    await ProgressService.markCompleted('lesson-2');

    expect(
      await ProgressService.getLanguageProgress(
        ['lesson-1', 'lesson-2', 'lesson-3', 'lesson-4'],
      ),
      0.5,
    );
    expect(await ProgressService.getLanguageProgress([]), 0);
  });
}
