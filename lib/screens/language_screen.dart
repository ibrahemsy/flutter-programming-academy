import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../services/progress_service.dart';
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
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }
}

class LevelCard extends StatelessWidget {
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

  IconData get levelIcon {
    switch (index) {
      case 0:
        return Icons.star_outline;
      case 1:
        return Icons.star_half;
      default:
        return Icons.star;
    }
  }

  Color get levelColor {
    switch (index) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.orange;
      default:
        return Colors.redAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: ProgressService.isLevelUnlocked(level.requiredExamId),
      builder: (context, snapshot) {
        final requiresExam =
            level.requiredExamId != null && level.requiredExamId!.isNotEmpty;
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
              onTap: isUnlocked && !isChecking
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LevelScreen(
                            language: language,
                            level: level,
                          ),
                        ),
                      );
                    }
                  : null,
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
                              level.nameAr,
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              level.description,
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
                              '${level.lessons.length} دروس',
                              style: GoogleFonts.cairo(
                                fontSize: 12,
                                color: color,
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
                          isUnlocked ? Icons.arrow_forward_ios_rounded : Icons.lock_outline_rounded,
                          color: isUnlocked ? color : Colors.orange[800],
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
