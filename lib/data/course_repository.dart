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
    final entries = index['courses'] as List<dynamic>;

    // Support both legacy string entries and the richer catalogue objects.
    final files = entries.map<String>((entry) {
      if (entry is String) return entry;
      if (entry is Map<String, dynamic>) {
        final file = entry['file'];
        if (file is String && file.trim().isNotEmpty) return file;
      }
      throw const FormatException(
        'Each course index entry must be a filename or an object with a file field.',
      );
    }).toList(growable: false);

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
