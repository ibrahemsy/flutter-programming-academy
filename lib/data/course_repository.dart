import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/models.dart';

/// تحميل بيانات الدورات من ملفات JSON في assets/courses/
class CourseRepository {
  static List<ProgrammingLanguage>? _cache;

  static Future<List<ProgrammingLanguage>> loadAll() async {
    if (_cache != null) return _cache!;

    final indexStr = await rootBundle.loadString('assets/courses/index.json');
    final index = jsonDecode(indexStr) as Map<String, dynamic>;
    final files = (index['courses'] as List).map((e) => e.toString()).toList();

    final list = <ProgrammingLanguage>[];
    for (final file in files) {
      final raw = await rootBundle.loadString('assets/courses/$file');
      final map = jsonDecode(raw) as Map<String, dynamic>;
      list.add(ProgrammingLanguage.fromJson(map));
    }

    _cache = list;
    return list;
  }

  static void clearCache() => _cache = null;
}
