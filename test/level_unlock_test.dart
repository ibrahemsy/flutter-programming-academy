import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:programming_academy/models/models.dart';
import 'package:programming_academy/screens/language_screen.dart';
import 'package:programming_academy/services/progress_service.dart';

const _language = ProgrammingLanguage(
  id: 'test_course',
  name: 'Test course',
  nameAr: 'منهج تجريبي',
  description: 'منهج للاختبار',
  icon: '📘',
  colorValue: 0xFF336699,
  levels: [],
);

const _lockedLevel = Level(
  id: 'level_2',
  name: 'Level 2',
  nameAr: 'المستوى الثاني',
  description: 'يتطلب اجتياز الاختبار الأول',
  order: 1,
  lessons: [],
  requiredExamId: 'exam_1',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('keeps a level locked until its prerequisite exam is passed',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LevelCard(
            level: _lockedLevel,
            language: _language,
            color: Color(0xFF336699),
            index: 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
    await tester.tap(find.text('المستوى الثاني'));
    await tester.pumpAndSettle();

    expect(find.text('منهج تجريبي - المستوى الثاني'), findsNothing);
  });

  testWidgets('rechecks a previously locked level after passing its exam',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LevelCard(
            level: _lockedLevel,
            language: _language,
            color: Color(0xFF336699),
            index: 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);

    await ProgressService.markExamPassed('exam_1', 0.8);
    await tester.tap(find.text('المستوى الثاني'));
    await tester.pumpAndSettle();

    expect(find.text('منهج تجريبي - المستوى الثاني'), findsOneWidget);
  });

  testWidgets('opens a level after its prerequisite exam is passed',
      (tester) async {
    await ProgressService.markExamPassed('exam_1', 0.8);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LevelCard(
            level: _lockedLevel,
            language: _language,
            color: Color(0xFF336699),
            index: 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.lock_outline_rounded), findsNothing);
    await tester.tap(find.text('المستوى الثاني'));
    await tester.pumpAndSettle();

    expect(find.text('منهج تجريبي - المستوى الثاني'), findsOneWidget);
  });
}
