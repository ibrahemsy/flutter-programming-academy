import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/models/models.dart';
import 'package:programming_academy/screens/exam_screen.dart';
import 'package:programming_academy/services/progress_service.dart';

ProgrammingLanguage _language() => const ProgrammingLanguage(
      id: 'test_course',
      name: 'Test course',
      nameAr: 'منهج تجريبي',
      description: 'Test',
      icon: '📘',
      colorValue: 0xFF336699,
      levels: [],
    );

Question _question() => const Question(
      id: 'question_1',
      question: 'Choose the correct answer',
      questionAr: 'اختر الإجابة الصحيحة',
      options: ['Correct', 'Wrong'],
      optionsAr: ['إجابة صحيحة', 'إجابة خاطئة'],
      correctIndex: 0,
      explanation: '',
      explanationAr: '',
    );

Exam _exam({List<Question>? questions}) => Exam(
      id: 'exam_test',
      title: 'Test exam',
      titleAr: 'اختبار تجريبي',
      type: 'final',
      questions: questions ?? [_question()],
      passPercent: 60,
    );


Question _thresholdQuestion(String id, String arabicTitle) => Question(
      id: id,
      question: 'Choose the correct answer',
      questionAr: arabicTitle,
      options: const ['Correct', 'Wrong'],
      optionsAr: const ['إجابة صحيحة', 'إجابة خاطئة'],
      correctIndex: 0,
      explanation: '',
      explanationAr: '',
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('saves a passed exam before showing the result', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ExamScreen(language: _language(), exam: _exam())),
    );

    await tester.tap(find.text('إجابة صحيحة'));
    await tester.pump();
    await tester.tap(find.text('إنهاء الاختبار'));
    await tester.pumpAndSettle();

    expect(find.text('نجحت! يمكنك المتابعة'), findsOneWidget);
    expect(await ProgressService.isExamPassed('exam_test'), isTrue);
    expect(await ProgressService.getExamScore('exam_test'), 1.0);
  });

  testWidgets('does not mark a failed attempt and allows a retry', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ExamScreen(language: _language(), exam: _exam())),
    );

    await tester.tap(find.text('إجابة خاطئة'));
    await tester.pump();
    expect(find.text('إجابة غير صحيحة'), findsOneWidget);
    await tester.tap(find.text('إنهاء الاختبار'));
    await tester.pumpAndSettle();

    expect(find.text('لم تنجح — أعد المحاولة'), findsOneWidget);
    expect(await ProgressService.isExamPassed('exam_test'), isFalse);

    await tester.tap(find.text('إعادة المحاولة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إجابة صحيحة'));
    await tester.pump();
    await tester.tap(find.text('إنهاء الاختبار'));
    await tester.pumpAndSettle();

    expect(find.text('نجحت! يمكنك المتابعة'), findsOneWidget);
    expect(await ProgressService.isExamPassed('exam_test'), isTrue);
  });

  testWidgets('shows a safe message for an exam without questions', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ExamScreen(
          language: _language(),
          exam: _exam(questions: const []),
        ),
      ),
    );

    expect(
      find.text('لا توجد أسئلة متاحة لهذا الاختبار حالياً.'),
      findsOneWidget,
    );
  });

  testWidgets('does not pass an exam when rounding reaches the threshold', (tester) async {
    final exam = Exam(
      id: 'exam_rounding_boundary',
      title: 'Rounding boundary',
      titleAr: 'اختبار حد التقريب',
      type: 'final',
      passPercent: 67,
      questions: [
        _thresholdQuestion('round_q1', 'السؤال الأول'),
        _thresholdQuestion('round_q2', 'السؤال الثاني'),
        _thresholdQuestion('round_q3', 'السؤال الثالث'),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(home: ExamScreen(language: _language(), exam: exam)),
    );

    await tester.tap(find.text('إجابة صحيحة').first);
    await tester.pump();
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('إجابة صحيحة').first);
    await tester.pump();
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('إجابة خاطئة').first);
    await tester.pump();
    await tester.tap(find.text('إنهاء الاختبار'));
    await tester.pumpAndSettle();

    // 2/3 = 66.67%; it displays as 67%, but does not meet a true 67% threshold.
    expect(find.text('2 / 3  (67%)'), findsOneWidget);
    expect(find.text('لم تنجح — أعد المحاولة'), findsOneWidget);
    expect(await ProgressService.isExamPassed(exam.id), isFalse);
    expect(await ProgressService.getExamScore(exam.id), isNull);
  });

}
