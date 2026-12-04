import 'dart:convert';
import 'package:flutter/services.dart';\nimport 'package:flutter/foundation.dart';
import '../models/models.dart';

/// تحميل بيانات الدورات من ملفات JSON في assets/courses/
class CourseRepository {
  static List<ProgrammingLanguage>? _cache;

  static Future<List<ProgrammingLanguage>> loadAll() async {
    if (_cache != null) return _cache!;

    final indexStr = await rootBundle.loadString('assets/courses/index.json');
    final index = jsonDecode(indexStr) as Map<String, dynamic>;
    final files = parseCourseFiles(index);



    final list = <ProgrammingLanguage>[];
    for (final file in files) {
      final raw = await rootBundle.loadString('assets/courses/$file');
      final map = jsonDecode(raw) as Map<String, dynamic>;
      list.add(ProgrammingLanguage.fromJson(map));
    }

    _cache = list;
    return list;
  }

  /// Accepts both the legacy filename list and catalogue objects containing a file field.
  /// This keeps the loader compatible with generated/expanded course indexes.
  @visibleForTesting
  static List<String> parseCourseFiles(Map<String, dynamic> index) {
    final entries = index['courses'];
    if (entries is! List) {
      throw const FormatException('Course index must contain a courses list.');
    }

    return entries.map((entry) {
      if (entry is String && entry.trim().isNotEmpty) return entry;
      if (entry is Map && entry['file'] is String) {
        final file = (entry['file'] as String).trim();
        if (file.isNotEmpty) return file;
      }
      throw FormatException('Invalid course index entry: $entry');
    }).toList();
  }

  static void clearCache() => _cache = null;
}
