# SPA Programming / إبراهيم زينب — التسليم النهائي

## المستودع
- https://github.com/ibrahemsy/flutter-programming-academy
- فرع: `android-ready`

## ✅ ما هو مكتمل
1. تطبيق Flutter/Dart كامل (Material 3 + RTL عربي فقط)
2. **كل 64+ دورة** موجودة في `assets/courses/` مع `index.json`
3. 5 مستويات لكل دورة + نظام امتحانات (ربعي + نهائي) مع بوابة نسبة النجاح
4. تشفير محلي قوي (AES-256-CBC + SHA-256 MAC) لتقدم المستخدم
5. لا مكتبات خارجية
6. بناء Android ناجح (Debug / Release / AAB)
7. أيقونة وشعار عربي
8. `restore.sh` جاهز لاستعادة الأرشيف الكامل للدروس التفصيلية

## خطواتك للنشر على Google Play
1. استنساخ الفرع `android-ready`
2. `flutter pub get`
3. (اختياري) `cd assets/courses/_bundle && bash restore.sh` لاستعادة الدروس العميقة
4. إضافة مفتاح التوقيع الخاص بك (key.properties + keystore) — يبقى معك
5. `flutter build appbundle --release`
6. رفع الـ AAB + لقطات الشاشة + الوصف + سياسة الخصوصية إلى Google Play Console

## أوامر مفيدة
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

**التطبيق جاهز للتجربة والبناء والنشر.**

SPA Programming — أكبر موسوعة تعليم البرمجة والتقنيات.
