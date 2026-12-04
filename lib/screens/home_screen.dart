import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/course_repository.dart';
import '../models/models.dart';
import '../services/progress_service.dart';
import 'language_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProgrammingLanguage> courses = [];
  Map<String, double> progressMap = {};
  int totalCompleted = 0;
  int totalLessons = 0;
  bool loading = true;
  String? loadError;
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCourses() async {
    if (mounted) {
      setState(() {
        loading = true;
        loadError = null;
      });
    }
    try {
      final loadedCourses = await CourseRepository.loadAll();
      final completed = await ProgressService.getCompletedLessons();
      final map = <String, double>{};
      int allLessons = 0;
      int allDone = 0;

      for (final course in loadedCourses) {
        final ids = <String>[];
        for (final level in course.levels) {
          for (final lesson in level.lessons) {
            ids.add(lesson.id);
          }
        }
        allLessons += ids.length;
        final done = ids.where((id) => completed.contains(id)).length;
        allDone += done;
        map[course.id] = ids.isEmpty ? 0.0 : done / ids.length;
      }

      if (!mounted) return;
      setState(() {
        courses = loadedCourses;
        progressMap = map;
        totalCompleted = allDone;
        totalLessons = allLessons;
        loading = false;
        loadError = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        loading = false;
        loadError = 'تعذر تحميل المناهج. تحقق من ملفات المحتوى ثم أعد المحاولة.';
      });
    }
  }

  Future<void> _refreshProgress() async {
    try {
      final completed = await ProgressService.getCompletedLessons();
      final map = <String, double>{};
      int allLessons = 0;
      int allDone = 0;

      for (final course in courses) {
        final ids = course.levels
            .expand((level) => level.lessons)
            .map((lesson) => lesson.id)
            .toList();
        allLessons += ids.length;
        final done = ids.where((id) => completed.contains(id)).length;
        allDone += done;
        map[course.id] = ids.isEmpty ? 0.0 : done / ids.length;
      }

      if (!mounted) return;
      setState(() {
        progressMap = map;
        totalCompleted = allDone;
        totalLessons = allLessons;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'تعذر تحديث تقدم التعلم. حاول فتح الصفحة مجدداً.',
            style: GoogleFonts.cairo(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = searchQuery.trim().toLowerCase();
    final filteredCourses = courses.where((course) {
      if (query.isEmpty) return true;
      return [course.nameAr, course.name, course.description, course.categoryAr]
          .any((value) => value.toLowerCase().contains(query));
    }).toList();

    final grouped = <String, List<ProgrammingLanguage>>{};
    for (final course in filteredCourses) {
      grouped.putIfAbsent(course.categoryAr, () => []).add(course);
    }

    final courseWidgets = <Widget>[];
    for (final section in grouped.entries) {
      courseWidgets.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 18, 4, 10),
          child: Text(
            section.key,
            style: GoogleFonts.cairo(fontSize: 19, fontWeight: FontWeight.bold),
          ),
        ),
      );
      for (final course in section.value) {
        courseWidgets.add(
          LanguageCard(
            language: course,
            progress: progressMap[course.id] ?? 0.0,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LanguageScreen(language: course),
                ),
              );
              if (mounted) await _refreshProgress();
            },
          ),
        );
      }
    }

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _loadCourses,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'أكاديمية البرمجة',
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  shadows: const [Shadow(color: Colors.black26, blurRadius: 4)],
                ),
              ),
              centerTitle: true,
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFF3F3D9B)],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 24),
                      const Text('🎓', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 6),
                      Text(
                        'تعلّم البرمجة خطوة بخطوة',
                        style: GoogleFonts.cairo(color: Colors.white70, fontSize: 14),
                      ),
                      if (!loading && totalLessons > 0) ...[
                        const SizedBox(height: 10),
                        Text(
                          'أنجزت $totalCompleted من $totalLessons درس',
                          style: GoogleFonts.cairo(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
              child: Text(
                'اختر المجال الذي تريد تعلمه',
                style: GoogleFonts.cairo(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _searchController,
                textDirection: TextDirection.rtl,
                onChanged: (value) => setState(() => searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'ابحث عن منهج أو مجال...',
                  hintStyle: GoogleFonts.cairo(color: Colors.grey[500]),
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: searchQuery.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'مسح البحث',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => searchQuery = '');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                style: GoogleFonts.cairo(fontSize: 15),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: loading
                ? const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  )
                : loadError != null
                    ? SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.cloud_off_rounded,
                                size: 44,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                loadError!,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.cairo(),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: () {
                                  setState(() => loading = true);
                                  _loadCourses();
                                },
                                icon: const Icon(Icons.refresh_rounded),
                                label: Text(
                                  'إعادة المحاولة',
                                  style: GoogleFonts.cairo(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : filteredCourses.isEmpty
                        ? SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  const Icon(Icons.search_off_rounded, size: 42, color: Colors.grey),
                                  const SizedBox(height: 10),
                                  Text(
                                    'لا توجد مناهج تطابق البحث',
                                    style: GoogleFonts.cairo(color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SliverList(
                            delegate: SliverChildListDelegate(courseWidgets),
                          ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
        ),
      ),
    );
  }
}

class LanguageCard extends StatelessWidget {
  final ProgrammingLanguage language;
  final double progress;
  final VoidCallback onTap;

  const LanguageCard({
    super.key,
    required this.language,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(language.colorValue);
    final totalLessons = language.levels.fold<int>(
      0,
      (sum, level) => sum + level.lessons.length,
    );
    final pct = (progress * 100).round();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        language.icon,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          language.nameAr,
                          style: GoogleFonts.cairo(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          language.name,
                          style: GoogleFonts.cairo(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          language.description,
                          style: GoogleFonts.cairo(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, color: color, size: 16),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation(color),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '$pct%',
                    style: GoogleFonts.cairo(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _chip('${language.levels.length} مستويات', color),
                  const SizedBox(width: 8),
                  _chip('$totalLessons دروس', color),
                  if (progress > 0) ...[
                    const SizedBox(width: 8),
                    _chip('مكتمل جزئياً', Colors.green),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: GoogleFonts.cairo(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
