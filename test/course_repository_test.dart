import 'package:flutter_test/flutter_test.dart';
import 'package:programming_academy/data/course_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => CourseRepository.clearCache());

  test('loads every available indexed curriculum', () async {
    final courses = await CourseRepository.loadAll();

    // The index lists only curriculum JSON files present in this branch.
    // Forty additional curricula are tracked in COURSE_CATALOG_PENDING.md
    // until their original source content is restored.
    expect(courses, hasLength(28));
    expect(courses.map((course) => course.id).toSet(), hasLength(28));
  });

  test('includes the three accounting curricula and Al-Ameen', () async {
    final courses = await CourseRepository.loadAll();
    final byId = {for (final course in courses) course.id: course};

    for (final id in [
      'accounting_1',
      'accounting_2',
      'cost_accounting',
      'alameen_software',
    ]) {
      expect(byId.containsKey(id), isTrue, reason: 'Missing curriculum: $id');
      final course = byId[id]!;
      expect(course.levels, hasLength(5));
      expect(course.levels.expand((level) => level.lessons), hasLength(50));
      expect(course.exams, hasLength(4));
      expect(course.exams.every((exam) => exam.questions.length == 10), isTrue);
    }

    for (final id in ['accounting_1', 'accounting_2', 'cost_accounting']) {
      final course = byId[id]!;
      expect(course.categoryAr, 'المحاسبة');
      expect(
        course.levels.expand((level) => level.lessons).every(
          (lesson) => lesson.quiz.questions.length == 3,
        ),
        isTrue,
      );
    }

    final alameen = byId['alameen_software']!;
    expect(alameen.categoryAr, 'برنامج الأمين');
    expect(
      alameen.levels.expand((level) => level.lessons).every(
        (lesson) => lesson.quiz.questions.length == 5,
      ),
      isTrue,
    );
  });
}
