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
            content: 'Dart is a client-optimized language for developing fast apps on any platform. It is developed by Google and is the language behind Flutter.',
            contentAr: '''
دارت هي لغة برمجة محسّنة للعملاء لتطوير تطبيقات سريعة على أي منصة.
تم تطويرها بواسطة جوجل وهي اللغة الأساسية وراء إطار عمل Flutter.

**لماذا دارت؟**
- سهلة التعلم
- أداء عالي
- تدعم البرمجة الكائنية والوظيفية
- null-safety مدمج

**أول برنامج:**
```dart
void main() {
  print('مرحباً بالعالم!');
}
```
''',
            codeExamples: [
              "void main() {\n  print('Hello, World!');\n}",
              "void main() {\n  print('مرحباً بالعالم!');\n}",
            ],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_dart_b1',
              title: 'اختبار مقدمة دارت',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Who developed the Dart language?',
                  questionAr: 'من طور لغة دارت؟',
                  options: ['Microsoft', 'Google', 'Apple', 'Facebook'],
                  optionsAr: ['مايكروسوفت', 'جوجل', 'آبل', 'فيسبوك'],
                  correctIndex: 1,
                  explanation: 'Dart was developed by Google.',
                  explanationAr: 'تم تطوير دارت بواسطة جوجل.',
                ),
                Question(
                  id: 'q2',
                  question: 'What is the main use of Dart?',
                  questionAr: 'ما هو الاستخدام الرئيسي لدارت؟',
                  options: [
                    'Web servers only',
                    'Flutter apps',
                    'Game development only',
                    'Database management'
                  ],
                  optionsAr: [
                    'خوادم الويب فقط',
                    'تطبيقات Flutter',
                    'تطوير الألعاب فقط',
                    'إدارة قواعد البيانات'
                  ],
                  correctIndex: 1,
                  explanation: 'Dart is primarily used with Flutter.',
                  explanationAr: 'دارت تستخدم بشكل أساسي مع Flutter.',
                ),
                Question(
                  id: 'q3',
                  question: 'What is the entry point of a Dart program?',
                  questionAr: 'ما هي نقطة الدخول في برنامج دارت؟',
                  options: ['start()', 'main()', 'run()', 'init()'],
                  optionsAr: ['start()', 'main()', 'run()', 'init()'],
                  correctIndex: 1,
                  explanation: 'The main() function is the entry point.',
                  explanationAr: 'دالة main() هي نقطة الدخول.',
                ),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b2',
            title: 'Variables and Data Types',
            titleAr: 'المتغيرات وأنواع البيانات',
            content: 'Learn about variables, var, final, const, and basic data types in Dart.',
            contentAr: '''
في دارت، يمكنك تعريف المتغيرات بعدة طرق:

**1. var** - يستنتج النوع تلقائياً
```dart
var name = 'أحمد';
```

**2. تحديد النوع صراحة**
```dart
String name = 'أحمد';
int age = 25;
double height = 1.75;
bool isStudent = true;
```

**3. final و const**
- final: قيمة ثابتة مرة واحدة (تُحسب وقت التشغيل)
- const: قيمة ثابتة وقت الترجمة

```dart
final city = 'الرياض';
const pi = 3.14;
```

**الأنواع الأساسية:**
- int → أعداد صحيحة
- double → أعداد عشرية
- String → نصوص
- bool → منطقي (true/false)
- List → قوائم
- Map → خرائط
''',
            codeExamples: [
              "var name = 'Ahmed';\nint age = 25;\ndouble score = 95.5;\nbool isActive = true;",
              "final name = 'سارة';\nconst maxScore = 100;",
            ],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Which keyword makes a variable immutable at compile time?',
                  questionAr: 'أي كلمة مفتاحية تجعل المتغير غير قابل للتغيير وقت الترجمة؟',
                  options: ['var', 'final', 'const', 'late'],
                  optionsAr: ['var', 'final', 'const', 'late'],
                  correctIndex: 2,
                  explanation: 'const is for compile-time constants.',
                  explanationAr: 'const تستخدم للثوابت وقت الترجمة.',
                ),
                Question(
                  id: 'q2',
                  question: 'What is the type of: var x = 10;',
                  questionAr: 'ما هو نوع: var x = 10;',
                  options: ['String', 'double', 'int', 'dynamic'],
                  optionsAr: ['String', 'double', 'int', 'dynamic'],
                  correctIndex: 2,
                  explanation: 'Dart infers it as int.',
                  explanationAr: 'دارت تستنتج أنه int.',
                ),
                Question(
                  id: 'q3',
                  question: 'Can you change a final variable after assignment?',
                  questionAr: 'هل يمكن تغيير متغير final بعد تعيينه؟',
                  options: ['Yes', 'No', 'Only once', 'Depends on type'],
                  optionsAr: ['نعم', 'لا', 'مرة واحدة فقط', 'يعتمد على النوع'],
                  correctIndex: 1,
                  explanation: 'final variables cannot be reassigned.',
                  explanationAr: 'لا يمكن إعادة تعيين متغيرات final.',
                ),
              ],
            ),
          ),
          Lesson(
            id: 'dart_b3',
            title: 'Functions',
            titleAr: 'الدوال',
            content: 'How to define and use functions in Dart.',
            contentAr: '''
الدوال في دارت مرنة جداً.

**دالة عادية:**
```dart
int add(int a, int b) {
  return a + b;
}
```

**دالة مختصرة (Arrow):**
```dart
int add(int a, int b) => a + b;
```

**معلمات اختيارية:**
```dart
void greet(String name, [String? title]) {
  print('مرحباً \$title \$name');
}
```

**معلمات مسماة:**
```dart
void createUser({required String name, int age = 18}) {
  print('\$name is \$age years old');
}
```
''',
            codeExamples: [
              "int multiply(int a, int b) => a * b;\n\nvoid main() {\n  print(multiply(4, 5)); // 20\n}",
            ],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_dart_b3',
              title: 'اختبار الدوال',
              questions: [
                Question(
                  id: 'q1',
                  question: 'What does => mean in Dart?',
                  questionAr: 'ماذا تعني => في دارت؟',
                  options: [
                    'Assignment',
                    'Arrow function (short return)',
                    'Comparison',
                    'Null check'
                  ],
                  optionsAr: [
                    'تعيين',
                    'دالة سهم (إرجاع مختصر)',
                    'مقارنة',
                    'فحص null'
                  ],
                  correctIndex: 1,
                  explanation: '=> is for single-expression functions.',
                  explanationAr: '=> تستخدم للدوال ذات التعبير الواحد.',
                ),
                Question(
                  id: 'q2',
                  question: 'How do you define a required named parameter?',
                  questionAr: 'كيف تعرف معلمة مسماة مطلوبة؟',
                  options: [
                    'required name',
                    '{required String name}',
                    '[required name]',
                    'name!'
                  ],
                  optionsAr: [
                    'required name',
                    '{required String name}',
                    '[required name]',
                    'name!'
                  ],
                  correctIndex: 1,
                  explanation: 'Use {required Type name}',
                  explanationAr: 'استخدم {required Type name}',
                ),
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
            title: 'Object-Oriented Programming',
            titleAr: 'البرمجة الكائنية',
            content: 'Classes, objects, inheritance, and polymorphism in Dart.',
            contentAr: '''
دارت تدعم البرمجة الكائنية بشكل كامل.

**تعريف كلاس:**
```dart
class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void introduce() {
    print('أنا \$name وعمري \$age');
  }
}
```

**الوراثة:**
```dart
class Student extends Person {
  String university;

  Student(String name, int age, this.university) 
      : super(name, age);
}
```
''',
            codeExamples: [
              "class Car {\n  String brand;\n  Car(this.brand);\n  void drive() => print('\$brand is driving');\n}",
            ],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_dart_i1',
              title: 'اختبار OOP',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Which keyword is used for inheritance in Dart?',
                  questionAr: 'أي كلمة مفتاحية تستخدم للوراثة في دارت؟',
                  options: ['implements', 'extends', 'inherits', 'with'],
                  optionsAr: ['implements', 'extends', 'inherits', 'with'],
                  correctIndex: 1,
                  explanation: 'extends is used for inheritance.',
                  explanationAr: 'extends تستخدم للوراثة.',
                ),
                Question(
                  id: 'q2',
                  question: 'What is the purpose of super in a constructor?',
                  questionAr: 'ما هو الغرض من super في المُنشئ؟',
                  options: [
                    'Call parent constructor',
                    'Create new object',
                    'Delete object',
                    'None'
                  ],
                  optionsAr: [
                    'استدعاء مُنشئ الأب',
                    'إنشاء كائن جديد',
                    'حذف الكائن',
                    'لا شيء'
                  ],
                  correctIndex: 0,
                  explanation: 'super calls the parent class constructor.',
                  explanationAr: 'super تستدعي مُنشئ الكلاس الأب.',
                ),
              ],
            ),
          ),
          Lesson(
            id: 'dart_i2',
            title: 'Collections & Null Safety',
            titleAr: 'المجموعات و Null Safety',
            content: 'Lists, Maps, Sets and null safety features.',
            contentAr: '''
**القوائم (List):**
```dart
List<String> fruits = ['تفاح', 'موز', 'برتقال'];
fruits.add('عنب');
```

**الخرائط (Map):**
```dart
Map<String, int> ages = {
  'أحمد': 25,
  'سارة': 22,
};
```

**Null Safety:**
```dart
String? nullableName; // يمكن أن يكون null
String name = nullableName ?? 'مجهول';
```
''',
            codeExamples: [
              "List<int> numbers = [1, 2, 3];\nMap<String, dynamic> user = {'name': 'Ali', 'age': 30};",
            ],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_dart_i2',
              title: 'اختبار المجموعات',
              questions: [
                Question(
                  id: 'q1',
                  question: 'How do you declare a nullable String?',
                  questionAr: 'كيف تعلن عن String قابل لـ null؟',
                  options: ['String!', 'String?', 'String*', 'nullable String'],
                  optionsAr: ['String!', 'String?', 'String*', 'nullable String'],
                  correctIndex: 1,
                  explanation: 'Use String? for nullable.',
                  explanationAr: 'استخدم String? للقيم القابلة لـ null.',
                ),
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
            content: 'Futures, async/await, and Streams.',
            contentAr: '''
**Future و async/await:**
```dart
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'البيانات جاهزة';
}

void main() async {
  print(await fetchData());
}
```

**Streams:**
```dart
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    yield i;
    await Future.delayed(Duration(seconds: 1));
  }
}
```
''',
            codeExamples: [
              "Future<void> main() async {\n  final data = await fetchUser();\n  print(data);\n}",
            ],
            durationMinutes: 18,
            quiz: Quiz(
              id: 'quiz_dart_a1',
              title: 'اختبار Async',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Which keyword is used to wait for a Future?',
                  questionAr: 'أي كلمة مفتاحية تستخدم لانتظار Future؟',
                  options: ['wait', 'await', 'async', 'then'],
                  optionsAr: ['wait', 'await', 'async', 'then'],
                  correctIndex: 1,
                  explanation: 'await pauses until the Future completes.',
                  explanationAr: 'await توقف التنفيذ حتى يكتمل الـ Future.',
                ),
                Question(
                  id: 'q2',
                  question: 'What does async* create?',
                  questionAr: 'ماذا ينشئ async*؟',
                  options: ['Future', 'Stream', 'Isolate', 'Generator only'],
                  optionsAr: ['Future', 'Stream', 'Isolate', 'مولد فقط'],
                  correctIndex: 1,
                  explanation: 'async* is used to create Streams.',
                  explanationAr: 'async* يستخدم لإنشاء Streams.',
                ),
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
            content: 'Python is a high-level, interpreted programming language known for its simplicity.',
            contentAr: '''
بايثون هي لغة برمجة عالية المستوى ومفسّرة، مشهورة ببساطتها ووضوحها.

**لماذا بايثون؟**
- سهلة القراءة والكتابة
- مكتبة ضخمة
- تستخدم في الذكاء الاصطناعي، الويب، الأتمتة

**أول برنامج:**
```python
print("مرحباً بالعالم!")
```
''',
            codeExamples: [
              'print("Hello, World!")',
              'print("مرحباً بالعالم!")',
            ],
            durationMinutes: 7,
            quiz: Quiz(
              id: 'quiz_py_b1',
              title: 'اختبار مقدمة بايثون',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Is Python compiled or interpreted?',
                  questionAr: 'هل بايثون مترجمة أم مفسّرة؟',
                  options: ['Compiled', 'Interpreted', 'Both', 'Neither'],
                  optionsAr: ['مترجمة', 'مفسّرة', 'كلاهما', 'لا شيء'],
                  correctIndex: 1,
                  explanation: 'Python is an interpreted language.',
                  explanationAr: 'بايثون لغة مفسّرة.',
                ),
                Question(
                  id: 'q2',
                  question: 'What is the correct way to print in Python 3?',
                  questionAr: 'ما هي الطريقة الصحيحة للطباعة في بايثون 3؟',
                  options: ['print "text"', 'print("text")', 'echo "text"', 'console.log("text")'],
                  optionsAr: ['print "text"', 'print("text")', 'echo "text"', 'console.log("text")'],
                  correctIndex: 1,
                  explanation: 'In Python 3, print is a function.',
                  explanationAr: 'في بايثون 3، print هي دالة.',
                ),
              ],
            ),
          ),
          Lesson(
            id: 'py_b2',
            title: 'Variables and Types',
            titleAr: 'المتغيرات والأنواع',
            content: 'Python variables and dynamic typing.',
            contentAr: '''
بايثون لغة ديناميكية النوع.

```python
name = "أحمد"
age = 25
height = 1.75
is_student = True
```

**الأنواع الشائعة:**
- int, float, str, bool
- list, tuple, dict, set
''',
            codeExamples: [
              'x = 10\ny = "Hello"\nz = [1, 2, 3]',
            ],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_py_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Does Python require declaring variable types?',
                  questionAr: 'هل تتطلب بايثون التصريح عن نوع المتغير؟',
                  options: ['Yes always', 'No', 'Only for numbers', 'Only in functions'],
                  optionsAr: ['نعم دائماً', 'لا', 'فقط للأرقام', 'فقط في الدوال'],
                  correctIndex: 1,
                  explanation: 'Python uses dynamic typing.',
                  explanationAr: 'بايثون تستخدم الكتابة الديناميكية.',
                ),
              ],
            ),
          ),
        ],
      ),
      Level(
        id: 'python_intermediate',
        name: 'Intermediate',
        nameAr: 'متوسط',
        description: 'مفاهيم متوسطة في بايثون',
        lessons: [
          Lesson(
            id: 'py_i1',
            title: 'Functions and Modules',
            titleAr: 'الدوال والوحدات',
            content: 'Defining functions and importing modules.',
            contentAr: '''
```python
def greet(name):
    return f"مرحباً {name}"

from math import sqrt
print(sqrt(16))
```
''',
            codeExamples: [
              'def add(a, b):\n    return a + b\n\nprint(add(3, 5))',
            ],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_py_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(
                  id: 'q1',
                  question: 'How do you define a function in Python?',
                  questionAr: 'كيف تعرف دالة في بايثون؟',
                  options: ['function name():', 'def name():', 'func name():', 'define name():'],
                  optionsAr: ['function name():', 'def name():', 'func name():', 'define name():'],
                  correctIndex: 1,
                  explanation: 'Use the def keyword.',
                  explanationAr: 'استخدم كلمة def.',
                ),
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
            titleAr: 'البرمجة الكائنية في بايثون',
            content: 'Classes and objects in Python.',
            contentAr: '''
```python
class Person:
    def __init__(self, name):
        self.name = name
    
    def greet(self):
        print(f"مرحباً، أنا {self.name}")
```
''',
            codeExamples: [
              'class Dog:\n    def __init__(self, name):\n        self.name = name',
            ],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_py_a1',
              title: 'اختبار OOP',
              questions: [
                Question(
                  id: 'q1',
                  question: 'What is the constructor method in Python?',
                  questionAr: 'ما هي دالة المُنشئ في بايثون؟',
                  options: ['__new__', '__init__', 'constructor', '__create__'],
                  optionsAr: ['__new__', '__init__', 'constructor', '__create__'],
                  correctIndex: 1,
                  explanation: '__init__ is the constructor.',
                  explanationAr: '__init__ هي دالة المُنشئ.',
                ),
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
            content: 'JavaScript is the language of the web.',
            contentAr: '''
جافاسكريبت هي لغة البرمجة الأساسية للويب.

```javascript
console.log("مرحباً بالعالم!");
```
''',
            codeExamples: [
              'console.log("Hello, World!");',
            ],
            durationMinutes: 8,
            quiz: Quiz(
              id: 'quiz_js_b1',
              title: 'اختبار مقدمة JS',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Where does JavaScript primarily run?',
                  questionAr: 'أين تعمل جافاسكريبت بشكل أساسي؟',
                  options: ['Only servers', 'Browsers and Node.js', 'Only mobile', 'Databases'],
                  optionsAr: ['الخوادم فقط', 'المتصفحات و Node.js', 'الجوال فقط', 'قواعد البيانات'],
                  correctIndex: 1,
                  explanation: 'JS runs in browsers and on servers via Node.js.',
                  explanationAr: 'تعمل في المتصفحات وعلى الخوادم عبر Node.js.',
                ),
              ],
            ),
          ),
          Lesson(
            id: 'js_b2',
            title: 'Variables (let, const, var)',
            titleAr: 'المتغيرات',
            content: 'Modern variable declarations.',
            contentAr: '''
```javascript
let name = "أحمد";
const age = 25;
var oldStyle = "تجنبها";
```
''',
            codeExamples: [
              'const PI = 3.14;\nlet count = 0;',
            ],
            durationMinutes: 10,
            quiz: Quiz(
              id: 'quiz_js_b2',
              title: 'اختبار المتغيرات',
              questions: [
                Question(
                  id: 'q1',
                  question: 'Which keyword creates a block-scoped constant?',
                  questionAr: 'أي كلمة مفتاحية تنشئ ثابتاً محدود النطاق؟',
                  options: ['var', 'let', 'const', 'static'],
                  optionsAr: ['var', 'let', 'const', 'static'],
                  correctIndex: 2,
                  explanation: 'const is for constants.',
                  explanationAr: 'const للثوابت.',
                ),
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
            title: 'Functions and Arrow Functions',
            titleAr: 'الدوال ودوال السهم',
            content: 'Modern function syntax.',
            contentAr: '''
```javascript
function add(a, b) {
  return a + b;
}

const multiply = (a, b) => a * b;
```
''',
            codeExamples: [
              'const greet = name => `Hello \${name}`;',
            ],
            durationMinutes: 12,
            quiz: Quiz(
              id: 'quiz_js_i1',
              title: 'اختبار الدوال',
              questions: [
                Question(
                  id: 'q1',
                  question: 'What is the syntax of an arrow function?',
                  questionAr: 'ما هو صيغة دالة السهم؟',
                  options: ['function => {}', '() => {}', '=> function', 'arrow()'],
                  optionsAr: ['function => {}', '() => {}', '=> function', 'arrow()'],
                  correctIndex: 1,
                  explanation: 'Arrow functions use () => {}',
                  explanationAr: 'دوال السهم تستخدم () => {}',
                ),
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
            title: 'Promises and Async/Await',
            titleAr: 'الوعود و Async/Await',
            content: 'Asynchronous JavaScript.',
            contentAr: '''
```javascript
async function fetchData() {
  const response = await fetch(url);
  const data = await response.json();
  return data;
}
```
''',
            codeExamples: [
              'const getData = async () => {\n  const res = await fetch("/api");\n  return res.json();\n};',
            ],
            durationMinutes: 15,
            quiz: Quiz(
              id: 'quiz_js_a1',
              title: 'اختبار Async',
              questions: [
                Question(
                  id: 'q1',
                  question: 'What does await do?',
                  questionAr: 'ماذا يفعل await؟',
                  options: [
                    'Creates a promise',
                    'Waits for a promise to resolve',
                    'Rejects a promise',
                    'Nothing'
                  ],
                  optionsAr: [
                    'ينشئ وعداً',
                    'ينتظر حل الوعد',
                    'يرفض الوعد',
                    'لا شيء'
                  ],
                  correctIndex: 1,
                  explanation: 'await waits for the Promise to settle.',
                  explanationAr: 'await ينتظر حتى يكتمل الـ Promise.',
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  ),
];
