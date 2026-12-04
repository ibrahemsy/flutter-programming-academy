import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('index lists at least 24 courses', () async {
    final raw = await rootBundle.loadString('assets/courses/index.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final courses = (map['courses'] as List).cast<String>();
    expect(courses.length, greaterThanOrEqualTo(24));
  });

  test('python has 5 levels and 10+ lessons each', () async {
    final raw = await rootBundle.loadString('assets/courses/python.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final levels = map['levels'] as List;
    expect(levels.length, 5);
    for (final lv in levels) {
      expect(((lv as Map)['lessons'] as List).length, greaterThanOrEqualTo(10));
    }
    expect((map['exams'] as List).length, 4);
  });
}
