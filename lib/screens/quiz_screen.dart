import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../services/progress_service.dart';

class QuizScreen extends StatefulWidget {
  final ProgrammingLanguage language;
  final Lesson lesson;

  const QuizScreen({
    super.key,
    required this.language,
    required this.lesson,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int? selectedOption;
  bool answered = false;
  int score = 0;
  bool finished = false;
  bool isFinishing = false;

  Color get color => Color(widget.language.colorValue);

  List<Question> get questions => widget.lesson.quiz.questions;

  void selectOption(int index) {
    if (answered) return;
    setState(() {
      selectedOption = index;
      answered = true;
      if (index == questions[currentIndex].correctIndex) {
        score++;
      }
    });
  }

  Future<void> nextQuestion() async {
    if (isFinishing) return;
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedOption = null;
        answered = false;
      });
      return;
    }

    if (questions.isEmpty) return;
    final pct = score / questions.length;
    setState(() => isFinishing = true);
    try {
      await ProgressService.saveScore(widget.lesson.id, pct);
      // A lesson is counted as completed only after passing its quiz.
      if (pct >= 0.6) {
        await ProgressService.markCompleted(widget.lesson.id);
      }
      if (!mounted) return;
      setState(() {
        finished = true;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'تعذر حفظ النتيجة. تحقق من مساحة التخزين ثم حاول مجدداً.',
            style: GoogleFonts.cairo(),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => isFinishing = false);
    }
  }

  void restartQuiz() {
    setState(() {
      currentIndex = 0;
      selectedOption = null;
      answered = false;
      score = 0;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) return _buildEmptyQuizScreen();
    if (finished) {
      return _buildResultScreen();
    }

    final question = questions[currentIndex];
    final progress = (currentIndex + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.quiz.title),
        backgroundColor: color,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withOpacity(0.8)],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'السؤال ${currentIndex + 1} من ${questions.length}',
                  style: GoogleFonts.cairo(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  'النتيجة: $score',
                  style: GoogleFonts.cairo(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation(color),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 28),
            Text(
              question.questionAr,
              style: GoogleFonts.cairo(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              question.question,
              style: GoogleFonts.cairo(
                fontSize: 13,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: ListView.builder(
                itemCount: question.optionsAr.length,
                itemBuilder: (context, index) {
                  return _buildOption(question, index);
                },
              ),
            ),
            if (answered) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: selectedOption == question.correctIndex
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selectedOption == question.correctIndex
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedOption == question.correctIndex
                          ? '✅ إجابة صحيحة!'
                          : '❌ إجابة خاطئة',
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        color: selectedOption == question.correctIndex
                            ? Colors.green[700]
                            : Colors.red[700],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      question.explanationAr,
                      style: GoogleFonts.cairo(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
            if (answered)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isFinishing ? null : nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isFinishing
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          currentIndex < questions.length - 1
                              ? 'السؤال التالي'
                              : 'عرض النتيجة',
                          style: GoogleFonts.cairo(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyQuizScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاختبار غير متاح'),
        backgroundColor: color,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.quiz_outlined, size: 56, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'لا توجد أسئلة في هذا الاختبار حالياً.',
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(fontSize: 18),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('العودة إلى الدرس', style: GoogleFonts.cairo()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(Question question, int index) {
    final isSelected = selectedOption == index;
    final isCorrect = index == question.correctIndex;

    Color borderColor = Colors.grey[300]!;
    Color bgColor = Colors.white;
    Color textColor = Colors.grey[800]!;

    if (answered) {
      if (isCorrect) {
        borderColor = Colors.green;
        bgColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green[800]!;
      } else if (isSelected && !isCorrect) {
        borderColor = Colors.red;
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red[800]!;
      }
    } else if (isSelected) {
      borderColor = color;
      bgColor = color.withOpacity(0.08);
    }

    return GestureDetector(
      onTap: () => selectOption(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: answered && isCorrect
                    ? Colors.green
                    : answered && isSelected
                        ? Colors.red
                        : isSelected
                            ? color
                            : Colors.grey[200],
              ),
              child: Center(
                child: answered && (isCorrect || isSelected)
                    ? Icon(
                        isCorrect ? Icons.check : Icons.close,
                        color: Colors.white,
                        size: 18,
                      )
                    : Text(
                        String.fromCharCode(65 + index),
                        style: GoogleFonts.cairo(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : Colors.grey[600],
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.optionsAr[index],
                    style: GoogleFonts.cairo(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  Text(
                    question.options[index],
                    style: GoogleFonts.cairo(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final percentage = (score / questions.length * 100).round();
    final isPassed = percentage >= 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('نتيجة الاختبار'),
        backgroundColor: color,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isPassed ? '🎉' : '💪',
                style: const TextStyle(fontSize: 70),
              ),
              const SizedBox(height: 16),
              Text(
                isPassed ? 'أحسنت!' : 'حاول مرة أخرى',
                style: GoogleFonts.cairo(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'حصلت على $score من ${questions.length}',
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$percentage%',
                style: GoogleFonts.cairo(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: isPassed ? Colors.green : Colors.orange,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: restartQuiz,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'إعادة الاختبار',
                    style: GoogleFonts.cairo(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: color),
                  ),
                  child: Text(
                    'العودة للرئيسية',
                    style: GoogleFonts.cairo(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
