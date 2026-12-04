import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:programming_academy/widgets/lesson_markdown.dart';

void main() {
  testWidgets('renders Arabic lesson Markdown as headings, lists and code', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: LessonMarkdown(
                data: '# عنوان الدرس\n\n**مفهوم مهم:** شرح مختصر.\n\n- نقطة أولى\n- نقطة ثانية\n\n```dart\nfinal total = 2 + 3;\n```',
                accentColor: Colors.indigo,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('عنوان الدرس'), findsOneWidget);
    expect(find.text('مفهوم مهم:'), findsOneWidget);
    expect(find.text('نقطة أولى'), findsOneWidget);
    expect(find.text('نقطة ثانية'), findsOneWidget);
    expect(find.text('final total = 2 + 3;'), findsOneWidget);
  });
}
