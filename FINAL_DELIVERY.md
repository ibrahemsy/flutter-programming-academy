# SPA Programming — دليل التسليم النهائي

## المستودع
- Repo: https://github.com/ibrahemsy/flutter-programming-academy
- Branch: `android-ready`
- لا تدمج إلى main قبل اختبار APK على جهاز حقيقي

## ما هو جاهز
1. تطبيق Flutter/Dart مع واجهة عربية RTL
2. كتالوج 64 منهجاً في `assets/courses/index.json`
3. بناء Android (Debug + Release test) نجح عبر Actions
4. مسار AAB مضاف للنشر على Google Play
5. أرشيف المناهج العميقة قيد الرفع التدريجي (`_bundle/frag_*.b64`)

## ما تحتاجه قبل النشر على المتجر
1. **مفتاح توقيع إنتاجي** (key.properties + keystore) — محلياً فقط
2. اختبار APK على هاتف Android
3. سياسة خصوصية ورابطها
4. لقطات شاشة المتجر + وصف التطبيق
5. استكمال رفع باقي frag إن أردت النسخ العميقة الكاملة داخل المستودع

## أوامر مفيدة
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

## استعادة المناهج من الأرشيف
```bash
cd assets/courses/_bundle
bash restore.sh
```
