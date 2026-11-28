import '../models/models.dart';

final List<ProgrammingLanguage> allLanguages = [
  // ==================== DART ====================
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
            content: 'Dart is a client-optimized language.',
            contentAr: 'دارت هي لغة برمجة محسّنة للعملاء لتطوير تطبيقات سريعة على أي منصة.\nتم تطويرها بواسطة جوجل وهي اللغة الأساسية وراء إطار عمل Flutter.\n\n**لماذا دارت؟**\n- سهلة التعلم\n- أداء عالي\n- null-safety مدمج\n\n**أول برنامج:**\n```dart\nvoid main() {\n  print(\'مرحباً بالعالم!\');\n}\n```',
            codeExamples: ["void main() {\n  print('Hello, World!');\n}"],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_dart_b1',
              title: 'اختبار مقدمة دارت',
              questions: [
                Question(id: 'q1', question: 'Who developed Dart?', questionAr: 'من طور لغة دارت؟', options: ['Microsoft', 'Google', 'Apple', 'Facebook'], optionsAr: ['مايكروسوفت', 'جوجل', 'آبل', 'فيسبوك'], correctIndex: 1, explanation: 'Google developed Dart.', explanationAr: 'تم تطوير دارت بواسطة جوجل.'),
                Question(id: 'q2', question: 'Main use of Dart?', questionAr: 'الاستخدام الرئيسي لدارت؟', options: ['Servers', 'Flutter apps', 'Games only', 'Databases'], optionsAr: ['خوادم', 'تطبيقات Flutter', 'ألعاب فقط', 'قواعد بيانات'], correctIndex: 1, explanation: 'Primarily with Flutter.', explanationAr: 'تستخدم بشكل أساسي مع Flutter.'),
                Question(id: 'q3', question: 'Entry point of Dart program?', questionAr: 'نقطة الدخول في برنامج دارت؟', options: ['start()', 'main()', 'run()', 'init()'], optionsAr: ['start()', 'main()', 'run()', 'init()'], correctIndex: 1, explanation: 'main() is the entry point.', explanationAr: 'دالة main() هي نقطة الدخول.'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b2',
            title: 'Variables and Data Types',
            titleAr: 'المتغيرات وأنواع البيانات',
            content: 'Variables, var, final, const in Dart.',
            contentAr: 'في دارت يمكنك تعريف المتغيرات بعدة طرق:\n\n**var** - يستنتج النوع تلقائياً\n**final** - قيمة ثابتة مرة واحدة\n**const** - ثابت وقت الترجمة\n\n```dart\nvar name = \'أحمد\';\nint age = 25;\nfinal city = \'الرياض\';\nconst pi = 3.14;\n```',
            codeExamples: ["var name = 'Ahmed';\nint age = 25;\nfinal city = 'Riyadh';\nconst pi = 3.14;"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Which makes a compile-time constant?', questionAr: 'أي كلمة تجعل ثابتاً وقت الترجمة؟', options: ['var', 'final', 'const', 'late'], optionsAr: ['var', 'final', 'const', 'late'], correctIndex: 2, explanation: 'const is compile-time.', explanationAr: 'const للثوابت وقت الترجمة.'),
                Question(id: 'q2', question: 'Type of var x = 10?', questionAr: 'نوع var x = 10؟', options: ['String', 'double', 'int', 'dynamic'], optionsAr: ['String', 'double', 'int', 'dynamic'], correctIndex: 2, explanation: 'Inferred as int.', explanationAr: 'يُستنتج كـ int.'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b3',
            title: 'Functions',
            titleAr: 'الدوال',
            content: 'Defining functions in Dart.',
            contentAr: 'الدوال في دارت مرنة:\n\n```dart\nint add(int a, int b) => a + b;\n\nvoid greet({required String name, int age = 18}) {\n  print(\'\$name is \$age\');\n}\n```',
            codeExamples: ["int multiply(int a, int b) => a * b;\nprint(multiply(4, 5));"],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_dart_b3',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'What does => mean?', questionAr: 'ماذا تعني => ؟', options: ['Assignment', 'Arrow function', 'Comparison', 'Null check'], optionsAr: ['تعيين', 'دالة سهم', 'مقارنة', 'فحص null'], correctIndex: 1, explanation: 'Short return syntax.', explanationAr: 'صيغة إرجاع مختصرة.'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b4',
            title: 'Control Flow',
            titleAr: 'التحكم في التدفق',
            content: 'if, switch, loops.',
            contentAr: '```dart\nif (age >= 18) print(\'بالغ\');\n\nfor (var i = 0; i < 5; i++) print(i);\n\nfor (var item in list) print(item);\n```',
            codeExamples: ["for (int i = 1; i <= 5; i++) {\n  print('العدد: \$i');\n}"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_b4',
              title: 'اختبار التحكم',
              questions: [
                Question(id: 'q1', question: 'Best loop for a list?', questionAr: 'أفضل حلقة للقائمة؟', options: ['while', 'for-in', 'do-while', 'goto'], optionsAr: ['while', 'for-in', 'do-while', 'goto'], correctIndex: 1, explanation: 'for-in is ideal.', explanationAr: 'for-in مثالية.'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'dart_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'المفاهيم المتوسطة في دارت',
        lessons: [
          Lesson(
            id: 'dart_i1',
            title: 'OOP in Dart',
            titleAr: 'البرمجة الكائنية',
            content: 'Classes and inheritance.',
            contentAr: '```dart\nclass Person {\n  String name;\n  Person(this.name);\n}\n\nclass Student extends Person {\n  Student(String name) : super(name);\n}\n```',
            codeExamples: ["class Car {\n  String brand;\n  Car(this.brand);\n}"],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_dart_i1',
              title: 'اختبار OOP',
              questions: [
                Question(id: 'q1', question: 'Inheritance keyword?', questionAr: 'كلمة الوراثة؟', options: ['implements', 'extends', 'inherits', 'with'], optionsAr: ['implements', 'extends', 'inherits', 'with'], correctIndex: 1, explanation: 'extends', explanationAr: 'extends'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_i2',
            title: 'Collections & Null Safety',
            titleAr: 'المجموعات و Null Safety',
            content: 'Lists, Maps, null safety.',
            contentAr: '```dart\nList<String> fruits = [\'تفاح\', \'موز\'];\nMap<String, int> ages = {\'أحمد\': 25};\nString? name;\nString value = name ?? \'مجهول\';\n```',
            codeExamples: ["List<int> nums = [1,2,3];\nMap<String, dynamic> user = {'name': 'Ali'};"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_i2',
              title: 'اختبار Null Safety',
              questions: [
                Question(id: 'q1', question: 'Nullable String syntax?', questionAr: 'صيغة String قابل لـ null؟', options: ['String!', 'String?', 'String*', 'nullable String'], optionsAr: ['String!', 'String?', 'String*', 'nullable String'], correctIndex: 1, explanation: 'String?', explanationAr: 'String?'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_i3',
            title: 'Generics & Mixins',
            titleAr: 'Generics و Mixins',
            content: 'Reusable code.',
            contentAr: '```dart\nclass Box<T> { T value; Box(this.value); }\nmixin Logger { void log(String m) => print(m); }\nclass MyClass with Logger {}\n```',
            codeExamples: ["class Stack<E> {\n  final List<E> _items = [];\n  void push(E i) => _items.add(i);\n}"],
            durationMinutes: 14,
            quiz: Quiz(
              id: 'quiz_dart_i3',
              title: 'اختبار Generics',
              questions: [
                Question(id: 'q1', question: 'Mixin keyword?', questionAr: 'كلمة Mixin؟', options: ['extends', 'implements', 'with', 'mixin'], optionsAr: ['extends', 'implements', 'with', 'mixin'], correctIndex: 2, explanation: 'with', explanationAr: 'with'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'dart_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة في دارت',
        lessons: [
          Lesson(
            id: 'dart_a1',
            title: 'Async Programming',
            titleAr: 'البرمجة غير المتزامنة',
            content: 'Futures, async/await, Streams.',
            contentAr: '```dart\nFuture<String> fetch() async {\n  await Future.delayed(Duration(seconds: 2));\n  return \'تم\';\n}\n\nStream<int> count() async* {\n  for (int i = 1; i <= 5; i++) yield i;\n}\n```',
            codeExamples: ["Future<void> main() async {\n  print(await fetch());\n}"],
            durationMinutes: 18,
            quiz: Quiz(
              id: 'quiz_dart_a1',
              title: 'اختبار Async',
              questions: [
                Question(id: 'q1', question: 'Keyword to wait for Future?', questionAr: 'كلمة انتظار Future؟', options: ['wait', 'await', 'async', 'then'], optionsAr: ['wait', 'await', 'async', 'then'], correctIndex: 1, explanation: 'await', explanationAr: 'await'),
                Question(id: 'q2', question: 'What does async* create?', questionAr: 'ماذا ينشئ async*؟', options: ['Future', 'Stream', 'Isolate', 'None'], optionsAr: ['Future', 'Stream', 'Isolate', 'لا شيء'], correctIndex: 1, explanation: 'Stream', explanationAr: 'Stream'),
              ],
            ),
          ),
          Lesson(
            id: 'dart_a2',
            title: 'Isolates',
            titleAr: 'Isolates والأداء',
            content: 'Parallel execution.',
            contentAr: 'Isolates وحدات تنفيذ مستقلة بدون ذاكرة مشتركة.\n\n```dart\nfinal result = await Isolate.run(() => heavyWork());\n```',
            codeExamples: ["Future<void> main() async {\n  final r = await Isolate.run(() => 42);\n  print(r);\n}"],
            durationMinutes: 16,
            quiz: Quiz(
              id: 'quiz_dart_a2',
              title: 'اختبار Isolates',
              questions: [
                Question(id: 'q1', question: 'Do Isolates share memory?', questionAr: 'هل تتشارك Isolates الذاكرة؟', options: ['Yes', 'No', 'Sometimes', 'Depends'], optionsAr: ['نعم', 'لا', 'أحياناً', 'يعتمد'], correctIndex: 1, explanation: 'No shared memory.', explanationAr: 'لا تتشارك الذاكرة.'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),

  // ==================== PYTHON ====================
  ProgrammingLanguage(
    id: 'python',
    name: 'Python',
    nameAr: 'بايثون',
    description: 'لغة برمجة قوية وسهلة التعلم، مثالية للمبتدئين وعلوم البيانات',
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
            content: 'Python basics.',
            contentAr: 'بايثون لغة عالية المستوى ومفسّرة.\n\n```python\nprint("مرحباً بالعالم!")\n```',
            codeExamples: ['print("Hello, World!")'],
            durationMinutes: 7,
            quiz: Quiz(
              id: 'quiz_py_b1',
              title: 'اختبار مقدمة بايثون',
              questions: [
                Question(id: 'q1', question: 'Is Python interpreted?', questionAr: 'هل بايثون مفسّرة؟', options: ['Compiled', 'Interpreted', 'Both', 'Neither'], optionsAr: ['مترجمة', 'مفسّرة', 'كلاهما', 'لا'], correctIndex: 1, explanation: 'Interpreted.', explanationAr: 'مفسّرة.'),
              ],
            ),
          ),
          Lesson(
            id: 'py_b2',
            title: 'Variables and Types',
            titleAr: 'المتغيرات والأنواع',
            content: 'Dynamic typing.',
            contentAr: '```python\nname = "أحمد"\nage = 25\nheight = 1.75\nis_student = True\n```',
            codeExamples: ['x = 10\ny = "Hello"\nz = [1, 2, 3]'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_py_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Need to declare types?', questionAr: 'هل يجب التصريح عن النوع؟', options: ['Yes', 'No', 'Sometimes', 'Only numbers'], optionsAr: ['نعم', 'لا', 'أحياناً', 'للأرقام فقط'], correctIndex: 1, explanation: 'Dynamic typing.', explanationAr: 'كتابة ديناميكية.'),
              ],
            ),
          ),
          Lesson(
            id: 'py_b3',
            title: 'Lists and Dictionaries',
            titleAr: 'القوائم والقواميس',
            content: 'Collections.',
            contentAr: '```python\nfruits = ["تفاح", "موز"]\nfruits.append("عنب")\nperson = {"name": "أحمد", "age": 25}\n```',
            codeExamples: ['nums = [1,2,3]\nprint(sum(nums))'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_py_b3',
              title: 'اختبار القوائم',
              questions: [
                Question(id: 'q1', question: 'Add to list?', questionAr: 'إضافة للقائمة؟', options: ['add()', 'append()', 'insert()', 'push()'], optionsAr: ['add()', 'append()', 'insert()', 'push()'], correctIndex: 1, explanation: 'append()', explanationAr: 'append()'),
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
            title: 'Functions and Modules',
            titleAr: 'الدوال والوحدات',
            content: 'Functions.',
            contentAr: '```python\ndef greet(name):\n    return f"مرحباً {name}"\n\nfrom math import sqrt\n```',
            codeExamples: ['def add(a, b):\n    return a + b'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_py_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'Define function keyword?', questionAr: 'كلمة تعريف الدالة؟', options: ['function', 'def', 'func', 'define'], optionsAr: ['function', 'def', 'func', 'define'], correctIndex: 1, explanation: 'def', explanationAr: 'def'),
              ],
            ),
          ),
          Lesson(
            id: 'py_i2',
            title: 'File Handling',
            titleAr: 'التعامل مع الملفات',
            content: 'Files.',
            contentAr: '```python\nwith open("file.txt", "w", encoding="utf-8") as f:\n    f.write("مرحباً")\n```',
            codeExamples: ['with open("data.txt") as f:\n    print(f.read())'],
            durationMinutes: 11,
            quiz: Quiz(
              id: 'quiz_py_i2',
              title: 'اختبار الملفات',
              questions: [
                Question(id: 'q1', question: 'Why use with?', questionAr: 'لماذا with؟', options: ['Faster', 'Auto close', 'Required', 'No reason'], optionsAr: ['أسرع', 'إغلاق تلقائي', 'مطلوب', 'لا سبب'], correctIndex: 1, explanation: 'Auto closes file.', explanationAr: 'تغلق الملف تلقائياً.'),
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
                Question(id: 'q1', question: 'Constructor method?', questionAr: 'دالة المُنشئ؟', options: ['__new__', '__init__', 'constructor', '__create__'], optionsAr: ['__new__', '__init__', 'constructor', '__create__'], correctIndex: 1, explanation: '__init__', explanationAr: '__init__'),
              ],
            ),
          ),
          Lesson(
            id: 'py_a2',
            title: 'Decorators & Generators',
            titleAr: 'الديكوراتور والمولدات',
            content: 'Advanced features.',
            contentAr: '```python\ndef count(n):\n    i = 1\n    while i <= n:\n        yield i\n        i += 1\n```',
            codeExamples: ['def squares(n):\n    for i in range(n):\n        yield i*i'],
            durationMinutes: 16,
            quiz: Quiz(
              id: 'quiz_py_a2',
              title: 'اختبار المولدات',
              questions: [
                Question(id: 'q1', question: 'Generator keyword?', questionAr: 'كلمة المولد؟', options: ['return', 'yield', 'generate', 'produce'], optionsAr: ['return', 'yield', 'generate', 'produce'], correctIndex: 1, explanation: 'yield', explanationAr: 'yield'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),

  // ==================== JAVASCRIPT ====================
  ProgrammingLanguage(
    id: 'javascript',
    name: 'JavaScript',
    nameAr: 'جافاسكريبت',
    description: 'لغة الويب الأساسية لبناء المواقع والتطبيقات التفاعلية',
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
            title: 'Introduction to JavaScript',
            titleAr: 'مقدمة إلى جافاسكريبت',
            content: 'JS basics.',
            contentAr: 'جافاسكريبت لغة الويب.\n\n```javascript\nconsole.log("مرحباً بالعالم!");\n```',
            codeExamples: ['console.log("Hello, World!");'],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_js_b1',
              title: 'اختبار مقدمة JS',
              questions: [
                Question(id: 'q1', question: 'Where does JS run?', questionAr: 'أين تعمل JS؟', options: ['Servers only', 'Browsers & Node.js', 'Mobile only', 'Databases'], optionsAr: ['خوادم فقط', 'متصفحات و Node.js', 'جوال فقط', 'قواعد بيانات'], correctIndex: 1, explanation: 'Browsers and Node.', explanationAr: 'المتصفحات و Node.js'),
              ],
            ),
          ),
          Lesson(
            id: 'js_b2',
            title: 'Variables',
            titleAr: 'المتغيرات',
            content: 'let, const, var.',
            contentAr: '```javascript\nlet name = "أحمد";\nconst age = 25;\n```',
            codeExamples: ['const PI = 3.14;\nlet count = 0;'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_js_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Block-scoped constant?', questionAr: 'ثابت محدود النطاق؟', options: ['var', 'let', 'const', 'static'], optionsAr: ['var', 'let', 'const', 'static'], correctIndex: 2, explanation: 'const', explanationAr: 'const'),
              ],
            ),
          ),
          Lesson(
            id: 'js_b3',
            title: 'Arrays and Objects',
            titleAr: 'المصفوفات والكائنات',
            content: 'Arrays & objects.',
            contentAr: '```javascript\nconst fruits = ["تفاح", "موز"];\nconst person = { name: "أحمد", age: 25 };\n```',
            codeExamples: ['const nums = [1,2,3];\nconst doubled = nums.map(n => n*2);'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_b3',
              title: 'اختبار المصفوفات',
              questions: [
                Question(id: 'q1', question: 'Add to end of array?', questionAr: 'إضافة لنهاية المصفوفة؟', options: ['push()', 'pop()', 'shift()', 'unshift()'], optionsAr: ['push()', 'pop()', 'shift()', 'unshift()'], correctIndex: 0, explanation: 'push()', explanationAr: 'push()'),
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
            title: 'Functions & Arrow Functions',
            titleAr: 'الدوال ودوال السهم',
            content: 'Functions.',
            contentAr: '```javascript\nconst add = (a, b) => a + b;\n```',
            codeExamples: ['const greet = name => `Hello \${name}`;'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(id: 'q1', question: 'Arrow function syntax?', questionAr: 'صيغة دالة السهم؟', options: ['function => {}', '() => {}', '=> function', 'arrow()'], optionsAr: ['function => {}', '() => {}', '=> function', 'arrow()'], correctIndex: 1, explanation: '() => {}', explanationAr: '() => {}'),
              ],
            ),
          ),
          Lesson(
            id: 'js_i2',
            title: 'DOM Manipulation',
            titleAr: 'التعامل مع DOM',
            content: 'DOM.',
            contentAr: '```javascript\nconst btn = document.querySelector("#myBtn");\nbtn.addEventListener("click", () => { ... });\n```',
            codeExamples: ['document.getElementById("title").textContent = "جديد";'],
            durationMinutes: 14,
            quiz: Quiz(
              id: 'quiz_js_i2',
              title: 'اختبار DOM',
              questions: [
                Question(id: 'q1', question: 'Select by ID?', questionAr: 'اختيار بـ ID؟', options: ['querySelector', 'getElementById', 'getElementsByClass', 'find'], optionsAr: ['querySelector', 'getElementById', 'getElementsByClass', 'find'], correctIndex: 1, explanation: 'getElementById', explanationAr: 'getElementById'),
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
            title: 'Promises & Async/Await',
            titleAr: 'الوعود و Async/Await',
            content: 'Async JS.',
            contentAr: '```javascript\nasync function fetchData() {\n  const res = await fetch(url);\n  return res.json();\n}\n```',
            codeExamples: ['const data = await fetch("/api").then(r => r.json());'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_js_a1',
              title: 'اختبار Async',
              questions: [
                Question(id: 'q1', question: 'What does await do?', questionAr: 'ماذا يفعل await؟', options: ['Creates promise', 'Waits for promise', 'Rejects', 'Nothing'], optionsAr: ['ينشئ وعداً', 'ينتظر الوعد', 'يرفض', 'لا شيء'], correctIndex: 1, explanation: 'Waits for resolution.', explanationAr: 'ينتظر حل الوعد.'),
              ],
            ),
          ),
          Lesson(
            id: 'js_a2',
            title: 'ES6 Modules',
            titleAr: 'الوحدات (ES6)',
            content: 'Import/export.',
            contentAr: '```javascript\nexport const add = (a, b) => a + b;\nimport { add } from \'./math.js\';\n```',
            codeExamples: ['export default function multiply(a, b) { return a * b; }'],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_a2',
              title: 'اختبار الوحدات',
              questions: [
                Question(id: 'q1', question: 'Default export?', questionAr: 'تصدير افتراضي؟', options: ['export value', 'export default value', 'module.exports', 'export *'], optionsAr: ['export value', 'export default value', 'module.exports', 'export *'], correctIndex: 1, explanation: 'export default', explanationAr: 'export default'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),

  // ==================== JAVA ====================
  ProgrammingLanguage(
    id: 'java',
    name: 'Java',
    nameAr: 'جافا',
    description: 'لغة قوية ومنظمة تستخدم في تطبيقات المؤسسات والأندرويد',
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
            content: 'Java basics.',
            contentAr: 'جافا لغة كائنية التوجه مستقلة عن المنصة.\n\n```java\npublic class Hello {\n  public static void main(String[] args) {\n    System.out.println("مرحباً!");\n  }\n}\n```',
            codeExamples: ['System.out.println("Hello");'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_java_b1',
              title: 'اختبار مقدمة جافا',
              questions: [
                Question(id: 'q1', question: 'What is JVM?', questionAr: 'ما هي JVM؟', options: ['Java Virtual Machine', 'Java Variable Method', 'Just Virtual Memory', 'Java Version Manager'], optionsAr: ['Java Virtual Machine', 'Java Variable Method', 'Just Virtual Memory', 'Java Version Manager'], correctIndex: 0, explanation: 'Java Virtual Machine.', explanationAr: 'آلة جافا الافتراضية.'),
              ],
            ),
          ),
          Lesson(
            id: 'java_b2',
            title: 'Variables and Types',
            titleAr: 'المتغيرات والأنواع',
            content: 'Primitive types.',
            contentAr: '```java\nint age = 25;\ndouble salary = 5000.5;\nboolean active = true;\nString name = "أحمد";\n```',
            codeExamples: ['int x = 10;\ndouble y = 3.14;'],
            durationMinutes: 11,
            quiz: Quiz(
              id: 'quiz_java_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(id: 'q1', question: 'Primitive type?', questionAr: 'نوع بدائي؟', options: ['String', 'int', 'ArrayList', 'Object'], optionsAr: ['String', 'int', 'ArrayList', 'Object'], correctIndex: 1, explanation: 'int is primitive.', explanationAr: 'int نوع بدائي.'),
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
                Question(id: 'q1', question: 'Create object?', questionAr: 'إنشاء كائن؟', options: ['Person p = Person()', 'Person p = new Person()', 'create Person', 'Person p'], optionsAr: ['Person p = Person()', 'Person p = new Person()', 'create Person', 'Person p'], correctIndex: 1, explanation: 'new keyword.', explanationAr: 'كلمة new.'),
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
            title: 'Inheritance & Interfaces',
            titleAr: 'الوراثة والواجهات',
            content: 'Advanced OOP.',
            contentAr: '```java\nclass Dog extends Animal implements Drawable {\n  @Override\n  void sound() { System.out.println("نباح"); }\n}\n```',
            codeExamples: ['interface Drawable { void draw(); }'],
            durationMinutes: 16,
            quiz: Quiz(
              id: 'quiz_java_a1',
              title: 'اختبار الوراثة',
              questions: [
                Question(id: 'q1', question: 'Multiple interfaces?', questionAr: 'عدة واجهات؟', options: ['Yes', 'No', 'Only two', 'Only abstract'], optionsAr: ['نعم', 'لا', 'اثنتان فقط', 'abstract فقط'], correctIndex: 0, explanation: 'Yes, multiple interfaces.', explanationAr: 'نعم، عدة واجهات.'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),

  // ==================== C++ ====================
  ProgrammingLanguage(
    id: 'cpp',
    name: 'C++',
    nameAr: 'سي بلس بلس',
    description: 'لغة قوية عالية الأداء تستخدم في الألعاب والأنظمة',
    icon: '⚙️',
    colorValue: 0xFF00599C,
    levels: [
      Level(
        id: 'cpp_beginner',
        name: 'Beginner',
        nameAr: 'مبتدئ',
        description: 'أساسيات C++',
        lessons: [
          Lesson(
            id: 'cpp_b1',
            title: 'Introduction to C++',
            titleAr: 'مقدمة إلى C++',
            content: 'C++ basics.',
            contentAr: '```cpp\n#include <iostream>\nusing namespace std;\nint main() {\n  cout << "مرحباً!" << endl;\n  return 0;\n}\n```',
            codeExamples: ['#include <iostream>\nint main() { std::cout << "Hello"; return 0; }'],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_cpp_b1',
              title: 'اختبار مقدمة C++',
              questions: [
                Question(id: 'q1', question: 'I/O header?', questionAr: 'هيدر الإدخال/الإخراج؟', options: ['<stdio.h>', '<iostream>', '<io>', '<stream>'], optionsAr: ['<stdio.h>', '<iostream>', '<io>', '<stream>'], correctIndex: 1, explanation: '<iostream>', explanationAr: '<iostream>'),
              ],
            ),
          ),
          Lesson(
            id: 'cpp_b2',
            title: 'Variables and Pointers',
            titleAr: 'المتغيرات والمؤشرات',
            content: 'Pointers.',
            contentAr: '```cpp\nint x = 10;\nint* ptr = &x;\ncout << *ptr;\n```',
            codeExamples: ['int num = 42;\nint* p = &num;'],
            durationMinutes: 14,
            quiz: Quiz(
              id: 'quiz_cpp_b2',
              title: 'اختبار المؤشرات',
              questions: [
                Question(id: 'q1', question: 'What does & do?', questionAr: 'ماذا يفعل &؟', options: ['Dereference', 'Get address', 'Logical AND', 'Nothing'], optionsAr: ['إلغاء المرجع', 'الحصول على العنوان', 'AND منطقي', 'لا شيء'], correctIndex: 1, explanation: 'Gets address.', explanationAr: 'يحصل على العنوان.'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'cpp_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة',
        lessons: [
          Lesson(
            id: 'cpp_i1',
            title: 'Classes and Objects',
            titleAr: 'الكلاسات والكائنات',
            content: 'OOP in C++.',
            contentAr: '```cpp\nclass Person {\nprivate:\n  std::string name;\npublic:\n  Person(std::string n) : name(n) {}\n};\n```',
            codeExamples: ['Person p("أحمد");'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_cpp_i1',
              title: 'اختبار الكلاسات',
              questions: [
                Question(id: 'q1', question: 'Default access in class?', questionAr: 'الوصول الافتراضي في الكلاس؟', options: ['public', 'private', 'protected', 'internal'], optionsAr: ['public', 'private', 'protected', 'internal'], correctIndex: 1, explanation: 'private', explanationAr: 'private'),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'cpp_advanced',
        name: 'Advanced',
        nameAr: 'متقدم',
        description: 'مواضيع متقدمة',
        lessons: [
          Lesson(
            id: 'cpp_a1',
            title: 'Templates & STL',
            titleAr: 'القوالب و STL',
            content: 'Generic programming.',
            contentAr: '```cpp\ntemplate <typename T>\nT max(T a, T b) { return a > b ? a : b; }\n\nstd::vector<int> nums = {1,2,3};\n```',
            codeExamples: ['std::vector<std::string> names;\nnames.push_back("أحمد");'],
            durationMinutes: 16,
            quiz: Quiz(
              id: 'quiz_cpp_a1',
              title: 'اختبار STL',
              questions: [
                Question(id: 'q1', question: 'STL means?', questionAr: 'ماذا تعني STL؟', options: ['Standard Type Library', 'Standard Template Library', 'Simple Template List', 'System Type'], optionsAr: ['Standard Type Library', 'Standard Template Library', 'Simple Template List', 'System Type'], correctIndex: 1, explanation: 'Standard Template Library.', explanationAr: 'مكتبة القوالب القياسية.'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),

  // ==================== SQL ====================
  ProgrammingLanguage(
    id: 'sql',
    name: 'SQL',
    nameAr: 'إس كيو إل',
    description: 'لغة الاستعلام القياسية للتعامل مع قواعد البيانات',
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
            content: 'SQL basics.',
            contentAr: 'SQL لغة الاستعلام القياسية لقواعد البيانات.\n\nأوامر أساسية: SELECT, INSERT, UPDATE, DELETE',
            codeExamples: ['SELECT * FROM users;', 'SELECT name FROM users WHERE age > 18;'],
            durationMinutes: 9,
            quiz: Quiz(
              id: 'quiz_sql_b1',
              title: 'اختبار مقدمة SQL',
              questions: [
                Question(id: 'q1', question: 'SQL stands for?', questionAr: 'ماذا تعني SQL؟', options: ['Simple Query Language', 'Structured Query Language', 'Standard Question Language', 'System Query'], optionsAr: ['Simple Query Language', 'Structured Query Language', 'Standard Question Language', 'System Query'], correctIndex: 1, explanation: 'Structured Query Language.', explanationAr: 'Structured Query Language.'),
              ],
            ),
          ),
          Lesson(
            id: 'sql_b2',
            title: 'SELECT and WHERE',
            titleAr: 'SELECT و WHERE',
            content: 'Querying data.',
            contentAr: '```sql\nSELECT name, email FROM users\nWHERE age >= 18\nORDER BY name ASC;\n```',
            codeExamples: ["SELECT * FROM products WHERE price BETWEEN 10 AND 100;"],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_sql_b2',
              title: 'اختبار SELECT',
              questions: [
                Question(id: 'q1', question: 'Which filters rows?', questionAr: 'أي جملة تصفي الصفوف؟', options: ['SELECT', 'FROM', 'WHERE', 'ORDER BY'], optionsAr: ['SELECT', 'FROM', 'WHERE', 'ORDER BY'], correctIndex: 2, explanation: 'WHERE', explanationAr: 'WHERE'),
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
                Question(id: 'q1', question: 'JOIN for matching rows only?', questionAr: 'JOIN للمتطابق فقط؟', options: ['LEFT JOIN', 'RIGHT JOIN', 'INNER JOIN', 'FULL JOIN'], optionsAr: ['LEFT JOIN', 'RIGHT JOIN', 'INNER JOIN', 'FULL JOIN'], correctIndex: 2, explanation: 'INNER JOIN', explanationAr: 'INNER JOIN'),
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
            title: 'Aggregations & Subqueries',
            titleAr: 'الدوال التجميعية والاستعلامات الفرعية',
            content: 'GROUP BY, HAVING, subqueries.',
            contentAr: '```sql\nSELECT department, AVG(salary)\nFROM employees\nGROUP BY department\nHAVING AVG(salary) > 5000;\n```',
            codeExamples: ['SELECT COUNT(*) FROM users;\nSELECT MAX(price) FROM products;'],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_sql_a1',
              title: 'اختبار التجميع',
              questions: [
                Question(id: 'q1', question: 'Filter after GROUP BY?', questionAr: 'تصفية بعد GROUP BY؟', options: ['WHERE', 'HAVING', 'GROUP BY', 'ORDER BY'], optionsAr: ['WHERE', 'HAVING', 'GROUP BY', 'ORDER BY'], correctIndex: 1, explanation: 'HAVING', explanationAr: 'HAVING'),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
];
