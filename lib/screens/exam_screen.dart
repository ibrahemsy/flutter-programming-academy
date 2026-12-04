import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../services/progress_service.dart';

class ExamScreen extends StatefulWidget {
  final ProgrammingLanguage language;
  final Exam exam;

  const ExamScreen({
    super.key,
    required this.language,
    required this.exam,
  });

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  int currentIndex = 0;
  int? selectedOption;
  bool answered = false;
  int score = 0;
  bool finished = false;
  bool isFinishing = false;

  Color get color => Color(widget.language.colorValue);
  List<Question> get questions => widget.exam.questions;

  void selectOption(int index) {
    if (answered || isFinishing || index < 0 || index >= questions[currentIndex].optionsAr.length) {
      return;
    }
    setState(() {
      selectedOption = index;
      answered = true;
      if (index == questions[currentIndex].correctIndex) score++;
    });
  }

  Future<void> nextQuestion() async {
    if (isFinishing || !answered) return;

    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedOption = null;
        answered = false;
      });
      return;
    }

    if (questions.isEmpty) return;
    final percentage = score / questions.length;
    final passed = percentage * 100 >= widget.exam.passPercent;

    setState(() => isFinishing = true);
    try {
      if (passed) {
        await ProgressService.markExamPassed(widget.exam.id, percentage);
      }
      if (!mounted) return;
      setState(() => finished = true);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'تعذر حفظ نتيجة الاختبار. تحقق من مساحة التخزين ثم حاول مجدداً.',
            style: GoogleFonts.cairo(),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => isFinishing = false);
    }
  }

  void restartExam() {
    setState(() {
      currentIndex = 0;
      selectedOption = null;
      answered = false;
      score = 0;
      finished = false;
      isFinishing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) return _emptyExam();
    if (finished) return _result();

    final q = questions[currentIndex];
    final progress = (currentIndex + 1) / questions.length;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exam.titleAr),
        backgroundColor: color,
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
                  'السؤال ${currentIndex + 1} / ${questions.length}',
                  style: GoogleFonts.cairo(color: Colors.grey[600]),
                ),
                Text(
                  'النجاح من ${widget.exam.passPercent}%',
                  style: GoogleFonts.cairo(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              color: color,
              backgroundColor: Colors.grey[200],
            ),
            const SizedBox(height: 24),
            Text(
              q.questionAr,
              style: GoogleFonts.cairo(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              q.question,
              style: GoogleFonts.cairo(fontSize: 13, color: Colors.grey[500]),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: q.optionsAr.length,
                itemBuilder: (_, i) => _option(q, i),
              ),
            ),
            if (answered)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (selectedOption == q.correctIndex
                          ? Colors.green
                          : Colors.orange)
                      .withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selectedOption == q.correctIndex
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedOption == q.correctIndex
                          ? 'إجابة صحيحة'
                          : 'إجابة غير صحيحة',
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                        color: selectedOption == q.correctIndex
                            ? Colors.green[800]
                            : Colors.orange[900],
                      ),
                    ),
                    if (q.explanationAr.trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          q.explanationAr,
                          style: GoogleFonts.cairo(fontSize: 13),
                        ),
                      ),
                  ],
                ),
              ),
            if (answered)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isFinishing ? null : nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: isFinishing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          currentIndex < questions.length - 1
                              ? 'التالي'
                              : 'إنهاء الاختبار',
                          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _option(Question q, int index) {
    final isSelected = selectedOption == index;
    final isCorrect = index == q.correctIndex;
    Color border = Colors.grey[300]!;
    Color bg = Colors.white;
    if (answered) {
      if (isCorrect) {
        border = Colors.green;
        bg = Colors.green.withOpacity(0.1);
      } else if (isSelected) {
        border = Colors.red;
        bg = Colors.red.withOpacity(0.1);
      }
    } else if (isSelected) {
      border = color;
      bg = color.withOpacity(0.08);
    }

    return GestureDetector(
      onTap: isFinishing ? null : () => selectOption(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border, width: 1.5),
        ),
        child: Text(
          q.optionsAr[index],
          style: GoogleFonts.cairo(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _emptyExam() {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exam.titleAr),
        backgroundColor: color,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'لا توجد أسئلة متاحة لهذا الاختبار حالياً.',
            textAlign: TextAlign.center,
            style: GoogleFonts.cairo(fontSize: 16),
          ),
        ),
      ),
    );
  }

  Widget _result() {
    final rawPercentage = score / questions.length * 100;
    final pct = rawPercentage.round();
    // Round only for display. Pass/fail must use the exact score saved above.
    final passed = rawPercentage >= widget.exam.passPercent;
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
              Text(passed ? '🎉' : '😔', style: const TextStyle(fontSize: 64)),
              const SizedBox(height: 16),
              Text(
                passed ? 'نجحت! يمكنك المتابعة' : 'لم تنجح — أعد المحاولة',
                style: GoogleFonts.cairo(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                '$score / ${questions.length}  ($pct%)',
                style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey[600]),
              ),
              Text(
                'المطلوب: ${widget.exam.passPercent}%',
                style: GoogleFonts.cairo(fontSize: 14, color: Colors.grey[500]),
              ),
              const SizedBox(height: 32),
              if (!passed)
                ElevatedButton(
                  onPressed: restartExam,
                  style: ElevatedButton.styleFrom(backgroundColor: color),
                  child: Text(
                    'إعادة المحاولة',
                    style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                  ),
                ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'رجوع',
                  style: GoogleFonts.cairo(
                    fontWeight: FontWeight.bold,
                    color: color,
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
