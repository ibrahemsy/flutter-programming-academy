class ProgrammingLanguage {
  final String id;
  final String name;
  final String nameAr;
  final String description;
  final String icon;
  final int colorValue;
  final List<Level> levels;
  final List<Exam> exams;

  const ProgrammingLanguage({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.description,
    required this.icon,
    required this.colorValue,
    required this.levels,
    this.exams = const [],
  });
}

class Level {
  final String id;
  final String name;
  final String nameAr;
  final String description;
  final int order;
  final List<Lesson> lessons;
  final String? requiredExamId;

  const Level({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.description,
    required this.order,
    required this.lessons,
    this.requiredExamId,
  });
}

class Lesson {
  final String id;
  final String title;
  final String titleAr;
  final String content;
  final String contentAr;
  final List<String> codeExamples;
  final Quiz quiz;
  final int durationMinutes;

  const Lesson({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.content,
    required this.contentAr,
    required this.codeExamples,
    required this.quiz,
    this.durationMinutes = 10,
  });
}

class Quiz {
  final String id;
  final String title;
  final List<Question> questions;

  const Quiz({required this.id, required this.title, required this.questions});
}

class Exam {
  final String id;
  final String title;
  final String titleAr;
  final String type;
  final List<Question> questions;
  final int passPercent;
  final List<String> requiredLevelIds;

  const Exam({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.type,
    required this.questions,
    this.passPercent = 60,
    this.requiredLevelIds = const [],
  });
}

class Question {
  final String id;
  final String question;
  final String questionAr;
  final List<String> options;
  final List<String> optionsAr;
  final int correctIndex;
  final String explanation;
  final String explanationAr;

  const Question({
    required this.id,
    required this.question,
    required this.questionAr,
    required this.options,
    required this.optionsAr,
    required this.correctIndex,
    required this.explanation,
    required this.explanationAr,
  });
}
