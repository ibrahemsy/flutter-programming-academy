import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/services/progress_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('records lesson completion without duplicates', () async {
    await ProgressService.markCompleted('lesson_1');
    await ProgressService.markCompleted('lesson_1');

    expect(await ProgressService.getCompletedLessons(), {'lesson_1'});
    expect(await ProgressService.isCompleted('lesson_1'), isTrue);
  });

  test('clears lesson completion, exam completion, and saved scores', () async {
    await ProgressService.markCompleted('lesson_1');
    await ProgressService.markExamPassed('exam_1', 0.8);
    await ProgressService.saveScore('lesson_1', 0.9);

    await ProgressService.clearAll();

    expect(await ProgressService.getCompletedLessons(), isEmpty);
    expect(await ProgressService.getPassedExams(), isEmpty);
    expect(await ProgressService.getScore('lesson_1'), isNull);
    expect(await ProgressService.getExamScore('exam_1'), isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((key) => key.startsWith('quiz_scores:')), isEmpty);
  });

  test('keeps the latest lesson quiz score and exposes it through the service', () async {
    await ProgressService.saveScore('lesson_2', 0.4);
    await ProgressService.saveScore('lesson_2', 0.8);

    expect(await ProgressService.getScore('lesson_2'), 0.8);
  });

  test('returns null when a lesson or exam has no saved score', () async {
    expect(await ProgressService.getScore('missing_lesson'), isNull);
    expect(await ProgressService.getExamScore('missing_exam'), isNull);
  });

  test('calculates language progress from completed lessons only', () async {
    await ProgressService.markCompleted('lesson_1');
    await ProgressService.markCompleted('lesson_3');

    expect(
      await ProgressService.getLanguageProgress(
        ['lesson_1', 'lesson_2', 'lesson_3', 'lesson_4'],
      ),
      0.5,
    );
  });

  test('returns zero progress when a course has no lessons', () async {
    expect(await ProgressService.getLanguageProgress([]), 0.0);
  });

  test('updates the saved exam score when the exam is passed again', () async {
    await ProgressService.markExamPassed('exam_1', 0.7);
    await ProgressService.markExamPassed('exam_1', 1.0);

    expect(await ProgressService.getPassedExams(), {'exam_1'});
    expect(await ProgressService.getExamScore('exam_1'), 1.0);
  });

  test('unlocks a level only after its required exam is passed', () async {
    expect(await ProgressService.isLevelUnlocked('exam_2'), isFalse);
    expect(await ProgressService.isLevelUnlocked(null), isTrue);

    await ProgressService.markExamPassed('exam_2', 0.7);

    expect(await ProgressService.isLevelUnlocked('exam_2'), isTrue);
    expect(await ProgressService.isExamPassed('exam_2'), isTrue);
    expect(await ProgressService.getExamScore('exam_2'), 0.7);
  });

  test('does not unlock a level when a different exam is passed', () async {
    await ProgressService.markExamPassed('exam_1', 0.9);

    expect(await ProgressService.isLevelUnlocked('exam_2'), isFalse);
  });
}
