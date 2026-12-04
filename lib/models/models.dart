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

  factory ProgrammingLanguage.fromJson(Map<String, dynamic> json) {
    return ProgrammingLanguage(
      id: json['id'] as String,
      name: json['name'] as String,
      nameAr: json['nameAr'] as String,
      description: json['description'] as String? ?? '',
      icon: json['icon'] as String,
      colorValue: json['colorValue'] as int,
      levels: (json['levels'] as List)
          .map((e) => Level.fromJson(e as Map<String, dynamic>))
          .toList(),
      exams: (json['exams'] as List? ?? [])
          .map((e) => Exam.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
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

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      id: json['id'] as String,
      name: json['name'] as String,
      nameAr: json['nameAr'] as String,
      description: json['description'] as String? ?? '',
      order: json['order'] as int? ?? 0,
      requiredExamId: json['requiredExamId'] as String?,
      lessons: (json['lessons'] as List)
          .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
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

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      titleAr: json['titleAr'] as String,
      content: json['content'] as String? ?? '',
      contentAr: json['contentAr'] as String? ?? '',
      codeExamples: (json['codeExamples'] as List? ?? []).map((e) => e.toString()).toList(),
      durationMinutes: json['durationMinutes'] as int? ?? 10,
      quiz: Quiz.fromJson(json['quiz'] as Map<String, dynamic>),
    );
  }
}

class Quiz {
  final String id;
  final String title;
  final List<Question> questions;

  const Quiz({required this.id, required this.title, required this.questions});

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      id: json['id'] as String,
      title: json['title'] as String? ?? 'اختبار الدرس',
      questions: (json['questions'] as List)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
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

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'] as String,
      title: json['title'] as String,
      titleAr: json['titleAr'] as String,
      type: json['type'] as String,
      passPercent: json['passPercent'] as int? ?? 60,
      requiredLevelIds: (json['requiredLevelIds'] as List? ?? []).map((e) => e.toString()).toList(),
      questions: (json['questions'] as List)
          .map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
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

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      question: json['question'] as String? ?? json['questionAr'] as String? ?? '',
      questionAr: json['questionAr'] as String? ?? json['question'] as String? ?? '',
      options: ((json['options'] as List?) ?? (json['optionsAr'] as List?) ?? const []).map((e) => e.toString()).toList(),
      optionsAr: ((json['optionsAr'] as List?) ?? (json['options'] as List?) ?? const []).map((e) => e.toString()).toList(),
      correctIndex: json['correctIndex'] as int? ?? 0,
      explanation: json['explanation'] as String? ?? '',
      explanationAr: json['explanationAr'] as String? ?? '',
    );
  }
}
