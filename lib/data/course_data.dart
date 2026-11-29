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
            content: 'Dart is a client-optimized language by Google for Flutter.',
            contentAr: 'دارت هي لغة برمجة محسّنة طورتها جوجل، وهي اللغة الأساسية وراء إطار عمل Flutter.\n\n**لماذا دارت؟**\n- سهلة التعلم\n- أداء عالي\n- null-safety مدمج\n\n```dart\nvoid main() {\n  print(\'مرحباً بالعالم!\');\n}\n```',
            codeExamples: ["void main() {\n  print('Hello, World!');\n}"],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_dart_b1',
              title: 'اختبار مقدمة دارت',
              questions: [
                Question(id: 'q1', question: 'Who developed Dart?', questionAr: 'من طور دارت؟', options: ['Microsoft', 'Google', 'Apple', 'Facebook'], optionsAr: ['مايكروسوفت', 'جوجل', 'آبل', 'فيسبوك'], correctIndex: 1, explanation: 'Google developed Dart.', explanationAr: 'تم تطوير دارت بواسطة جوجل.'),
                Question(id: 'q2', question: 'Main use of Dart?', questionAr: 'الاستخدام الرئيسي؟', options: ['Servers only', 'Flutter apps', 'Games only', 'Databases'], optionsAr: ['خوادم فقط', 'تطبيقات Flutter', 'ألعاب فقط', 'قواعد بيانات'], correctIndex: 1, explanation: 'Primarily with Flutter.', explanationAr: 'تستخدم بشكل أساسي مع Flutter.'),
                Question(id: 'q3', question: 'Entry point?', questionAr: 'نقطة الدخول؟', options: ['start()', 'main()', 'run()', 'init()'], optionsAr: ['start()', 'main()', 'run()', 'init()'], correctIndex: 1, explanation: 'main()', explanationAr: 'main()'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b2',
            title: 'Variables and Types',
            titleAr: 'المتغيرات والأنواع',
            content: 'var, final, const and basic types.',
            contentAr: '```dart\nvar name = \'أحمد\';\nint age = 25;\nfinal city = \'الرياض\';\nconst pi = 3.14;\nbool isStudent = true;\n```',
            codeExamples: ["var x = 10;\nfinal y = 'hello';\nconst z = 3.14;"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Compile-time constant keyword?', questionAr: 'كلمة الثابت وقت الترجمة؟', options: ['var', 'final', 'const', 'late'], optionsAr: ['var', 'final', 'const', 'late'], correctIndex: 2, explanation: 'const', explanationAr: 'const'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b3',
            title: 'Functions',
            titleAr: 'الدوال',
            content: 'Defining functions.',
            contentAr: '```dart\nint add(int a, int b) => a + b;\n\nvoid greet({required String name}) {\n  print(\'مرحباً \$name\');\n}\n```',
            codeExamples: ["int multiply(int a, int b) => a * b;"],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_dart_b3',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'What does => mean?', questionAr: 'ماذا تعني =>؟', options: ['Assignment', 'Arrow function', 'Comparison', 'Null check'], optionsAr: ['تعيين', 'دالة سهم', 'مقارنة', 'فحص null'], correctIndex: 1, explanation: 'Arrow function', explanationAr: 'دالة سهم'),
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
            title: 'Object-Oriented Programming',
            titleAr: 'البرمجة الكائنية',
            content: 'Classes and inheritance.',
            contentAr: '```dart\nclass Person {\n  String name;\n  Person(this.name);\n}\n\nclass Student extends Person {\n  Student(String name) : super(name);\n}\n```',
            codeExamples: ["class Car {\n  String brand;\n  Car(this.brand);\n}"],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_dart_i1',
              title: 'اختبار OOP',
              questions: [
                Question(id: 'q1', question: 'Inheritance keyword?', questionAr: 'كلمة الوراثة؟', options: ['implements', 'extends', 'with', 'inherits'], optionsAr: ['implements', 'extends', 'with', 'inherits'], correctIndex: 1, explanation: 'extends', explanationAr: 'extends'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_i2',
            title: 'Null Safety',
            titleAr: 'Null Safety',
            content: 'Nullable types.',
            contentAr: '```dart\nString? name;\nString value = name ?? \'مجهول\';\n```',
            codeExamples: ["String? nullable;\nint len = nullable?.length ?? 0;"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_i2',
              title: 'اختبار Null Safety',
              questions: [
                Question(id: 'q1', question: 'Nullable String?', questionAr: 'String قابل لـ null؟', options: ['String!', 'String?', 'String*', 'nullable'], optionsAr: ['String!', 'String?', 'String*', 'nullable'], correctIndex: 1, explanation: 'String?', explanationAr: 'String?'),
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
            title: 'Async Programming',
            titleAr: 'البرمجة غير المتزامنة',
            content: 'Futures and Streams.',
            contentAr: '```dart\nFuture<String> fetch() async {\n  await Future.delayed(Duration(seconds: 2));\n  return \'تم\';\n}\n```',
            codeExamples: ["Future<void> main() async {\n  print(await fetch());\n}"],
            durationMinutes: 18,
            quiz: Quiz(
              id: 'quiz_dart_a1',
              title: 'اختبار Async',
              questions: [
                Question(id: 'q1', question: 'Wait for Future?', questionAr: 'انتظار Future؟', options: ['wait', 'await', 'async', 'then'], optionsAr: ['wait', 'await', 'async', 'then'], correctIndex: 1, explanation: 'await', explanationAr: 'await'),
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
    description: 'لغة برمجة قوية وسهلة التعلم',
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
            title: 'Introduction to Python',
            titleAr: 'مقدمة إلى بايثون',
            content: 'Python is interpreted and easy to learn.',
            contentAr: 'بايثون لغة مفسّرة سهلة القراءة.\n\n```python\nprint("مرحباً بالعالم!")\n```',
            codeExamples: ['print("Hello, World!")'],
            durationMinutes: 7,
            quiz: Quiz(
              id: 'quiz_py_b1',
              title: 'اختبار مقدمة',
              questions: [
                Question(id: 'q1', question: 'Is Python interpreted?', questionAr: 'هل بايثون مفسّرة؟', options: ['Compiled', 'Interpreted'], optionsAr: ['مترجمة', 'مفسّرة'], correctIndex: 1, explanation: 'Interpreted', explanationAr: 'مفسّرة'),
              ],
            ),
          ),
          Lesson(
            id: 'py_b2',
            title: 'Variables and Lists',
            titleAr: 'المتغيرات والقوائم',
            content: 'Dynamic typing and lists.',
            contentAr: '```python\nname = "أحمد"\nage = 25\nfruits = ["تفاح", "موز"]\nfruits.append("عنب")\n```',
            codeExamples: ['nums = [1, 2, 3]\nprint(sum(nums))'],
            durationMinutes: 11,
            quiz: Quiz(
              id: 'quiz_py_b2',
              title: 'اختبار القوائم',
              questions: [
                Question(id: 'q1', question: 'Add to list?', questionAr: 'إضافة للقائمة؟', options: ['add()', 'append()', 'push()'], optionsAr: ['add()', 'append()', 'push()'], correctIndex: 1, explanation: 'append()', explanationAr: 'append()'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'python_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة',
        lessons: [
          Lesson(
            id: 'py_i1',
            title: 'Functions',
            titleAr: 'الدوال',
            content: 'Defining functions.',
            contentAr: '```python\ndef greet(name):\n    return f"مرحباً {name}"\n```',
            codeExamples: ['def add(a, b):\n    return a + b'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_py_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'Function keyword?', questionAr: 'كلمة الدالة؟', options: ['function', 'def', 'func'], optionsAr: ['function', 'def', 'func'], correctIndex: 1, explanation: 'def', explanationAr: 'def'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'python_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'py_a1',
            title: 'OOP in Python',
            titleAr: 'البرمجة الكائنية',
            content: 'Classes.',
            contentAr: '```python\nclass Person:\n    def __init__(self, name):\n        self.name = name\n```',
            codeExamples: ['class Dog:\n    def __init__(self, name):\n        self.name = name'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_py_a1',
              title: 'اختبار OOP',
              questions: [
                Question(id: 'q1', question: 'Constructor?', questionAr: 'المُنشئ؟', options: ['__new__', '__init__'], optionsAr: ['__new__', '__init__'], correctIndex: 1, explanation: '__init__', explanationAr: '__init__'),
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
        description: 'أساسيات جافاسكريبت',
        lessons: [
          Lesson(
            id: 'js_b1',
            title: 'Introduction',
            titleAr: 'مقدمة إلى جافاسكريبت',
            content: 'JS is the language of the web.',
            contentAr: 'جافاسكريبت لغة الويب.\n\n```javascript\nconsole.log("مرحباً بالعالم!");\n```',
            codeExamples: ['console.log("Hello, World!");'],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_js_b1',
              title: 'اختبار مقدمة',
              questions: [
                Question(id: 'q1', question: 'Where does JS run?', questionAr: 'أين تعمل؟', options: ['Only servers', 'Browsers and Node.js'], optionsAr: ['خوادم فقط', 'المتصفحات و Node.js'], correctIndex: 1, explanation: 'Browsers and Node.js', explanationAr: 'المتصفحات و Node.js'),
              ],
            ),
          ),
          Lesson(
            id: 'js_b2',
            title: 'Variables',
            titleAr: 'المتغيرات',
            content: 'let and const.',
            contentAr: '```javascript\nlet name = "أحمد";\nconst age = 25;\n```',
            codeExamples: ['const PI = 3.14;\nlet count = 0;'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_js_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Constant keyword?', questionAr: 'كلمة الثابت؟', options: ['var', 'let', 'const'], optionsAr: ['var', 'let', 'const'], correctIndex: 2, explanation: 'const', explanationAr: 'const'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'js_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة',
        lessons: [
          Lesson(
            id: 'js_i1',
            title: 'Arrow Functions',
            titleAr: 'دوال السهم',
            content: 'Modern functions.',
            contentAr: '```javascript\nconst add = (a, b) => a + b;\n```',
            codeExamples: ['const greet = name => `Hello \${name}`;'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_i1',
              title: 'اختبار الدوال',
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
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'js_a1',
            title: 'Async/Await',
            titleAr: 'Async/Await',
            content: 'Asynchronous JS.',
            contentAr: '```javascript\nasync function fetchData() {\n  const res = await fetch(url);\n  return res.json();\n}\n```',
            codeExamples: ['const data = await fetch("/api");'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_js_a1',
              title: 'اختبار Async',
              questions: [
                Question(id: 'q1', question: 'What does await do?', questionAr: 'ماذا يفعل await؟', options: ['Creates promise', 'Waits for promise'], optionsAr: ['ينشئ وعداً', 'ينتظر الوعد'], correctIndex: 1, explanation: 'Waits', explanationAr: 'ينتظر'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
  ProgrammingLanguage(
    id: 'java',
    name: 'Java',
    nameAr: 'جافا',
    description: 'لغة قوية لتطبيقات المؤسسات والأندرويد',
    icon: '☕',
    colorValue: 0xFFED8B00,
    levels: [
      Level(
        id: 'java_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات جافا',
        lessons: [
          Lesson(
            id: 'java_b1',
            title: 'Introduction to Java',
            titleAr: 'مقدمة إلى جافا',
            content: 'Java is platform-independent.',
            contentAr: 'جافا لغة كائنية التوجه مستقلة عن المنصة.\n\n```java\npublic class Hello {\n  public static void main(String[] args) {\n    System.out.println("مرحباً!");\n  }\n}\n```',
            codeExamples: ['System.out.println("Hello");'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_java_b1',
              title: 'اختبار مقدمة',
              questions: [
                Question(id: 'q1', question: 'What is JVM?', questionAr: 'ما هي JVM؟', options: ['Java Virtual Machine', 'Java Variable Method'], optionsAr: ['Java Virtual Machine', 'Java Variable Method'], correctIndex: 0, explanation: 'Java Virtual Machine', explanationAr: 'آلة جافا الافتراضية'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'java_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة',
        lessons: [
          Lesson(
            id: 'java_i1',
            title: 'Classes and Objects',
            titleAr: 'الكلاسات والكائنات',
            content: 'OOP basics.',
            contentAr: '```java\npublic class Person {\n  private String name;\n  public Person(String name) { this.name = name; }\n}\n```',
            codeExamples: ['Person p = new Person("أحمد");'],
            durationMinutes: 14,
            quiz: Quiz(
              id: 'quiz_java_i1',
              title: 'اختبار الكلاسات',
              questions: [
                Question(id: 'q1', question: 'Create object?', questionAr: 'إنشاء كائن؟', options: ['Person p = Person()', 'Person p = new Person()'], optionsAr: ['Person p = Person()', 'Person p = new Person()'], correctIndex: 1, explanation: 'new', explanationAr: 'new'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'java_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'java_a1',
            title: 'Inheritance',
            titleAr: 'الوراثة',
            content: 'extends and interfaces.',
            contentAr: '```java\nclass Dog extends Animal {\n  @Override\n  void sound() { System.out.println("نباح"); }\n}\n```',
            codeExamples: ['interface Drawable { void draw(); }'],
            durationMinutes: 16,
            quiz: Quiz(
              id: 'quiz_java_a1',
              title: 'اختبار الوراثة',
              questions: [
                Question(id: 'q1', question: 'Multiple interfaces?', questionAr: 'عدة واجهات؟', options: ['Yes', 'No'], optionsAr: ['نعم', 'لا'], correctIndex: 0, explanation: 'Yes', explanationAr: 'نعم'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
  ProgrammingLanguage(
    id: 'sql',
    name: 'SQL',
    nameAr: 'إس كيو إل',
    description: 'لغة الاستعلام لقواعد البيانات',
    icon: '🗄️',
    colorValue: 0xFF336791,
    levels: [
      Level(
        id: 'sql_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات SQL',
        lessons: [
          Lesson(
            id: 'sql_b1',
            title: 'Introduction to SQL',
            titleAr: 'مقدمة إلى SQL',
            content: 'Structured Query Language.',
            contentAr: 'SQL لغة الاستعلام القياسية.\n\n```sql\nSELECT * FROM users;\n```',
            codeExamples: ['SELECT name FROM users WHERE age > 18;'],
            durationMinutes: 9,
            quiz: Quiz(
              id: 'quiz_sql_b1',
              title: 'اختبار مقدمة',
              questions: [
                Question(id: 'q1', question: 'SQL stands for?', questionAr: 'ماذا تعني SQL؟', options: ['Simple Query Language', 'Structured Query Language'], optionsAr: ['Simple Query Language', 'Structured Query Language'], correctIndex: 1, explanation: 'Structured Query Language', explanationAr: 'Structured Query Language'),
              ],
            ),
          ),
          Lesson(
            id: 'sql_b2',
            title: 'SELECT and WHERE',
            titleAr: 'SELECT و WHERE',
            content: 'Querying data.',
            contentAr: '```sql\nSELECT name, email FROM users\nWHERE age >= 18\nORDER BY name;\n```',
            codeExamples: ['SELECT * FROM products WHERE price BETWEEN 10 AND 100;'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_sql_b2',
              title: 'اختبار SELECT',
              questions: [
                Question(id: 'q1', question: 'Filter rows with?', questionAr: 'تصفية الصفوف بـ؟', options: ['SELECT', 'WHERE', 'FROM'], optionsAr: ['SELECT', 'WHERE', 'FROM'], correctIndex: 1, explanation: 'WHERE', explanationAr: 'WHERE'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'sql_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة',
        lessons: [
          Lesson(
            id: 'sql_i1',
            title: 'JOINs',
            titleAr: 'الربط بين الجداول',
            content: 'Combining tables.',
            contentAr: '```sql\nSELECT u.name, o.total\nFROM users u\nINNER JOIN orders o ON u.id = o.user_id;\n```',
            codeExamples: ['SELECT * FROM employees e LEFT JOIN departments d ON e.dept_id = d.id;'],
            durationMinutes: 14,
            quiz: Quiz(
              id: 'quiz_sql_i1',
              title: 'اختبار JOIN',
              questions: [
                Question(id: 'q1', question: 'Matching rows only?', questionAr: 'الصفوف المتطابقة فقط؟', options: ['LEFT JOIN', 'INNER JOIN'], optionsAr: ['LEFT JOIN', 'INNER JOIN'], correctIndex: 1, explanation: 'INNER JOIN', explanationAr: 'INNER JOIN'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'sql_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'sql_a1',
            title: 'Aggregations',
            titleAr: 'الدوال التجميعية',
            content: 'GROUP BY and HAVING.',
            contentAr: '```sql\nSELECT department, AVG(salary)\nFROM employees\nGROUP BY department\nHAVING AVG(salary) > 5000;\n```',
            codeExamples: ['SELECT COUNT(*) FROM users;'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_sql_a1',
              title: 'اختبار التجميع',
              questions: [
                Question(id: 'q1', question: 'Filter after GROUP BY?', questionAr: 'تصفية بعد GROUP BY؟', options: ['WHERE', 'HAVING'], optionsAr: ['WHERE', 'HAVING'], correctIndex: 1, explanation: 'HAVING', explanationAr: 'HAVING'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
];
