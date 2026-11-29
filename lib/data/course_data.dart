import '../models/models.dart';

final List<ProgrammingLanguage> allLanguages = [
  ProgrammingLanguage(
    id: 'dart',
    name: 'Dart',
    nameAr: 'دارت',
    description: 'لغة البرمجة المستخدمة في Flutter لبناء تطبيقات متعددة المنصات',
    icon: '🎯',
    colorValue: 0xFF0175C2,
    levels: [
      Level(
        id: 'dart_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات لغة Dart من الصفر',
        lessons: [
          Lesson(
            id: 'dart_b1',
            title: 'Introduction to Dart',
            titleAr: 'مقدمة إلى دارت',
            content: 'Dart is a client-optimized language by Google.',
            contentAr: 'دارت هي لغة برمجة محسّنة طورتها جوجل، وهي اللغة الأساسية وراء Flutter.\n\n```dart\nvoid main() {\n  print(\'مرحباً بالعالم!\');\n}\n```',
            codeExamples: ["void main() {\n  print('Hello, World!');\n}"],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_dart_b1',
              title: 'اختبار مقدمة دارت',
              questions: [
                Question(id: 'q1', question: 'Who developed Dart?', questionAr: 'من طور دارت؟', options: ['Microsoft', 'Google', 'Apple', 'Facebook'], optionsAr: ['مايكروسوفت', 'جوجل', 'آبل', 'فيسبوك'], correctIndex: 1, explanation: 'Google', explanationAr: 'جوجل'),
                Question(id: 'q2', question: 'Main use?', questionAr: 'الاستخدام الرئيسي؟', options: ['Servers', 'Flutter apps', 'Games', 'DB'], optionsAr: ['خوادم', 'Flutter', 'ألعاب', 'قواعد بيانات'], correctIndex: 1, explanation: 'Flutter', explanationAr: 'Flutter'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b2',
            title: 'Variables',
            titleAr: 'المتغيرات',
            content: 'var, final, const',
            contentAr: '```dart\nvar name = \'أحمد\';\nfinal city = \'الرياض\';\nconst pi = 3.14;\n```',
            codeExamples: ["var x = 10;\nfinal y = 20;\nconst z = 30;"],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_dart_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Compile-time constant?', questionAr: 'ثابت وقت الترجمة؟', options: ['var', 'final', 'const', 'late'], optionsAr: ['var', 'final', 'const', 'late'], correctIndex: 2, explanation: 'const', explanationAr: 'const'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'dart_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'المفاهيم المتوسطة',
        lessons: [
          Lesson(
            id: 'dart_i1',
            title: 'OOP',
            titleAr: 'البرمجة الكائنية',
            content: 'Classes',
            contentAr: '```dart\nclass Person {\n  String name;\n  Person(this.name);\n}\n```',
            codeExamples: ["class Car { String brand; Car(this.brand); }"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_i1',
              title: 'اختبار OOP',
              questions: [
                Question(id: 'q1', question: 'Inheritance keyword?', questionAr: 'كلمة الوراثة؟', options: ['implements', 'extends', 'with', 'inherits'], optionsAr: ['implements', 'extends', 'with', 'inherits'], correctIndex: 1, explanation: 'extends', explanationAr: 'extends'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'dart_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'dart_a1',
            title: 'Async',
            titleAr: 'البرمجة غير المتزامنة',
            content: 'async/await',
            contentAr: '```dart\nFuture<void> main() async {\n  await Future.delayed(Duration(seconds: 1));\n}\n```',
            codeExamples: ["await Future.delayed(Duration(seconds: 1));"],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_dart_a1',
              title: 'اختبار Async',
              questions: [
                Question(id: 'q1', question: 'Wait keyword?', questionAr: 'كلمة الانتظار؟', options: ['wait', 'await', 'async', 'then'], optionsAr: ['wait', 'await', 'async', 'then'], correctIndex: 1, explanation: 'await', explanationAr: 'await'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
  ProgrammingLanguage(
    id: 'python',
    name: 'Python',
    nameAr: 'بايثون',
    description: 'لغة قوية وسهلة التعلم',
    icon: '🐍',
    colorValue: 0xFF3776AB,
    levels: [
      Level(
        id: 'python_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات بايثون',
        lessons: [
          Lesson(
            id: 'py_b1',
            title: 'Introduction',
            titleAr: 'مقدمة إلى بايثون',
            content: 'Python basics',
            contentAr: 'بايثون لغة مفسّرة سهلة.\n\n```python\nprint("مرحباً بالعالم!")\n```',
            codeExamples: ['print("Hello, World!")'],
            durationMinutes: 7,
            quiz: Quiz(
              id: 'quiz_py_b1',
              title: 'اختبار مقدمة',
              questions: [
                Question(id: 'q1', question: 'Interpreted?', questionAr: 'مفسّرة؟', options: ['Compiled', 'Interpreted'], optionsAr: ['مترجمة', 'مفسّرة'], correctIndex: 1, explanation: 'Interpreted', explanationAr: 'مفسّرة'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'python_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'متوسط',
        lessons: [
          Lesson(
            id: 'py_i1',
            title: 'Functions',
            titleAr: 'الدوال',
            content: 'def',
            contentAr: '```python\ndef add(a, b):\n    return a + b\n```',
            codeExamples: ['def add(a, b):\n    return a + b'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_py_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'Keyword?', questionAr: 'الكلمة؟', options: ['function', 'def'], optionsAr: ['function', 'def'], correctIndex: 1, explanation: 'def', explanationAr: 'def'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'python_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'متقدم',
        lessons: [
          Lesson(
            id: 'py_a1',
            title: 'OOP',
            titleAr: 'البرمجة الكائنية',
            content: 'class',
            contentAr: '```python\nclass Person:\n    def __init__(self, name):\n        self.name = name\n```',
            codeExamples: ['class Person:\n    def __init__(self, name):\n        self.name = name'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_py_a1',
              title: 'اختبار OOP',
              questions: [
                Question(id: 'q1', question: 'Constructor?', questionAr: 'المُنشئ؟', options: ['__init__', '__new__'], optionsAr: ['__init__', '__new__'], correctIndex: 0, explanation: '__init__', explanationAr: '__init__'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
  ProgrammingLanguage(
    id: 'javascript',
    name: 'JavaScript',
    nameAr: 'جافاسكريبت',
    description: 'لغة الويب الأساسية',
    icon: '⚡',
    colorValue: 0xFFF7DF1E,
    levels: [
      Level(
        id: 'js_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات',
        lessons: [
          Lesson(
            id: 'js_b1',
            title: 'Introduction',
            titleAr: 'مقدمة',
            content: 'JS',
            contentAr: '```javascript\nconsole.log("مرحباً");\n```',
            codeExamples: ['console.log("Hello");'],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_js_b1',
              title: 'اختبار',
              questions: [
                Question(id: 'q1', question: 'Where runs?', questionAr: 'أين تعمل؟', options: ['Browser', 'Only server'], optionsAr: ['المتصفح', 'الخادم فقط'], correctIndex: 0, explanation: 'Browser', explanationAr: 'المتصفح'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'js_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'متوسط',
        lessons: [
          Lesson(
            id: 'js_i1',
            title: 'Arrow Functions',
            titleAr: 'دوال السهم',
            content: '=>',
            contentAr: '```javascript\nconst add = (a, b) => a + b;\n```',
            codeExamples: ['const add = (a, b) => a + b;'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_js_i1',
              title: 'اختبار',
              questions: [
                Question(id: 'q1', question: 'Arrow syntax?', questionAr: 'صيغة السهم؟', options: ['() => {}', 'function =>'], optionsAr: ['() => {}', 'function =>'], correctIndex: 0, explanation: '() => {}', explanationAr: '() => {}'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'js_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'متقدم',
        lessons: [
          Lesson(
            id: 'js_a1',
            title: 'Async/Await',
            titleAr: 'Async/Await',
            content: 'await',
            contentAr: '```javascript\nconst data = await fetch(url);\n```',
            codeExamples: ['await fetch(url);'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_a1',
              title: 'اختبار',
              questions: [
                Question(id: 'q1', question: 'await does?', questionAr: 'ماذا يفعل await؟', options: ['Waits', 'Creates'], optionsAr: ['ينتظر', 'ينشئ'], correctIndex: 0, explanation: 'Waits', explanationAr: 'ينتظر'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
];
