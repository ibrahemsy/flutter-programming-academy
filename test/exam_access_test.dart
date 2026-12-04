import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/models/models.dart';
import 'package:programming_academy/screens/exam_screen.dart';
import 'package:programming_academy/screens/language_screen.dart';
import 'package:programming_academy/services/progress_service.dart';

const _question = Question(
  id: 'question_1',
  question: 'Choose the correct answer',
  questionAr: 'اختر الإجابة الصحيحة',
  options: ['Correct', 'Wrong'],
  optionsAr: ['صحيح', 'خطأ'],
  correctIndex: 0,
  explanation: '',
  explanationAr: '',
);

const _lesson = Lesson(
  id: 'lesson_1',
  title: 'Lesson 1',
  titleAr: 'الدرس الأول',
  content: '',
  contentAr: 'شرح الدرس',
  codeExamples: [],
  quiz: Quiz(
    id: 'lesson_quiz_1',
    title: 'اختبار الدرس',
    questions: [_question],
  ),
);

const _level = Level(
  id: 'level_1',
  name: 'Level 1',
  nameAr: 'المستوى الأول',
  description: '',
  order: 0,
  lessons: [_lesson],
);

const _exam = Exam(
  id: 'exam_1',
  title: 'Test exam',
  titleAr: 'اختبار تجريبي',
  type: 'cumulative',
  questions: [_question],
  passPercent: 60,
  requiredLevelIds: ['level_1'],
);

const _language = ProgrammingLanguage(
  id: 'test_course',
  name: 'Test course',
  nameAr: 'منهج تجريبي',
  description: '',
  icon: '📘',
  colorValue: 0xFF336699,
  levels: [_level],
  exams: [_exam],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('keeps a cumulative exam locked until required lessons finish',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ExamCard(
            exam: _exam,
            language: _language,
            color: Color(0xFF336699),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
    await tester.tap(find.text('اختبار تجريبي'));
    await tester.pumpAndSettle();

    expect(find.byType(ExamScreen), findsNothing);
  });

  testWidgets('opens the cumulative exam after all required lessons finish',
      (tester) async {
    await ProgressService.markCompleted('lesson_1');

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ExamCard(
            exam: _exam,
            language: _language,
            color: Color(0xFF336699),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.lock_outline_rounded), findsNothing);
    await tester.tap(find.text('اختبار تجريبي'));
    await tester.pumpAndSettle();

    expect(find.byType(ExamScreen), findsOneWidget);
  });

  testWidgets('rechecks exam access after completing required lessons',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ExamCard(
            exam: _exam,
            language: _language,
            color: Color(0xFF336699),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);

    await ProgressService.markCompleted('lesson_1');
    await tester.tap(find.text('اختبار تجريبي'));
    await tester.pumpAndSettle();

    expect(find.byType(ExamScreen), findsOneWidget);
  });
}
