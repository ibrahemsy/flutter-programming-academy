# بناء نسخة Android — الفرع الموحد

## بناء محلي

يتطلب Flutter stable وAndroid SDK وJava 17.

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter create --platforms=android .
flutter build apk --debug
```

ملف الاختبار الناتج:
`build/app/outputs/flutter-apk/app-debug.apk`

## تنزيل نسخة CI

1. افتح تبويب Actions في مستودع GitHub.
2. اختر تشغيل **Flutter validation** المرتبط بالفرع `develop/unified-curriculum`.
3. انتظر حتى تكتمل جميع الخطوات بنجاح.
4. نزّل Artifacts من صفحة التشغيل:
   - `academy-accounting-debug-apk`: نسخة Debug للاختبار.
   - `academy-accounting-release-test-apk`: APK مبني بوضع Release للاختبار.
   - `academy-accounting-release-test-aab`: AAB للتحقق من مسار البناء.

ملفات Release التجريبية لا تعني أنها موقعة بمفتاح نشر Google Play. لا ترفعها إلى المتجر قبل إعداد توقيع إنتاجي وحفظ keystore وكلمات مروره خارج المستودع وخارج المحادثة.

## حالة المنصات والخصوصية

- ينشئ CI ملفات Android عند الحاجة باستخدام `flutter create --platforms=android .`.
- التقدم والنتائج محفوظة محلياً عبر SharedPreferences.
- لا توجد حالياً حسابات مستخدمين أو مزامنة سحابية.
- يجب اختبار APK على أجهزة Android فعلية قبل الإصدار العام.
