import '../models/models.dart';

final List<ProgrammingLanguage> allLanguages = [
  ProgrammingLanguage(id: 'dart', name: 'Dart', nameAr: 'دارت', description: 'لغة Flutter', icon: '🎯', colorValue: 0xFF0175C2, levels: [
    Level(id: 'db', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'd1', title: 'Intro', titleAr: 'مقدمة دارت', content: 'Dart', contentAr: '```dart\nvoid main() { print(\'مرحباً\'); }\n```', codeExamples: ["void main() { print('Hi'); }"], durationMinutes: 8, quiz: Quiz(id: 'dq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Who made Dart?', questionAr: 'من صنع دارت؟', options: ['Google', 'Apple'], optionsAr: ['جوجل', 'آبل'], correctIndex: 0, explanation: 'Google', explanationAr: 'جوجل')])),
    ]),
    Level(id: 'di', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'd2', title: 'OOP', titleAr: 'كائنية', content: 'class', contentAr: '```dart\nclass P { String n; P(this.n); }\n```', codeExamples: ["class Car { String b; Car(this.b); }"], durationMinutes: 12, quiz: Quiz(id: 'dq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Inheritance?', questionAr: 'الوراثة؟', options: ['extends', 'implements'], optionsAr: ['extends', 'implements'], correctIndex: 0, explanation: 'extends', explanationAr: 'extends')])),
    ]),
    Level(id: 'da', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'd3', title: 'Async', titleAr: 'غير متزامن', content: 'await', contentAr: '```dart\nawait Future.delayed(Duration(seconds: 1));\n```', codeExamples: ["await Future.delayed(Duration(seconds: 1));"], durationMinutes: 14, quiz: Quiz(id: 'dq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'Wait?', questionAr: 'انتظار؟', options: ['await', 'wait'], optionsAr: ['await', 'wait'], correctIndex: 0, explanation: 'await', explanationAr: 'await')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'python', name: 'Python', nameAr: 'بايثون', description: 'ذكاء اصطناعي وبيانات', icon: '🐍', colorValue: 0xFF3776AB, levels: [
    Level(id: 'pb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'p1', title: 'Intro', titleAr: 'مقدمة', content: 'Python', contentAr: '```python\nprint("مرحباً")\n```', codeExamples: ['print("Hello")'], durationMinutes: 7, quiz: Quiz(id: 'pq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Interpreted?', questionAr: 'مفسّرة؟', options: ['Yes', 'No'], optionsAr: ['نعم', 'لا'], correctIndex: 0, explanation: 'Yes', explanationAr: 'نعم')])),
    ]),
    Level(id: 'pi', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'p2', title: 'Functions', titleAr: 'الدوال', content: 'def', contentAr: '```python\ndef add(a,b): return a+b\n```', codeExamples: ['def greet(n): return f"Hi {n}"'], durationMinutes: 10, quiz: Quiz(id: 'pq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Keyword?', questionAr: 'الكلمة؟', options: ['def', 'function'], optionsAr: ['def', 'function'], correctIndex: 0, explanation: 'def', explanationAr: 'def')])),
    ]),
    Level(id: 'pa', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'p3', title: 'OOP', titleAr: 'كائنية', content: 'class', contentAr: '```python\nclass P:\n  def __init__(self, n): self.n = n\n```', codeExamples: ['class Dog:\n  def __init__(self, n): self.n = n'], durationMinutes: 12, quiz: Quiz(id: 'pq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'Constructor?', questionAr: 'المُنشئ؟', options: ['__init__', '__new__'], optionsAr: ['__init__', '__new__'], correctIndex: 0, explanation: '__init__', explanationAr: '__init__')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'javascript', name: 'JavaScript', nameAr: 'جافاسكريبت', description: 'لغة الويب', icon: '⚡', colorValue: 0xFFF7DF1E, levels: [
    Level(id: 'jb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'j1', title: 'Intro', titleAr: 'مقدمة', content: 'JS', contentAr: '```javascript\nconsole.log("مرحباً");\n```', codeExamples: ['console.log("Hi");'], durationMinutes: 8, quiz: Quiz(id: 'jq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Where?', questionAr: 'أين؟', options: ['Browser', 'Server only'], optionsAr: ['المتصفح', 'الخادم فقط'], correctIndex: 0, explanation: 'Browser', explanationAr: 'المتصفح')])),
    ]),
    Level(id: 'ji', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'j2', title: 'Arrow', titleAr: 'دوال السهم', content: '=>', contentAr: '```javascript\nconst add = (a,b) => a+b;\n```', codeExamples: ['const g = n => `Hi ${n}`;'], durationMinutes: 10, quiz: Quiz(id: 'jq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Syntax?', questionAr: 'الصيغة؟', options: ['() => {}', 'function =>'], optionsAr: ['() => {}', 'function =>'], correctIndex: 0, explanation: '() => {}', explanationAr: '() => {}')])),
    ]),
    Level(id: 'ja', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'j3', title: 'Async', titleAr: 'Async', content: 'await', contentAr: '```javascript\nawait fetch(url);\n```', codeExamples: ['await fetch("/api");'], durationMinutes: 12, quiz: Quiz(id: 'jq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'await?', questionAr: 'await؟', options: ['Waits', 'Creates'], optionsAr: ['ينتظر', 'ينشئ'], correctIndex: 0, explanation: 'Waits', explanationAr: 'ينتظر')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'java', name: 'Java', nameAr: 'جافا', description: 'مؤسسات وأندرويد', icon: '☕', colorValue: 0xFFED8B00, levels: [
    Level(id: 'javab', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'jv1', title: 'Intro', titleAr: 'مقدمة', content: 'Java', contentAr: '```java\nSystem.out.println("مرحباً");\n```', codeExamples: ['System.out.println("Hi");'], durationMinutes: 10, quiz: Quiz(id: 'jvq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'JVM?', questionAr: 'JVM؟', options: ['Java Virtual Machine', 'Variable'], optionsAr: ['Java Virtual Machine', 'Variable'], correctIndex: 0, explanation: 'JVM', explanationAr: 'آلة جافا')])),
    ]),
    Level(id: 'javai', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'jv2', title: 'Classes', titleAr: 'كلاسات', content: 'OOP', contentAr: '```java\nclass P { String n; P(String n){this.n=n;} }\n```', codeExamples: ['P p = new P("أحمد");'], durationMinutes: 12, quiz: Quiz(id: 'jvq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'new?', questionAr: 'new؟', options: ['Creates object', 'Deletes'], optionsAr: ['ينشئ كائن', 'يحذف'], correctIndex: 0, explanation: 'Creates', explanationAr: 'ينشئ')])),
    ]),
    Level(id: 'javaa', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'jv3', title: 'Inheritance', titleAr: 'وراثة', content: 'extends', contentAr: '```java\nclass Dog extends Animal {}\n```', codeExamples: ['interface D { void draw(); }'], durationMinutes: 14, quiz: Quiz(id: 'jvq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'Multiple interfaces?', questionAr: 'عدة واجهات؟', options: ['Yes', 'No'], optionsAr: ['نعم', 'لا'], correctIndex: 0, explanation: 'Yes', explanationAr: 'نعم')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'cpp', name: 'C++', nameAr: 'سي بلس بلس', description: 'أداء عالي', icon: '⚙️', colorValue: 0xFF00599C, levels: [
    Level(id: 'cb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'c1', title: 'Intro', titleAr: 'مقدمة', content: 'C++', contentAr: '```cpp\n#include <iostream>\nint main(){ std::cout<<"مرحباً"; return 0; }\n```', codeExamples: ['#include <iostream>'], durationMinutes: 10, quiz: Quiz(id: 'cq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Header?', questionAr: 'هيدر؟', options: ['<iostream>', '<stdio>'], optionsAr: ['<iostream>', '<stdio>'], correctIndex: 0, explanation: 'iostream', explanationAr: 'iostream')])),
    ]),
    Level(id: 'ci', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'c2', title: 'Pointers', titleAr: 'مؤشرات', content: 'pointers', contentAr: '```cpp\nint x=10; int* p=&x;\n```', codeExamples: ['int* p = &x;'], durationMinutes: 14, quiz: Quiz(id: 'cq2', title: 'اختبار', questions: [Question(id: 'q1', question: '&?', questionAr: '&؟', options: ['Address', 'Value'], optionsAr: ['عنوان', 'قيمة'], correctIndex: 0, explanation: 'Address', explanationAr: 'عنوان')])),
    ]),
    Level(id: 'ca', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'c3', title: 'STL', titleAr: 'STL', content: 'vector', contentAr: '```cpp\nstd::vector<int> v={1,2,3};\n```', codeExamples: ['v.push_back(4);'], durationMinutes: 14, quiz: Quiz(id: 'cq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'STL?', questionAr: 'STL؟', options: ['Standard Template Library', 'Simple'], optionsAr: ['Standard Template Library', 'Simple'], correctIndex: 0, explanation: 'STL', explanationAr: 'مكتبة القوالب')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'csharp', name: 'C#', nameAr: 'سي شارب', description: '.NET ومايكروسوفت', icon: '🔷', colorValue: 0xFF239120, levels: [
    Level(id: 'csb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'cs1', title: 'Intro', titleAr: 'مقدمة', content: 'C#', contentAr: '```csharp\nConsole.WriteLine("مرحباً");\n```', codeExamples: ['Console.WriteLine("Hi");'], durationMinutes: 10, quiz: Quiz(id: 'csq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Who?', questionAr: 'من؟', options: ['Microsoft', 'Google'], optionsAr: ['مايكروسوفت', 'جوجل'], correctIndex: 0, explanation: 'Microsoft', explanationAr: 'مايكروسوفت')])),
    ]),
    Level(id: 'csi', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'cs2', title: 'Classes', titleAr: 'كلاسات', content: 'OOP', contentAr: '```csharp\nclass P { public string Name { get; set; } }\n```', codeExamples: ['var p = new P();'], durationMinutes: 12, quiz: Quiz(id: 'csq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Property?', questionAr: 'خاصية؟', options: ['get; set;', 'get set'], optionsAr: ['get; set;', 'get set'], correctIndex: 0, explanation: 'get; set;', explanationAr: 'get; set;')])),
    ]),
    Level(id: 'csa', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'cs3', title: 'LINQ', titleAr: 'LINQ', content: 'LINQ', contentAr: '```csharp\nvar r = nums.Where(n => n > 5);\n```', codeExamples: ['list.Select(x => x.Name)'], durationMinutes: 14, quiz: Quiz(id: 'csq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'LINQ for?', questionAr: 'LINQ لـ؟', options: ['Query', 'Network'], optionsAr: ['استعلام', 'شبكات'], correctIndex: 0, explanation: 'Query', explanationAr: 'استعلام')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'kotlin', name: 'Kotlin', nameAr: 'كوتلن', description: 'أندرويد حديث', icon: '🟣', colorValue: 0xFF7F52FF, levels: [
    Level(id: 'kb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'k1', title: 'Intro', titleAr: 'مقدمة', content: 'Kotlin', contentAr: '```kotlin\nfun main() { println("مرحباً") }\n```', codeExamples: ['fun main() { println("Hi") }'], durationMinutes: 9, quiz: Quiz(id: 'kq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Who?', questionAr: 'من؟', options: ['JetBrains', 'Apple'], optionsAr: ['JetBrains', 'آبل'], correctIndex: 0, explanation: 'JetBrains', explanationAr: 'JetBrains')])),
    ]),
    Level(id: 'ki', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'k2', title: 'Null Safety', titleAr: 'Null Safety', content: '?', contentAr: '```kotlin\nvar n: String? = null\n```', codeExamples: ['val len = n?.length ?: 0'], durationMinutes: 12, quiz: Quiz(id: 'kq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Nullable?', questionAr: 'قابل null؟', options: ['String?', 'String!'], optionsAr: ['String?', 'String!'], correctIndex: 0, explanation: 'String?', explanationAr: 'String?')])),
    ]),
    Level(id: 'ka', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'k3', title: 'Coroutines', titleAr: 'كوروتينات', content: 'suspend', contentAr: '```kotlin\nsuspend fun f() { delay(1000) }\n```', codeExamples: ['launch { delay(1000) }'], durationMinutes: 15, quiz: Quiz(id: 'kq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'Keyword?', questionAr: 'الكلمة؟', options: ['suspend', 'async'], optionsAr: ['suspend', 'async'], correctIndex: 0, explanation: 'suspend', explanationAr: 'suspend')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'go', name: 'Go', nameAr: 'جو', description: 'خوادم جوجل', icon: '🐹', colorValue: 0xFF00ADD8, levels: [
    Level(id: 'gb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'g1', title: 'Intro', titleAr: 'مقدمة', content: 'Go', contentAr: '```go\npackage main\nimport "fmt"\nfunc main() { fmt.Println("مرحباً") }\n```', codeExamples: ['fmt.Println("Hi")'], durationMinutes: 9, quiz: Quiz(id: 'gq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Who?', questionAr: 'من؟', options: ['Google', 'Microsoft'], optionsAr: ['جوجل', 'مايكروسوفت'], correctIndex: 0, explanation: 'Google', explanationAr: 'جوجل')])),
    ]),
    Level(id: 'gi', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'g2', title: 'Structs', titleAr: 'هياكل', content: 'struct', contentAr: '```go\ntype P struct { Name string }\n```', codeExamples: ['p := P{Name: "أحمد"}'], durationMinutes: 12, quiz: Quiz(id: 'gq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Define?', questionAr: 'تعريف؟', options: ['type P struct', 'class P'], optionsAr: ['type P struct', 'class P'], correctIndex: 0, explanation: 'type struct', explanationAr: 'type struct')])),
    ]),
    Level(id: 'ga', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'g3', title: 'Goroutines', titleAr: 'Goroutines', content: 'go', contentAr: '```go\ngo func() { fmt.Println("parallel") }()\n```', codeExamples: ['go doWork()'], durationMinutes: 14, quiz: Quiz(id: 'gq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'Start?', questionAr: 'بدء؟', options: ['go func()', 'async'], optionsAr: ['go func()', 'async'], correctIndex: 0, explanation: 'go', explanationAr: 'go')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'php', name: 'PHP', nameAr: 'بي إتش بي', description: 'ويب ديناميكي', icon: '🐘', colorValue: 0xFF777BB4, levels: [
    Level(id: 'phb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 'ph1', title: 'Intro', titleAr: 'مقدمة', content: 'PHP', contentAr: '```php\n<?php echo "مرحباً"; ?>\n```', codeExamples: ['<?php echo "Hi"; ?>'], durationMinutes: 8, quiz: Quiz(id: 'phq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Runs on?', questionAr: 'تعمل على؟', options: ['Server', 'Browser'], optionsAr: ['الخادم', 'المتصفح'], correctIndex: 0, explanation: 'Server', explanationAr: 'الخادم')])),
    ]),
    Level(id: 'phi', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'ph2', title: 'Variables', titleAr: 'متغيرات', content: '$', contentAr: '```php\n$name = "أحمد";\n```', codeExamples: ['$age = 25;'], durationMinutes: 10, quiz: Quiz(id: 'phq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Starts with?', questionAr: 'يبدأ بـ؟', options: ['$', '@'], optionsAr: ['$', '@'], correctIndex: 0, explanation: '$', explanationAr: '$')])),
    ]),
    Level(id: 'pha', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'ph3', title: 'PDO', titleAr: 'PDO', content: 'DB', contentAr: '```php\n$pdo = new PDO(...);\n```', codeExamples: ['$stmt = $pdo->prepare("SELECT * FROM users");'], durationMinutes: 14, quiz: Quiz(id: 'phq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'PDO for?', questionAr: 'PDO لـ؟', options: ['Database', 'CSS'], optionsAr: ['قاعدة بيانات', 'CSS'], correctIndex: 0, explanation: 'DB', explanationAr: 'قاعدة بيانات')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'typescript', name: 'TypeScript', nameAr: 'تايب سكريبت', description: 'JS بأنواع', icon: '📘', colorValue: 0xFF3178C6, levels: [
    Level(id: 'tb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 't1', title: 'Intro', titleAr: 'مقدمة', content: 'TS', contentAr: '```typescript\nlet name: string = "أحمد";\n```', codeExamples: ['const age: number = 25;'], durationMinutes: 10, quiz: Quiz(id: 'tq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'TS is?', questionAr: 'TS؟', options: ['Superset of JS', 'Subset'], optionsAr: ['امتداد JS', 'جزء'], correctIndex: 0, explanation: 'Superset', explanationAr: 'امتداد')])),
    ]),
    Level(id: 'ti', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 't2', title: 'Interfaces', titleAr: 'واجهات', content: 'interface', contentAr: '```typescript\ninterface User { name: string; }\n```', codeExamples: ['const u: User = { name: "أحمد" };'], durationMinutes: 12, quiz: Quiz(id: 'tq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Shape?', questionAr: 'الشكل؟', options: ['interface', 'class only'], optionsAr: ['interface', 'class فقط'], correctIndex: 0, explanation: 'interface', explanationAr: 'interface')])),
    ]),
    Level(id: 'ta', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 't3', title: 'Generics', titleAr: 'Generics', content: 'generics', contentAr: '```typescript\nfunction id<T>(x: T): T { return x; }\n```', codeExamples: ['id<number>(42)'], durationMinutes: 14, quiz: Quiz(id: 'tq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'For?', questionAr: 'لـ؟', options: ['Reusable types', 'Style'], optionsAr: ['أنواع قابلة لإعادة الاستخدام', 'تنسيق'], correctIndex: 0, explanation: 'Reusable', explanationAr: 'قابلة لإعادة الاستخدام')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'sql', name: 'SQL', nameAr: 'إس كيو إل', description: 'قواعد البيانات', icon: '🗄️', colorValue: 0xFF336791, levels: [
    Level(id: 'sb', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
      Lesson(id: 's1', title: 'Intro', titleAr: 'مقدمة', content: 'SQL', contentAr: '```sql\nSELECT * FROM users;\n```', codeExamples: ['SELECT name FROM users WHERE age > 18;'], durationMinutes: 9, quiz: Quiz(id: 'sq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Means?', questionAr: 'تعني؟', options: ['Structured Query Language', 'Simple'], optionsAr: ['Structured Query Language', 'Simple'], correctIndex: 0, explanation: 'SQL', explanationAr: 'Structured Query Language')])),
    ]),
    Level(id: 'si', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 's2', title: 'JOIN', titleAr: 'JOIN', content: 'joins', contentAr: '```sql\nSELECT * FROM a INNER JOIN b ON a.id = b.id;\n```', codeExamples: ['LEFT JOIN'], durationMinutes: 14, quiz: Quiz(id: 'sq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Matching?', questionAr: 'متطابق؟', options: ['INNER JOIN', 'LEFT JOIN'], optionsAr: ['INNER JOIN', 'LEFT JOIN'], correctIndex: 0, explanation: 'INNER', explanationAr: 'INNER JOIN')])),
    ]),
    Level(id: 'sa', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 's3', title: 'GROUP BY', titleAr: 'تجميع', content: 'agg', contentAr: '```sql\nSELECT dept, AVG(sal) FROM e GROUP BY dept;\n```', codeExamples: ['SELECT COUNT(*) FROM users;'], durationMinutes: 14, quiz: Quiz(id: 'sq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'After GROUP?', questionAr: 'بعد GROUP؟', options: ['HAVING', 'WHERE'], optionsAr: ['HAVING', 'WHERE'], correctIndex: 0, explanation: 'HAVING', explanationAr: 'HAVING')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'ai', name: 'AI', nameAr: 'الذكاء الاصطناعي', description: 'تعلم آلة وشبكات عصبية', icon: '🤖', colorValue: 0xFF9C27B0, levels: [
    Level(id: 'aib', name: 'Beginner', nameAr: 'مبتدئ', description: 'مفاهيم', lessons: [
      Lesson(id: 'a1', title: 'What is AI', titleAr: 'ما هو AI', content: 'AI', contentAr: 'محاكاة الذكاء البشري. أنواع: ضيق، عام، خارق.', codeExamples: ['# ChatGPT'], durationMinutes: 12, quiz: Quiz(id: 'aq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'Narrow?', questionAr: 'ضيق؟', options: ['One task', 'Human'], optionsAr: ['مهمة واحدة', 'بشري'], correctIndex: 0, explanation: 'One task', explanationAr: 'مهمة واحدة')])),
    ]),
    Level(id: 'aii', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
      Lesson(id: 'a2', title: 'ML', titleAr: 'تعلم آلة', content: 'ML', contentAr: 'Supervised / Unsupervised', codeExamples: ['from sklearn.linear_model import LinearRegression'], durationMinutes: 14, quiz: Quiz(id: 'aq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Supervised?', questionAr: 'بإشراف؟', options: ['Labels', 'No labels'], optionsAr: ['تسميات', 'بدون'], correctIndex: 0, explanation: 'Labels', explanationAr: 'تسميات')])),
    ]),
    Level(id: 'aia', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
      Lesson(id: 'a3', title: 'NLP', titleAr: 'NLP', content: 'LLMs', contentAr: 'GPT وغيرها', codeExamples: ['from transformers import pipeline'], durationMinutes: 15, quiz: Quiz(id: 'aq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'LLM?', questionAr: 'LLM؟', options: ['GPT', 'Excel'], optionsAr: ['GPT', 'Excel'], correctIndex: 0, explanation: 'GPT', explanationAr: 'GPT')])),
    ]),
  ]),
  ProgrammingLanguage(id: 'icdl', name: 'ICDL', nameAr: 'ICDL', description: 'رخصة قيادة الحاسوب', icon: '💻', colorValue: 0xFF00897B, levels: [
    Level(id: 'ie', name: 'Essentials', nameAr: 'أساسيات الحاسوب', description: 'حاسوب وويندوز', lessons: [
      Lesson(id: 'i1', title: 'Hardware', titleAr: 'أجهزة', content: 'CPU RAM', contentAr: 'CPU · RAM · SSD', codeExamples: ['# RAM مؤقتة'], durationMinutes: 14, quiz: Quiz(id: 'iq1', title: 'اختبار', questions: [Question(id: 'q1', question: 'CPU?', questionAr: 'CPU؟', options: ['المعالجة', 'شاشة'], optionsAr: ['المعالجة', 'شاشة'], correctIndex: 0, explanation: 'المعالجة', explanationAr: 'وحدة المعالجة')])),
    ]),
    Level(id: 'io', name: 'Office', nameAr: 'مكتب', description: 'وورد إكسل باوربوينت', lessons: [
      Lesson(id: 'i2', title: 'Word Excel', titleAr: 'وورد وإكسل', content: 'Office', contentAr: 'Ctrl+B · =SUM() · =IF()', codeExamples: ['=SUM(A1:A10)'], durationMinutes: 18, quiz: Quiz(id: 'iq2', title: 'اختبار', questions: [Question(id: 'q1', question: 'Sum?', questionAr: 'جمع؟', options: ['=SUM()', '=ADD()'], optionsAr: ['=SUM()', '=ADD()'], correctIndex: 0, explanation: 'SUM', explanationAr: 'SUM')])),
    ]),
    Level(id: 'in', name: 'Online', nameAr: 'إنترنت', description: 'ويب وأمان', lessons: [
      Lesson(id: 'i3', title: 'Web Security', titleAr: 'ويب وأمان', content: 'Security', contentAr: 'كلمات مرور قوية · 2FA · BCC', codeExamples: ['# 12+ حرف'], durationMinutes: 12, quiz: Quiz(id: 'iq3', title: 'اختبار', questions: [Question(id: 'q1', question: 'BCC?', questionAr: 'BCC؟', options: ['مخفية', 'ظاهرة'], optionsAr: ['مخفية', 'ظاهرة'], correctIndex: 0, explanation: 'مخفية', explanationAr: 'مخفية')])),
    ]),
  ]),
];
