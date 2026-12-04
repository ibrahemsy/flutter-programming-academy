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

    final renderedText = tester
        .widgetList<SelectableText>(find.byType(SelectableText))
        .map((widget) => widget.textSpan?.toPlainText() ?? widget.data ?? '')
        .join('\\n');

    expect(renderedText, contains('عنوان الدرس'));
    expect(renderedText, contains('مفهوم مهم: شرح مختصر.'));
    expect(renderedText, contains('نقطة أولى'));
    expect(renderedText, contains('نقطة ثانية'));
    expect(renderedText, contains('final total = 2 + 3;'));
  });
}
