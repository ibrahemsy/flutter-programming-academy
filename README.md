# 🎓 أكاديمية البرمجة | Programming Academy

تطبيق Flutter كامل لتعليم لغات البرمجة والذكاء الاصطناعي و ICDL.

## المميزات

- 📚 **13 مسار تعليمي**
- 🎯 مستويات: مبتدئ · متوسط · متقدم
- ✅ اختبارات تفاعلية مع تصحيح فوري
- 📊 **شريط تقدم** لكل لغة + حفظ الإنجاز تلقائياً
- 🌙 واجهة عربية كاملة (RTL)

## المسارات

| # | المسار | # | المسار |
|---|--------|---|--------|
| 1 | 🎯 Dart | 8 | 🐹 Go |
| 2 | 🐍 Python | 9 | 🐘 PHP |
| 3 | ⚡ JavaScript | 10 | 📘 TypeScript |
| 4 | ☕ Java | 11 | 🗄️ SQL |
| 5 | ⚙️ C++ | 12 | 🤖 الذكاء الاصطناعي |
| 6 | 🔷 C# | 13 | 💻 ICDL |
| 7 | 🟣 Kotlin | | |

## التشغيل

```bash
git clone https://github.com/ibrahemsy/flutter-programming-academy.git
cd flutter-programming-academy
flutter pub get
flutter run
```

## الهيكل

```
lib/
├── main.dart
├── models/models.dart
├── data/course_data.dart
├── services/progress_service.dart
├── screens/
│   ├── home_screen.dart       ← شريط التقدم
│   ├── language_screen.dart
│   ├── level_screen.dart
│   ├── lesson_screen.dart
│   └── quiz_screen.dart       ← حفظ الإنجاز
└── widgets/common_widgets.dart
```

MIT License · Grok × ibrahemsy
