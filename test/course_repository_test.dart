import 'package:flutter_test/flutter_test.dart';
import 'package:programming_academy/data/course_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    CourseRepository.clearCache();
  });

  test('all indexed course assets load and have unique identifiers', () async {
    final courses = await CourseRepository.loadAll();

    expect(courses, isNotEmpty);
    expect(courses.map((course) => course.id).toSet().length, courses.length);

    for (final course in courses) {
      expect(course.name, isNotEmpty, reason: 'Course ${course.id} needs a name');
      expect(course.levels, isNotEmpty, reason: 'Course ${course.id} needs levels');

      final levelIds = course.levels.map((level) => level.id).toList();
      expect(levelIds.toSet().length, levelIds.length,
          reason: 'Course ${course.id} has duplicate level IDs');

      for (final level in course.levels) {
        expect(level.lessons, isNotEmpty,
            reason: 'Level ${level.id} in ${course.id} has no lessons');
        final lessonIds = level.lessons.map((lesson) => lesson.id).toList();
        expect(lessonIds.toSet().length, lessonIds.length,
            reason: 'Level ${level.id} has duplicate lesson IDs');

        for (final lesson in level.lessons) {
          expect(lesson.titleAr, isNotEmpty,
              reason: 'Lesson ${lesson.id} needs an Arabic title');
          expect(lesson.quiz.questions, isNotEmpty,
              reason: 'Lesson ${lesson.id} needs quiz questions');
          for (final question in lesson.quiz.questions) {
            expect(question.options, isNotEmpty,
                reason: 'Question ${question.id} needs options');
            expect(question.correctIndex, inInclusiveRange(0, question.options.length - 1),
                reason: 'Question ${question.id} has an invalid correctIndex');
          }
        }
      }
    }
  });
}
