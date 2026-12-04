import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:programming_academy/data/course_repository.dart';
import 'package:programming_academy/models/models.dart';

// Keep the catalogue count and curriculum coverage synchronized with the indexed JSON assets.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => CourseRepository.clearCache());

  test('parses both filename and object course index entries', () {
    expect(
      CourseRepository.parseCourseFiles({
        'courses': ['python.json', {'id': 'ai', 'file': 'ai.json'}],
      }),
      ['python.json', 'ai.json'],
    );
  });

  test('loads every available indexed curriculum', () async {
    final courses = await CourseRepository.loadAll();

    // The index lists all 68 curricula currently included in this branch.
    expect(courses, hasLength(68));
    expect(courses.map((course) => course.id).toSet(), hasLength(68));
  });

  test('structured catalogue provides complete metadata for all 68 curricula', () async {
    final raw = await rootBundle.loadString('assets/courses/index.json');
    final index = jsonDecode(raw) as Map<String, dynamic>;
    final entries = (index['courses'] as List).cast<Map<String, dynamic>>();

    expect(entries, hasLength(68));
    expect(entries.map((entry) => entry['id']).toSet(), hasLength(68));
    for (final entry in entries) {
      for (final key in ['id', 'name', 'nameAr', 'description', 'icon', 'file']) {
        expect(entry[key], isA<String>(), reason: '${entry['id']} is missing $key');
        expect((entry[key] as String).trim(), isNotEmpty);
      }
      expect(entry['colorValue'], isA<int>());
      final courseRaw = await rootBundle.loadString(
        'assets/courses/${entry['file']}',
      );
      final courseJson = jsonDecode(courseRaw) as Map<String, dynamic>;
      expect(entry['id'], courseJson['id'],
          reason: 'Catalogue ID must match ${entry['file']}');
    }
    expect(CourseRepository.parseCourseFiles(index), hasLength(68));
  });

  test('Flutter curriculum has six practical lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final flutter = courses.singleWhere((course) => course.id == 'flutter');

    expect(flutter.levels, hasLength(5));
    for (final level in flutter.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('JavaScript curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final javascript = courses.singleWhere((course) => course.id == 'javascript');

    expect(javascript.levels, hasLength(5));
    for (final level in javascript.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('Git and GitHub curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final github = courses.singleWhere((course) => course.id == 'github');

    expect(github.levels, hasLength(5));
    for (final level in github.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('Java curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final java = courses.singleWhere((course) => course.id == 'java');

    expect(java.levels, hasLength(5));
    for (final level in java.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('Dart curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final dartCourse = courses.singleWhere((course) => course.id == 'dart');

    expect(dartCourse.levels, hasLength(5));
    for (final level in dartCourse.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('C++ curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final cpp = courses.singleWhere((course) => course.id == 'cpp');

    expect(cpp.levels, hasLength(5));
    for (final level in cpp.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('AI curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final ai = courses.singleWhere((course) => course.id == 'ai');

    expect(ai.levels, hasLength(5));
    for (final level in ai.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('cybersecurity curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final security = courses.singleWhere((course) => course.id == 'cybersecurity');

    expect(security.levels, hasLength(5));
    for (final level in security.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('.NET curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final dotnet = courses.singleWhere((course) => course.id == 'dotnet');

    expect(dotnet.levels, hasLength(5));
    for (final level in dotnet.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('Angular curriculum has six detailed lessons in every level', () async {
    final courses = await CourseRepository.loadAll();
    final angular = courses.singleWhere((course) => course.id == 'angular');

    expect(angular.levels, hasLength(5));
    for (final level in angular.levels) {
      expect(level.lessons, hasLength(6), reason: level.id);
      for (final lesson in level.lessons) {
        expect(lesson.contentAr.trim().length, greaterThan(250),
            reason: '${level.id}/${lesson.id} needs detailed Arabic content');
        expect(lesson.codeExamples, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a practical example');
        expect(lesson.quiz.questions, isNotEmpty,
            reason: '${level.id}/${lesson.id} needs a lesson quiz');
      }
    }
  });

  test('exam level requirements reference levels in the same curriculum', () async {
    final courses = await CourseRepository.loadAll();

    for (final course in courses) {
      final levelIds = course.levels.map((level) => level.id).toSet();
      final examIds = course.exams.map((exam) => exam.id).toSet();

      for (final level in course.levels) {
        final requiredExamId = level.requiredExamId;
        if (requiredExamId != null && requiredExamId.isNotEmpty) {
          expect(
            examIds.contains(requiredExamId),
            isTrue,
            reason: 'Level ${level.id} references missing exam $requiredExamId',
          );
        }
      }

      for (final exam in course.exams) {
        expect(
          exam.passPercent,
          inInclusiveRange(1, 100),
          reason: 'Exam ${exam.id} has an invalid pass percentage',
        );
        expect(
          exam.requiredLevelIds.toSet(),
          hasLength(exam.requiredLevelIds.length),
          reason: 'Exam ${exam.id} repeats a required level',
        );
        for (final requiredLevelId in exam.requiredLevelIds) {
          expect(
            levelIds.contains(requiredLevelId),
            isTrue,
            reason: 'Exam ${exam.id} references missing level $requiredLevelId',
          );
        }
      }
    }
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


  test('includes all forty newly authored curricula', () async {
    final courses = await CourseRepository.loadAll();
    final byId = {for (final course in courses) course.id: course};

    for (final id in [
      'c_lang',
      'c_libs',
      'cpp_libs',
      'bash',
      'html_css',
      'computer_basics',
      'digital_literacy',
      'office_word',
      'office_excel',
      'office_powerpoint',
      'data_entry',
      'typing_skills',
      'dart_libs',
      'java_libs',
      'js_libs',
      'typescript_libs',
      'django',
      'go_libs',
      'kotlin_libs',
      'nodejs',
      'email_professional',
      'internet_skills',
      'pc_maintenance',
      'php_libs',
      'r_lang',
      'r_libs',
      'react',
      'react_native',
      'ruby',
      'ruby_libs',
      'rust',
      'rust_libs',
      'scala',
      'scala_libs',
      'solidity',
      'solidity_libs',
      'spring',
      'swift',
      'swift_libs',
      'vue',
    ]) {
      expect(byId.containsKey(id), isTrue, reason: 'Missing curriculum: $id');
      final course = byId[id]!;
      expect(course.levels, hasLength(5));
      expect(course.levels.expand((level) => level.lessons).length, greaterThanOrEqualTo(30));
      expect(course.exams, hasLength(4));
      expect(course.exams.every((exam) => exam.questions.length == 10), isTrue);
      expect(
        course.levels.expand((level) => level.lessons).every(
          (lesson) => lesson.quiz.questions.isNotEmpty,
        ),
        isTrue,
      );
    }
  });

  test('accounting 1 foundation lessons contain substantive Arabic instruction', () async {
    final courses = await CourseRepository.loadAll();
    final course = courses.singleWhere((item) => item.id == 'accounting_1');
    final foundationLessons = course.levels.first.lessons;

    // The first two foundation units have been rewritten with topic-specific
    // explanations, worked examples, practical steps and learner exercises.
    for (final lesson in foundationLessons.take(19)) {
      expect(
        lesson.contentAr.trim().length,
        greaterThan(500),
        reason: 'Lesson ${lesson.id} needs substantive Arabic lesson content',
      );
      expect(
        lesson.contentAr,
        isNot(contains('يركز هذا الدرس على')),
        reason: 'Lesson ${lesson.id} still contains generic template wording',
      );
    }
  });

  test('the seven practical curricula contain authored lesson bodies, not generic templates', () async {
    final courses = await CourseRepository.loadAll();
    const authoredCourseIds = {
      'accounting_1',
      'accounting_2',
      'cost_accounting',
      'office_excel',
      'office_powerpoint',
      'data_entry',
      'typing_skills',
    };
    final selected = courses.where((course) => authoredCourseIds.contains(course.id));
    expect(selected, hasLength(authoredCourseIds.length));

    for (final course in selected) {
      for (final lesson in course.levels.expand((level) => level.lessons)) {
        final body = lesson.contentAr.trim();
        expect(
          body.length,
          greaterThan(350),
          reason: '${course.id}/${lesson.id} needs a substantive lesson body',
        );
        expect(
          body,
          isNot(contains('يركز هذا الدرس على')),
          reason: '${course.id}/${lesson.id} still uses the old generic template',
        );
        expect(
          body,
          isNot(contains('ستتعلم الهدف من المهارة')),
          reason: '${course.id}/${lesson.id} still uses generic learning outcomes',
        );
      }
    }
  });

  test('all curricula have unique IDs and valid quiz answer data', () async {
    final courses = await CourseRepository.loadAll();
    final identifiers = <String>{};

    void registerId(String id, String kind) {
      expect(id.trim(), isNotEmpty, reason: '$kind has an empty ID');
      expect(
        identifiers.add(id),
        isTrue,
        reason: 'Duplicate $kind ID: $id',
      );
    }

    void validateQuestion(
      Question question,
      String context,
      Set<String> questionIds,
    ) {
      expect(question.id.trim(), isNotEmpty, reason: '$context has an empty ID');
      expect(
        questionIds.add(question.id),
        isTrue,
        reason: 'Duplicate question ID inside $context: ${question.id}',
      );
      expect(question.question.trim(), isNotEmpty,
          reason: '$context has an empty question');
      expect(question.questionAr.trim(), isNotEmpty,
          reason: '$context has an empty Arabic question');
      expect(question.options, isNotEmpty,
          reason: '$context has no answer options');
      expect(question.options.length, question.optionsAr.length,
          reason: '$context has mismatched Arabic options');
      expect(question.options.every((option) => option.trim().isNotEmpty), isTrue,
          reason: '$context has an empty answer option');
      expect(question.correctIndex, inInclusiveRange(0, question.options.length - 1),
          reason: '$context has an invalid correct answer index');
    }

    for (final course in courses) {
      registerId(course.id, 'course');
      for (var levelIndex = 0; levelIndex < course.levels.length; levelIndex++) {
        final level = course.levels[levelIndex];
        final requiredExamId = level.requiredExamId;
        if (requiredExamId == null || requiredExamId.isEmpty) continue;

        final matchingExams =
            course.exams.where((exam) => exam.id == requiredExamId).toList();
        expect(
          matchingExams,
          hasLength(1),
          reason: 'Level ${level.id} references a missing or duplicate exam',
        );
        for (final prerequisiteLevelId in matchingExams.single.requiredLevelIds) {
          final prerequisiteIndex = course.levels.indexWhere(
            (candidate) => candidate.id == prerequisiteLevelId,
          );
          expect(
            prerequisiteIndex,
            inInclusiveRange(0, levelIndex - 1),
            reason: 'Exam $requiredExamId requires a level it is supposed to unlock',
          );
        }
      }
      for (final level in course.levels) {
        registerId(level.id, 'level');
        for (final lesson in level.lessons) {
          registerId(lesson.id, 'lesson');
          registerId(lesson.quiz.id, 'lesson quiz');
          final lessonQuestionIds = <String>{};
          final lessonQuestionTexts = <String>{};
          for (final question in lesson.quiz.questions) {
            expect(
              lessonQuestionTexts.add(question.questionAr.trim()),
              isTrue,
              reason: 'Lesson ${lesson.id} has duplicate Arabic quiz questions',
            );
            validateQuestion(
              question,
              'Lesson ${lesson.id}',
              lessonQuestionIds,
            );
          }
        }
      }
      for (final exam in course.exams) {
        registerId(exam.id, 'exam');
        expect(exam.questions, isNotEmpty,
            reason: 'Exam ${exam.id} has no questions');
        final examQuestionIds = <String>{};
        final examQuestionTexts = <String>{};
        for (final question in exam.questions) {
          expect(
            examQuestionTexts.add(question.questionAr.trim()),
            isTrue,
            reason: 'Exam ${exam.id} has duplicate Arabic questions',
          );
          validateQuestion(question, 'Exam ${exam.id}', examQuestionIds);
        }
      }
    }
  });

  test('eleven additional legacy curricula contain five complete levels', () async {
    final courses = await CourseRepository.loadAll();
    const expandedIds = [
      'ai_tools', 'cloud_db', 'electronics', 'go', 'icdl', 'sql',
      'networking', 'linux', 'php', 'kotlin', 'windows', 'python_libs', 'typescript',
    ];

    for (final id in expandedIds) {
      final course = courses.singleWhere((item) => item.id == id);
      expect(course.levels, hasLength(5), reason: id);
      for (final level in course.levels) {
        expect(level.lessons, hasLength(6), reason: '$id/${level.id}');
        for (final lesson in level.lessons) {
          expect(lesson.contentAr.trim().length, greaterThan(250),
              reason: '$id/${lesson.id} needs detailed Arabic instruction');
          expect(lesson.codeExamples, isNotEmpty,
              reason: '$id/${lesson.id} needs a practical example');
          expect(lesson.quiz.questions, isNotEmpty,
              reason: '$id/${lesson.id} needs a lesson quiz');
        }
      }
    }
  });

  test('all 68 indexed curricula have five non-empty learning levels', () async {
    final courses = await CourseRepository.loadAll();
    expect(courses, hasLength(68));
    for (final course in courses) {
      expect(course.levels, hasLength(5), reason: course.id);
      for (final level in course.levels) {
        expect(level.lessons, isNotEmpty, reason: '${course.id}/${level.id}');
        for (final lesson in level.lessons) {
          expect(lesson.quiz.questions, isNotEmpty,
              reason: '${course.id}/${level.id}/${lesson.id}');
        }
      }
    }
  });
}
