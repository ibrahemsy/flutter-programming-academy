import '../models/models.dart';

final List<ProgrammingLanguage> allLanguages = [
  ProgrammingLanguage(
    id: 'dart', name: 'Dart', nameAr: 'دارت',
    description: 'لغة البرمجة المستخدمة في Flutter',
    icon: '🎯', colorValue: 0xFF0175C2,
    levels: [
      Level(id: 'dart_b', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
        Lesson(id: 'd1', title: 'Introduction', titleAr: 'مقدمة إلى دارت', content: 'Dart by Google', contentAr: 'دارت لغة جوجل لـ Flutter.\n\n```dart\nvoid main() { print(\'مرحباً\'); }\n```', codeExamples: ["void main() { print('Hello'); }"], durationMinutes: 8, quiz: Quiz(id: 'dq1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Who made Dart?', questionAr: 'من صنع دارت؟', options: ['Google', 'Apple'], optionsAr: ['جوجل', 'آبل'], correctIndex: 0, explanation: 'Google', explanationAr: 'جوجل'),
        ])),
        Lesson(id: 'd2', title: 'Variables', titleAr: 'المتغيرات', content: 'var final const', contentAr: '```dart\nvar x = 10; final y = 20; const z = 30;\n```', codeExamples: ["var name = 'أحمد';"], durationMinutes: 10, quiz: Quiz(id: 'dq2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'const is?', questionAr: 'const هي؟', options: ['mutable', 'compile-time constant'], optionsAr: ['قابلة للتغيير', 'ثابت وقت الترجمة'], correctIndex: 1, explanation: 'compile-time', explanationAr: 'ثابت وقت الترجمة'),
        ])),
      ]),
      Level(id: 'dart_i', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
        Lesson(id: 'd3', title: 'OOP', titleAr: 'البرمجة الكائنية', content: 'Classes', contentAr: '```dart\nclass Person { String name; Person(this.name); }\n```', codeExamples: ["class Car { String brand; Car(this.brand); }"], durationMinutes: 14, quiz: Quiz(id: 'dq3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Inheritance?', questionAr: 'الوراثة؟', options: ['extends', 'implements'], optionsAr: ['extends', 'implements'], correctIndex: 0, explanation: 'extends', explanationAr: 'extends'),
        ])),
      ]),
      Level(id: 'dart_a', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
        Lesson(id: 'd4', title: 'Async', titleAr: 'غير متزامن', content: 'async await', contentAr: '```dart\nFuture<void> main() async { await Future.delayed(Duration(seconds: 1)); }\n```', codeExamples: ["await Future.delayed(Duration(seconds: 1));"], durationMinutes: 15, quiz: Quiz(id: 'dq4', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Wait keyword?', questionAr: 'كلمة الانتظار؟', options: ['await', 'wait'], optionsAr: ['await', 'wait'], correctIndex: 0, explanation: 'await', explanationAr: 'await'),
        ])),
      ]),
    ],
  ),
  ProgrammingLanguage(
    id: 'python', name: 'Python', nameAr: 'بايثون',
    description: 'لغة قوية للذكاء الاصطناعي وعلوم البيانات',
    icon: '🐍', colorValue: 0xFF3776AB,
    levels: [
      Level(id: 'py_b', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
        Lesson(id: 'p1', title: 'Introduction', titleAr: 'مقدمة', content: 'Python', contentAr: '```python\nprint("مرحباً")\n```', codeExamples: ['print("Hello")'], durationMinutes: 7, quiz: Quiz(id: 'pq1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Interpreted?', questionAr: 'مفسّرة؟', options: ['Yes', 'No'], optionsAr: ['نعم', 'لا'], correctIndex: 0, explanation: 'Yes', explanationAr: 'نعم'),
        ])),
      ]),
      Level(id: 'py_i', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
        Lesson(id: 'p2', title: 'Functions', titleAr: 'الدوال', content: 'def', contentAr: '```python\ndef add(a, b): return a + b\n```', codeExamples: ['def greet(n): return f"Hi {n}"'], durationMinutes: 10, quiz: Quiz(id: 'pq2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Keyword?', questionAr: 'الكلمة؟', options: ['def', 'function'], optionsAr: ['def', 'function'], correctIndex: 0, explanation: 'def', explanationAr: 'def'),
        ])),
      ]),
      Level(id: 'py_a', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
        Lesson(id: 'p3', title: 'OOP', titleAr: 'كائنية', content: 'class', contentAr: '```python\nclass Person:\n  def __init__(self, name): self.name = name\n```', codeExamples: ['class Dog:\n  def __init__(self, name): self.name = name'], durationMinutes: 12, quiz: Quiz(id: 'pq3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Constructor?', questionAr: 'المُنشئ؟', options: ['__init__', '__new__'], optionsAr: ['__init__', '__new__'], correctIndex: 0, explanation: '__init__', explanationAr: '__init__'),
        ])),
      ]),
    ],
  ),
  ProgrammingLanguage(
    id: 'javascript', name: 'JavaScript', nameAr: 'جافاسكريبت',
    description: 'لغة الويب',
    icon: '⚡', colorValue: 0xFFF7DF1E,
    levels: [
      Level(id: 'js_b', name: 'Beginner', nameAr: 'مبتدئ', description: 'أساسيات', lessons: [
        Lesson(id: 'j1', title: 'Introduction', titleAr: 'مقدمة', content: 'JS', contentAr: '```javascript\nconsole.log("مرحباً");\n```', codeExamples: ['console.log("Hello");'], durationMinutes: 8, quiz: Quiz(id: 'jq1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Where runs?', questionAr: 'أين تعمل؟', options: ['Browser', 'Only server'], optionsAr: ['المتصفح', 'الخادم فقط'], correctIndex: 0, explanation: 'Browser', explanationAr: 'المتصفح'),
        ])),
      ]),
      Level(id: 'js_i', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
        Lesson(id: 'j2', title: 'Arrow Functions', titleAr: 'دوال السهم', content: '=>', contentAr: '```javascript\nconst add = (a, b) => a + b;\n```', codeExamples: ['const greet = n => `Hi ${n}`;'], durationMinutes: 10, quiz: Quiz(id: 'jq2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Syntax?', questionAr: 'الصيغة؟', options: ['() => {}', 'function =>'], optionsAr: ['() => {}', 'function =>'], correctIndex: 0, explanation: '() => {}', explanationAr: '() => {}'),
        ])),
      ]),
      Level(id: 'js_a', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
        Lesson(id: 'j3', title: 'Async', titleAr: 'Async/Await', content: 'await', contentAr: '```javascript\nconst data = await fetch(url);\n```', codeExamples: ['await fetch("/api");'], durationMinutes: 12, quiz: Quiz(id: 'jq3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'await does?', questionAr: 'ماذا يفعل؟', options: ['Waits', 'Creates'], optionsAr: ['ينتظر', 'ينشئ'], correctIndex: 0, explanation: 'Waits', explanationAr: 'ينتظر'),
        ])),
      ]),
    ],
  ),
  ProgrammingLanguage(
    id: 'ai', name: 'Artificial Intelligence', nameAr: 'الذكاء الاصطناعي',
    description: 'مقدمة إلى الذكاء الاصطناعي وتعلم الآلة',
    icon: '🤖', colorValue: 0xFF9C27B0,
    levels: [
      Level(id: 'ai_b', name: 'Beginner', nameAr: 'مبتدئ', description: 'مفاهيم أساسية', lessons: [
        Lesson(id: 'a1', title: 'What is AI?', titleAr: 'ما هو الذكاء الاصطناعي؟', content: 'AI intro', contentAr: 'الذكاء الاصطناعي قدرة الآلات على محاكاة الذكاء البشري.\n\n**أنواع:** ضيق، عام، خارق.\n**تطبيقات:** المساعدات الصوتية، التوصيات، السيارات ذاتية القيادة.', codeExamples: ['# ChatGPT, التعرف على الصور, الترجمة'], durationMinutes: 12, quiz: Quiz(id: 'aq1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Narrow AI is?', questionAr: 'الذكاء الضيق؟', options: ['One task', 'Human level'], optionsAr: ['مهمة واحدة', 'مستوى بشر'], correctIndex: 0, explanation: 'One task', explanationAr: 'مهمة واحدة'),
        ])),
        Lesson(id: 'a2', title: 'Machine Learning', titleAr: 'تعلم الآلة', content: 'ML', contentAr: 'تعلم الآلة يتعلم من البيانات.\n\n**أنواع:** Supervised, Unsupervised, Reinforcement.\n\n```python\nfrom sklearn.linear_model import LinearRegression\nmodel = LinearRegression()\nmodel.fit(X, y)\n```', codeExamples: ['from sklearn.linear_model import LinearRegression'], durationMinutes: 15, quiz: Quiz(id: 'aq2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Supervised needs?', questionAr: 'بإشراف يحتاج؟', options: ['Labels', 'No labels'], optionsAr: ['تسميات', 'بدون'], correctIndex: 0, explanation: 'Labels', explanationAr: 'تسميات'),
        ])),
      ]),
      Level(id: 'ai_i', name: 'Intermediate', nameAr: 'متوسط', description: 'متوسط', lessons: [
        Lesson(id: 'a3', title: 'Neural Networks', titleAr: 'الشبكات العصبية', content: 'NN', contentAr: 'الشبكات العصبية مستوحاة من الدماغ.\n\n**طبقات:** Input, Hidden, Output.', codeExamples: ['# TensorFlow / PyTorch'], durationMinutes: 14, quiz: Quiz(id: 'aq3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Activation example?', questionAr: 'مثال تفعيل؟', options: ['relu', 'sort'], optionsAr: ['relu', 'sort'], correctIndex: 0, explanation: 'relu', explanationAr: 'relu'),
        ])),
      ]),
      Level(id: 'ai_a', name: 'Advanced', nameAr: 'متقدم', description: 'متقدم', lessons: [
        Lesson(id: 'a4', title: 'NLP & LLMs', titleAr: 'معالجة اللغة والنماذج اللغوية', content: 'NLP', contentAr: 'معالجة اللغة الطبيعية والنماذج اللغوية الكبيرة مثل GPT.', codeExamples: ['from transformers import pipeline'], durationMinutes: 16, quiz: Quiz(id: 'aq4', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'LLM example?', questionAr: 'مثال LLM؟', options: ['Excel', 'GPT'], optionsAr: ['Excel', 'GPT'], correctIndex: 1, explanation: 'GPT', explanationAr: 'GPT'),
        ])),
      ]),
    ],
  ),
  ProgrammingLanguage(
    id: 'icdl', name: 'ICDL', nameAr: 'الرخصة الدولية لقيادة الحاسوب',
    description: 'منهج ICDL: أساسيات الحاسوب، ويندوز، وورد، إكسل، باوربوينت، الإنترنت',
    icon: '💻', colorValue: 0xFF00897B,
    levels: [
      Level(id: 'icdl_e', name: 'Computer Essentials', nameAr: 'أساسيات الحاسوب', description: 'مفاهيم ونظام التشغيل', lessons: [
        Lesson(id: 'i1', title: 'Computer Basics', titleAr: 'مفاهيم الحاسوب', content: 'Hardware', contentAr: '**الأجهزة:** CPU, RAM, HDD/SSD\n**البرمجيات:** نظام التشغيل والتطبيقات', codeExamples: ['# RAM ذاكرة مؤقتة\n# SSD تخزين سريع'], durationMinutes: 15, quiz: Quiz(id: 'iq1', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'CPU is?', questionAr: 'CPU هي؟', options: ['شاشة', 'وحدة المعالجة'], optionsAr: ['شاشة', 'وحدة المعالجة'], correctIndex: 1, explanation: 'المعالجة', explanationAr: 'وحدة المعالجة'),
          Question(id: 'q2', question: 'RAM is?', questionAr: 'RAM هي؟', options: ['دائمة', 'مؤقتة'], optionsAr: ['دائمة', 'مؤقتة'], correctIndex: 1, explanation: 'مؤقتة', explanationAr: 'مؤقتة'),
        ])),
        Lesson(id: 'i2', title: 'Windows', titleAr: 'أساسيات ويندوز', content: 'Desktop', contentAr: 'سطح المكتب، شريط المهام، إدارة الملفات.\nاختصارات: Ctrl+C نسخ، Ctrl+V لصق', codeExamples: ['# Ctrl+Z تراجع'], durationMinutes: 12, quiz: Quiz(id: 'iq2', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Copy?', questionAr: 'النسخ؟', options: ['Ctrl+V', 'Ctrl+C'], optionsAr: ['Ctrl+V', 'Ctrl+C'], correctIndex: 1, explanation: 'Ctrl+C', explanationAr: 'Ctrl+C'),
        ])),
      ]),
      Level(id: 'icdl_o', name: 'Office', nameAr: 'تطبيقات المكتب', description: 'وورد إكسل باوربوينت', lessons: [
        Lesson(id: 'i3', title: 'Word', titleAr: 'مايكروسوفت وورد', content: 'Word', contentAr: 'تنسيق النصوص، الجداول، الرأس والتذييل.\nCtrl+B غامق | Ctrl+I مائل', codeExamples: ['# عنوان 1، قائمة نقطية'], durationMinutes: 18, quiz: Quiz(id: 'iq3', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Bold?', questionAr: 'غامق؟', options: ['Ctrl+I', 'Ctrl+B'], optionsAr: ['Ctrl+I', 'Ctrl+B'], correctIndex: 1, explanation: 'Ctrl+B', explanationAr: 'Ctrl+B'),
        ])),
        Lesson(id: 'i4', title: 'Excel', titleAr: 'مايكروسوفت إكسل', content: 'Excel', contentAr: 'الصيغ: =SUM() =AVERAGE() =IF()\nالرسوم البيانية والفرز', codeExamples: ['=SUM(A1:A10)\n=IF(B2>=50,"ناجح","راسب")'], durationMinutes: 20, quiz: Quiz(id: 'iq4', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Sum function?', questionAr: 'دالة الجمع؟', options: ['=ADD()', '=SUM()'], optionsAr: ['=ADD()', '=SUM()'], correctIndex: 1, explanation: 'SUM', explanationAr: 'SUM'),
          Question(id: 'q2', question: 'Formula starts with?', questionAr: 'الصيغة تبدأ بـ؟', options: ['#', '='], optionsAr: ['#', '='], correctIndex: 1, explanation: '=', explanationAr: '='),
        ])),
        Lesson(id: 'i5', title: 'PowerPoint', titleAr: 'باوربوينت', content: 'Slides', contentAr: 'إنشاء الشرائح، التصاميم، الانتقالات.\nF5 بدء العرض', codeExamples: ['# F5 عرض\n# Esc إنهاء'], durationMinutes: 14, quiz: Quiz(id: 'iq5', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'Start slideshow?', questionAr: 'بدء العرض؟', options: ['F5', 'F1'], optionsAr: ['F5', 'F1'], correctIndex: 0, explanation: 'F5', explanationAr: 'F5'),
        ])),
      ]),
      Level(id: 'icdl_n', name: 'Online', nameAr: 'أساسيات الإنترنت', description: 'إنترنت وبريد وأمان', lessons: [
        Lesson(id: 'i6', title: 'Internet', titleAr: 'أساسيات الإنترنت', content: 'Web', contentAr: 'المتصفح، محركات البحث، URL، الإشارات المرجعية', codeExamples: ['# https://www.google.com'], durationMinutes: 12, quiz: Quiz(id: 'iq6', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'URL is?', questionAr: 'URL هو؟', options: ['برنامج', 'عنوان موقع'], optionsAr: ['برنامج', 'عنوان موقع'], correctIndex: 1, explanation: 'عنوان', explanationAr: 'عنوان موقع'),
        ])),
        Lesson(id: 'i7', title: 'Email & Security', titleAr: 'البريد والأمان', content: 'Email safety', contentAr: 'إرسال واستقبال، المرفقات، CC/BCC.\nكلمات مرور قوية والمصادقة الثنائية.', codeExamples: ['# كلمة مرور قوية: 12+ حرف وأرقام ورموز'], durationMinutes: 15, quiz: Quiz(id: 'iq7', title: 'اختبار', questions: [
          Question(id: 'q1', question: 'BCC means?', questionAr: 'BCC تعني؟', options: ['نسخة ظاهرة', 'نسخة مخفية'], optionsAr: ['نسخة ظاهرة', 'نسخة مخفية'], correctIndex: 1, explanation: 'مخفية', explanationAr: 'نسخة مخفية'),
        ])),
      ]),
    ],
  ),
];
