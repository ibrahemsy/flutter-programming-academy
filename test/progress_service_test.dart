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
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((key) => key.startsWith('quiz_scores:')), isEmpty);
  });
}
