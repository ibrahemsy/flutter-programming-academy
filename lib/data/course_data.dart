import '../models/models.dart';

/// مستويات: أساسيات(0) → مبتدئ(1) → متوسط(2) → متقدم(3) → احترافي(4)
/// اختبارات: ربع1 · ربع2 · ربع3 · نهائي

final List<ProgrammingLanguage> allLanguages = [
  ProgrammingLanguage(
    id: 'dart', name: 'Dart', nameAr: 'دارت',
    description: 'من الصفر إلى احتراف Flutter و Dart',
    icon: '🎯', colorValue: 0xFF0175C2,
    levels: [
      Level(id: 'dart_foundation', name: 'Foundation', nameAr: 'أساسيات', description: 'مفاهيم البرمجة الأولى', order: 0, lessons: [
        Lesson(id: 'dart_f1', title: 'What is Programming?', titleAr: 'ما هي البرمجة؟', content: 'Basics', contentAr: 'البرمجة كتابة تعليمات للحاسوب.\n\n```dart\nvoid main() {\n  print(\'مرحباً بالعالم!\');\n}\n```', codeExamples: ["void main() { print('Hello'); }"], durationMinutes: 10, quiz: Quiz(id: 'qdf1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'What is programming?', questionAr: 'ما هي البرمجة؟', options: ['Instructions for computers', 'Only UI'], optionsAr: ['تعليمات للحاسوب', 'واجهات فقط'], correctIndex: 0, explanation: 'Instructions', explanationAr: 'تعليمات'),
          Question(id: 'q2', question: 'Who made Dart?', questionAr: 'من طور دارت؟', options: ['Google', 'Apple'], optionsAr: ['جوجل', 'آبل'], correctIndex: 0, explanation: 'Google', explanationAr: 'جوجل'),
        ])),
        Lesson(id: 'dart_f2', title: 'First Program', titleAr: 'أول برنامج', content: 'main', contentAr: 'نقطة الدخول main().', codeExamples: ["void main() { print('Hi'); }"], durationMinutes: 10, quiz: Quiz(id: 'qdf2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Entry point?', questionAr: 'نقطة الدخول؟', options: ['main()', 'start()'], optionsAr: ['main()', 'start()'], correctIndex: 0, explanation: 'main()', explanationAr: 'main()'),
        ])),
        Lesson(id: 'dart_f3', title: 'Print & Comments', titleAr: 'الطباعة والتعليقات', content: 'print', contentAr: '```dart\n// تعليق\nprint(\'نص\');\n```', codeExamples: ["print('Hello');"], durationMinutes: 8, quiz: Quiz(id: 'qdf3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Comment?', questionAr: 'تعليق؟', options: ['//', '#'], optionsAr: ['//', '#'], correctIndex: 0, explanation: '//', explanationAr: '//'),
        ])),
      ]),
      Level(id: 'dart_beginner', name: 'Beginner', nameAr: 'مبتدئ', description: 'متغيرات ودوال', order: 1, requiredExamId: 'dart_q1', lessons: [
        Lesson(id: 'dart_b1', title: 'Variables', titleAr: 'المتغيرات', content: 'var final const', contentAr: '```dart\nvar name = \'أحمد\';\nconst pi = 3.14;\n```', codeExamples: ["var x = 10;"], durationMinutes: 14, quiz: Quiz(id: 'qdb1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Compile-time constant?', questionAr: 'ثابت وقت الترجمة؟', options: ['const', 'var'], optionsAr: ['const', 'var'], correctIndex: 0, explanation: 'const', explanationAr: 'const'),
        ])),
        Lesson(id: 'dart_b2', title: 'Functions', titleAr: 'الدوال', content: 'functions', contentAr: '```dart\nint add(int a, int b) => a + b;\n```', codeExamples: ["int mul(int a, int b) => a * b;"], durationMinutes: 12, quiz: Quiz(id: 'qdb2', title: 'اختبار', questions: [
          Question(id: 'q1', question: '=> means?', questionAr: '=> تعني؟', options: ['Arrow function', 'Assignment'], optionsAr: ['دالة سهم', 'تعيين'], correctIndex: 0, explanation: 'Arrow', explanationAr: 'دالة سهم'),
        ])),
      ]),
      Level(id: 'dart_intermediate', name: 'Intermediate', nameAr: 'متوسط', description: 'OOP', order: 2, requiredExamId: 'dart_q1', lessons: [
        Lesson(id: 'dart_i1', title: 'Classes', titleAr: 'الكلاسات', content: 'OOP', contentAr: '```dart\nclass Person { String name; Person(this.name); }\n```', codeExamples: ["class Car { String brand; Car(this.brand); }"], durationMinutes: 14, quiz: Quiz(id: 'qdi1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Inheritance?', questionAr: 'الوراثة؟', options: ['extends', 'implements'], optionsAr: ['extends', 'implements'], correctIndex: 0, explanation: 'extends', explanationAr: 'extends'),
        ])),
      ]),
      Level(id: 'dart_advanced', name: 'Advanced', nameAr: 'متقدم', description: 'Async', order: 3, requiredExamId: 'dart_q2', lessons: [
        Lesson(id: 'dart_a1', title: 'Async Await', titleAr: 'غير متزامن', content: 'Future', contentAr: '```dart\nawait Future.delayed(Duration(seconds: 1));\n```', codeExamples: ["await Future.delayed(Duration(seconds: 1));"], durationMinutes: 16, quiz: Quiz(id: 'qda1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Wait keyword?', questionAr: 'كلمة الانتظار؟', options: ['await', 'wait'], optionsAr: ['await', 'wait'], correctIndex: 0, explanation: 'await', explanationAr: 'await'),
        ])),
      ]),
      Level(id: 'dart_pro', name: 'Professional', nameAr: 'احترافي', description: 'Isolates', order: 4, requiredExamId: 'dart_q3', lessons: [
        Lesson(id: 'dart_p1', title: 'Isolates', titleAr: 'Isolates', content: 'Parallel', contentAr: '```dart\nfinal r = await Isolate.run(() => 42);\n```', codeExamples: ["final r = await Isolate.run(() => 42);"], durationMinutes: 16, quiz: Quiz(id: 'qdp1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Share memory?', questionAr: 'يتشاركان الذاكرة؟', options: ['No', 'Yes'], optionsAr: ['لا', 'نعم'], correctIndex: 0, explanation: 'No', explanationAr: 'لا'),
        ])),
      ]),
    ],
    exams: [
      Exam(id: 'dart_q1', title: 'Quarter 1', titleAr: 'اختبار الربع الأول', type: 'q1', passPercent: 60, requiredLevelIds: ['dart_foundation'], questions: [
        Question(id: 'e1', question: 'Entry point?', questionAr: 'نقطة الدخول؟', options: ['main()', 'start()'], optionsAr: ['main()', 'start()'], correctIndex: 0, explanation: 'main()', explanationAr: 'main()'),
        Question(id: 'e2', question: 'Who made Dart?', questionAr: 'من صنع دارت؟', options: ['Google', 'Apple'], optionsAr: ['جوجل', 'آبل'], correctIndex: 0, explanation: 'Google', explanationAr: 'جوجل'),
      ]),
      Exam(id: 'dart_q2', title: 'Quarter 2', titleAr: 'اختبار الربع الثاني', type: 'q2', passPercent: 60, requiredLevelIds: ['dart_beginner', 'dart_intermediate'], questions: [
        Question(id: 'e1', question: 'const is?', questionAr: 'const؟', options: ['Compile-time constant', 'Variable'], optionsAr: ['ثابت ترجمة', 'متغير'], correctIndex: 0, explanation: 'const', explanationAr: 'ثابت ترجمة'),
      ]),
      Exam(id: 'dart_q3', title: 'Quarter 3', titleAr: 'اختبار الربع الثالث', type: 'q3', passPercent: 65, requiredLevelIds: ['dart_advanced'], questions: [
        Question(id: 'e1', question: 'await waits?', questionAr: 'await؟', options: ['Future', 'int'], optionsAr: ['Future', 'int'], correctIndex: 0, explanation: 'Future', explanationAr: 'Future'),
      ]),
      Exam(id: 'dart_final', title: 'Final Exam', titleAr: 'الاختبار النهائي', type: 'final', passPercent: 70, requiredLevelIds: ['dart_pro'], questions: [
        Question(id: 'e1', question: 'Isolates share memory?', questionAr: 'Isolates تتشارك الذاكرة؟', options: ['No', 'Yes'], optionsAr: ['لا', 'نعم'], correctIndex: 0, explanation: 'No', explanationAr: 'لا'),
      ]),
    ],
  ),
  ProgrammingLanguage(
    id: 'python', name: 'Python', nameAr: 'بايثون',
    description: 'من الصفر إلى احتراف بايثون',
    icon: '🐍', colorValue: 0xFF3776AB,
    levels: [
      Level(id: 'py_foundation', name: 'Foundation', nameAr: 'أساسيات', description: 'البداية', order: 0, lessons: [
        Lesson(id: 'py_f1', title: 'Intro', titleAr: 'مقدمة', content: 'Python', contentAr: '```python\nprint("مرحباً")\n```', codeExamples: ['print("Hello")'], durationMinutes: 10, quiz: Quiz(id: 'qpf1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Interpreted?', questionAr: 'مفسّرة؟', options: ['Yes', 'No'], optionsAr: ['نعم', 'لا'], correctIndex: 0, explanation: 'Yes', explanationAr: 'نعم'),
        ])),
      ]),
      Level(id: 'py_beginner', name: 'Beginner', nameAr: 'مبتدئ', description: 'قوائم', order: 1, requiredExamId: 'py_q1', lessons: [
        Lesson(id: 'py_b1', title: 'Lists', titleAr: 'القوائم', content: 'lists', contentAr: '```python\nfruits = ["تفاح"]\nfruits.append("موز")\n```', codeExamples: ['nums = [1,2,3]'], durationMinutes: 12, quiz: Quiz(id: 'qpb1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Add item?', questionAr: 'إضافة؟', options: ['append()', 'add()'], optionsAr: ['append()', 'add()'], correctIndex: 0, explanation: 'append', explanationAr: 'append'),
        ])),
      ]),
      Level(id: 'py_intermediate', name: 'Intermediate', nameAr: 'متوسط', description: 'قواميس', order: 2, requiredExamId: 'py_q1', lessons: [
        Lesson(id: 'py_i1', title: 'Dictionaries', titleAr: 'القواميس', content: 'dict', contentAr: '```python\nuser = {"name": "أحمد"}\n```', codeExamples: ['d = {"a": 1}'], durationMinutes: 12, quiz: Quiz(id: 'qpi1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Access?', questionAr: 'الوصول؟', options: ['user["name"]', 'user.name'], optionsAr: ['user["name"]', 'user.name'], correctIndex: 0, explanation: '[]', explanationAr: '[]'),
        ])),
      ]),
      Level(id: 'py_advanced', name: 'Advanced', nameAr: 'متقدم', description: 'OOP', order: 3, requiredExamId: 'py_q2', lessons: [
        Lesson(id: 'py_a1', title: 'OOP', titleAr: 'كائنية', content: 'class', contentAr: '```python\nclass Person:\n    def __init__(self, name): self.name = name\n```', codeExamples: ['class Dog: pass'], durationMinutes: 14, quiz: Quiz(id: 'qpa1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Constructor?', questionAr: 'المُنشئ؟', options: ['__init__', '__new__'], optionsAr: ['__init__', '__new__'], correctIndex: 0, explanation: '__init__', explanationAr: '__init__'),
        ])),
      ]),
      Level(id: 'py_pro', name: 'Professional', nameAr: 'احترافي', description: 'مولدات', order: 4, requiredExamId: 'py_q3', lessons: [
        Lesson(id: 'py_p1', title: 'Generators', titleAr: 'المولدات', content: 'yield', contentAr: '```python\ndef count(n):\n    yield from range(1, n+1)\n```', codeExamples: ['for x in count(5): print(x)'], durationMinutes: 14, quiz: Quiz(id: 'qpp1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Generator?', questionAr: 'مولد؟', options: ['yield', 'return'], optionsAr: ['yield', 'return'], correctIndex: 0, explanation: 'yield', explanationAr: 'yield'),
        ])),
      ]),
    ],
    exams: [
      Exam(id: 'py_q1', title: 'Q1', titleAr: 'اختبار الربع الأول', type: 'q1', passPercent: 60, requiredLevelIds: ['py_foundation'], questions: [
        Question(id: 'e1', question: 'print?', questionAr: 'طباعة؟', options: ['print()', 'echo()'], optionsAr: ['print()', 'echo()'], correctIndex: 0, explanation: 'print', explanationAr: 'print'),
      ]),
      Exam(id: 'py_q2', title: 'Q2', titleAr: 'اختبار الربع الثاني', type: 'q2', passPercent: 60, requiredLevelIds: ['py_beginner', 'py_intermediate'], questions: [
        Question(id: 'e1', question: 'append?', questionAr: 'إضافة؟', options: ['append()', 'add()'], optionsAr: ['append()', 'add()'], correctIndex: 0, explanation: 'append', explanationAr: 'append'),
      ]),
      Exam(id: 'py_q3', title: 'Q3', titleAr: 'اختبار الربع الثالث', type: 'q3', passPercent: 65, requiredLevelIds: ['py_advanced'], questions: [
        Question(id: 'e1', question: 'Constructor?', questionAr: 'منشئ؟', options: ['__init__', '__start__'], optionsAr: ['__init__', '__start__'], correctIndex: 0, explanation: '__init__', explanationAr: '__init__'),
      ]),
      Exam(id: 'py_final', title: 'Final', titleAr: 'الاختبار النهائي', type: 'final', passPercent: 70, requiredLevelIds: ['py_pro'], questions: [
        Question(id: 'e1', question: 'yield?', questionAr: 'yield؟', options: ['Generator', 'List'], optionsAr: ['مولد', 'قائمة'], correctIndex: 0, explanation: 'Generator', explanationAr: 'مولد'),
      ]),
    ],
  ),
];
