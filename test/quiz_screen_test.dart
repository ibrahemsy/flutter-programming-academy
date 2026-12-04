import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/models/models.dart';
import 'package:programming_academy/screens/quiz_screen.dart';
import 'package:programming_academy/services/progress_service.dart';

const _questions = [
  Question(
    id: 'quiz_q1',
    question: 'Question one',
    questionAr: 'السؤال الأول',
    options: ['Correct', 'Wrong'],
    optionsAr: ['صحيح', 'خطأ'],
    correctIndex: 0,
    explanation: '',
    explanationAr: 'شرح السؤال الأول',
  ),
  Question(
    id: 'quiz_q2',
    question: 'Question two',
    questionAr: 'السؤال الثاني',
    options: ['Correct', 'Wrong'],
    optionsAr: ['صحيح', 'خطأ'],
    correctIndex: 0,
    explanation: '',
    explanationAr: 'شرح السؤال الثاني',
  ),
];

const _lesson = Lesson(
  id: 'quiz_test_lesson',
  title: 'Test lesson',
  titleAr: 'درس الاختبار',
  content: '',
  contentAr: 'محتوى تجريبي',
  codeExamples: [],
  quiz: Quiz(
    id: 'quiz_test',
    title: 'اختبار تجريبي',
    questions: _questions,
  ),
);

const _language = ProgrammingLanguage(
  id: 'quiz_test_course',
  name: 'Test course',
  nameAr: 'منهج الاختبار',
  description: '',
  icon: '📘',
  colorValue: 0xFF336699,
  levels: [],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('does not complete a lesson when the learner fails the quiz',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: QuizScreen(language: _language, lesson: _lesson),
      ),
    );

    await tester.tap(find.text('خطأ').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('السؤال التالي'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('خطأ').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('عرض النتيجة'));
    await tester.pumpAndSettle();

    expect(find.text('حاول مرة أخرى'), findsOneWidget);
    expect(await ProgressService.isCompleted(_lesson.id), isFalse);
    expect(await ProgressService.getScore(_lesson.id), 0.0);
  });

  testWidgets('marks a lesson complete after a passing quiz score',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: QuizScreen(language: _language, lesson: _lesson),
      ),
    );

    await tester.tap(find.text('صحيح').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('السؤال التالي'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('صحيح').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('عرض النتيجة'));
    await tester.pumpAndSettle();

    expect(find.text('أحسنت!'), findsOneWidget);
    expect(await ProgressService.isCompleted(_lesson.id), isTrue);
    expect(await ProgressService.getScore(_lesson.id), 1.0);
  });
}
