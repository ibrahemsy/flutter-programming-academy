import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../services/progress_service.dart';
import 'exam_screen.dart';
import 'level_screen.dart';

class LanguageScreen extends StatelessWidget {
  final ProgrammingLanguage language;

  const LanguageScreen({super.key, required this.language});

  Color get color => Color(language.colorValue);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: color,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                language.nameAr,
                style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Text(language.icon, style: const TextStyle(fontSize: 48)),
                      const SizedBox(height: 4),
                      Text(
                        language.name,
                        style: GoogleFonts.cairo(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                language.description,
                style: GoogleFonts.cairo(
                  fontSize: 15,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                'المستويات',
                style: GoogleFonts.cairo(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final level = language.levels[index];
                  return LevelCard(
                    level: level,
                    language: language,
                    color: color,
                    index: index,
                  );
                },
                childCount: language.levels.length,
              ),
            ),
          ),
          if (language.exams.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Text(
                  'الاختبارات المرحلية والنهائية',
                  style: GoogleFonts.cairo(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ExamCard(
                    exam: language.exams[index],
                    language: language,
                    color: color,
                  ),
                  childCount: language.exams.length,
                ),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }
}

class LevelCard extends StatefulWidget {
  final Level level;
  final ProgrammingLanguage language;
  final Color color;
  final int index;

  const LevelCard({
    super.key,
    required this.level,
    required this.language,
    required this.color,
    required this.index,
  });

  @override
  State<LevelCard> createState() => _LevelCardState();
}

class _LevelCardState extends State<LevelCard> {
  late Future<bool> _unlockFuture;

  @override
  void initState() {
    super.initState();
    _loadUnlockState();
  }

  @override
  void didUpdateWidget(covariant LevelCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.level.requiredExamId != widget.level.requiredExamId) {
      _loadUnlockState();
    }
  }

  void _loadUnlockState() {
    _unlockFuture =
        ProgressService.isLevelUnlocked(widget.level.requiredExamId);
  }

  IconData get levelIcon {
    switch (widget.index) {
      case 0:
        return Icons.star_outline;
      case 1:
        return Icons.star_half;
      default:
        return Icons.star;
    }
  }

  Color get levelColor {
    switch (widget.index) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.orange;
      default:
        return Colors.redAccent;
    }
  }

  Future<void> _openLevel() async {
    // Re-check at tap time so a level unlocks immediately after the
    // prerequisite exam is passed, even if this card stayed in the route stack.
    final unlocked =
        await ProgressService.isLevelUnlocked(widget.level.requiredExamId);
    if (!mounted) return;

    setState(() {
      _unlockFuture = Future<bool>.value(unlocked);
    });

    if (!unlocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'اجتز الاختبار السابق لفتح هذا المستوى',
            style: GoogleFonts.cairo(),
          ),
        ),
      );
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LevelScreen(
          language: widget.language,
          level: widget.level,
        ),
      ),
    );
    if (!mounted) return;
    setState(_loadUnlockState);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _unlockFuture,
      builder: (context, snapshot) {
        final requiresExam = widget.level.requiredExamId != null &&
            widget.level.requiredExamId!.isNotEmpty;
        final isUnlocked = !requiresExam || snapshot.data == true;
        final isChecking =
            requiresExam && snapshot.connectionState != ConnectionState.done;

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: isChecking ? null : _openLevel,
              child: Opacity(
                opacity: isUnlocked ? 1 : 0.58,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: levelColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(levelIcon, color: levelColor, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.level.nameAr,
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.level.description,
                              style: GoogleFonts.cairo(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                            if (!isUnlocked) ...[
                              const SizedBox(height: 6),
                              Text(
                                'يُفتح بعد اجتياز الاختبار السابق',
                                style: GoogleFonts.cairo(
                                  fontSize: 12,
                                  color: Colors.orange[800],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            Text(
                              '${widget.level.lessons.length} دروس',
                              style: GoogleFonts.cairo(
                                fontSize: 12,
                                color: widget.color,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isChecking)
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else
                        Icon(
                          isUnlocked
                              ? Icons.arrow_forward_ios_rounded
                              : Icons.lock_outline_rounded,
                          color: isUnlocked
                              ? widget.color
                              : Colors.orange[800],
                          size: 18,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ExamCard extends StatefulWidget {
  final Exam exam;
  final ProgrammingLanguage language;
  final Color color;

  const ExamCard({
    super.key,
    required this.exam,
    required this.language,
    required this.color,
  });

  @override
  State<ExamCard> createState() => _ExamCardState();
}

class _ExamCardState extends State<ExamCard> {
  late Future<bool> _availabilityFuture;

  @override
  void initState() {
    super.initState();
    _refreshAvailability();
  }

  void _refreshAvailability() {
    _availabilityFuture = _isAvailable();
  }

  Future<bool> _isAvailable() async {
    if (await ProgressService.isExamPassed(widget.exam.id)) return true;
    if (widget.exam.requiredLevelIds.isEmpty) return true;

    final completed = await ProgressService.getCompletedLessons();
    for (final levelId in widget.exam.requiredLevelIds) {
      Level? requiredLevel;
      for (final level in widget.language.levels) {
        if (level.id == levelId) {
          requiredLevel = level;
          break;
        }
      }
      if (requiredLevel == null || requiredLevel.lessons.isEmpty) return false;
      if (requiredLevel.lessons.any(
        (lesson) => !completed.contains(lesson.id),
      )) {
        return false;
      }
    }
    return true;
  }

  Future<void> _startExam() async {
    final available = await _isAvailable();
    if (!mounted) return;
    setState(() {
      _availabilityFuture = Future<bool>.value(available);
    });

    if (!available) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'أكمل دروس المستويات المطلوبة قبل بدء الاختبار',
            style: GoogleFonts.cairo(),
          ),
        ),
      );
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ExamScreen(
          language: widget.language,
          exam: widget.exam,
        ),
      ),
    );
    if (!mounted) return;
    setState(_refreshAvailability);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _availabilityFuture,
      builder: (context, snapshot) {
        final available = snapshot.data == true;
        final checking = snapshot.connectionState != ConnectionState.done;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            elevation: 1,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: checking ? null : _startExam,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: widget.color.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.quiz_rounded,
                        color: widget.color,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.exam.titleAr,
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${widget.exam.questions.length} أسئلة • النجاح من ${widget.exam.passPercent}%',
                            style: GoogleFonts.cairo(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          if (!available && !checking) ...[
                            const SizedBox(height: 5),
                            Text(
                              'أكمل الدروس المطلوبة لفتح الاختبار',
                              style: GoogleFonts.cairo(
                                fontSize: 12,
                                color: Colors.orange[800],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (checking)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    else
                      Icon(
                        available
                            ? Icons.arrow_forward_ios_rounded
                            : Icons.lock_outline_rounded,
                        color: available ? widget.color : Colors.orange[800],
                        size: 18,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
