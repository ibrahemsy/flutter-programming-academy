# SPA Programming

موسوعة تعليم البرمجيات ومهارات الحاسوب — تطبيق Flutter بواجهة عربية.

## الهوية

- **اسم التطبيق:** SPA Programming
- **الاسم الظاهر:** أكاديمية البرمجة
- **ملفات الهوية البصرية:** لم يُدرج ملف شعار مستقل في شجرة المستودع الحالية؛ يجب توفير الأيقونة النهائية قبل النشر.

## المحتوى التعليمي

يتضمن المستودع حالياً 68 منهجاً تعليمياً بصيغة JSON ضمن `assets/courses/`، من بينها:

- Python ومناهج البرمجة والتقنية المتاحة.
- محاسبة 1.
- محاسبة 2.
- محاسبة التكاليف.
- برنامج الأمين.
- مناهج C وC standard libraries وC++ standard library وBash.
- HTML وCSS وأساسيات الحاسوب والثقافة الرقمية وMicrosoft Word وExcel وPowerPoint.
- إدخال البيانات ومهارات الطباعة السريعة ومكتبات Dart وJava وJavaScript وTypeScript.
- Django وNode.js ومكتبات Go وKotlin.
- البريد الإلكتروني الاحترافي ومهارات الإنترنت وصيانة الحاسوب ومكتبات PHP.
- لغة R ومكتباتها وReact وReact Native وRuby وRust وScala وSolidity وSpring وSwift وVue ومكتباتها.

المناهج الأربعة المحاسبية تتضمن خمسة مستويات و50 درساً لكل منهج، مع اختبارات مرحلية ونهائية. المناهج الأربعون المضافة محتوى عربي جديد أُنشئ للمشروع، وليست استعادة حرفية لملفات أرشيف سابق. راجع `assets/courses/COURSE_CATALOG_PENDING.md` لتفاصيل حالة المحتوى وبوابة المراجعة.

## المتطلبات

- Flutter stable.
- Dart SDK 3.0 أو أحدث (وفق قيد المشروع في `pubspec.yaml`).
- Android SDK عند بناء أو تشغيل نسخة Android.

## التشغيل محلياً

```bash
flutter pub get
flutter run
```

## بناء Android

إذا لم يكن مجلد `android/` موجوداً في نسخة العمل، أنشئ ملفات منصة Android أولاً:

```bash
flutter create --platforms=android .
```

ثم ابنِ نسخة Debug للاختبار:

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build apk --debug
```

سيظهر ملف APK في:

`build/app/outputs/flutter-apk/app-debug.apk`

لتثبيته على هاتف موصول مع تفعيل USB debugging:

```bash
flutter devices
flutter install -d <device-id>
```

## التحقق الآلي وملفات APK

يعمل GitHub Actions على تحليل Dart وتشغيل الاختبارات وبناء APK. تُرفع ملفات البناء كـ Artifacts في صفحة Actions لمدة 14 يوماً:

- `academy-accounting-debug-apk`: نسخة Debug للاختبار.
- `academy-accounting-release-test-apk`: نسخة Release-mode للاختبار، وليست إصدار متجر موقعاً بمفتاح نشر.
- `academy-accounting-release-test-aab`: حزمة App Bundle للاختبار، وليست حزمة إنتاج موقّعة.

## النشر

راجع دليل تجهيز الإصدار النهائي والنشر:

`store/PUBLISH_GUIDE_AR.md`

**ملاحظات مهمة قبل النشر:** تقدم الدروس ونتائج الاختبارات محفوظة محلياً على الجهاز حالياً، ولا توجد مزامنة سحابية أو حسابات مستخدمين. كما أن ملفات Release التي ينتجها CI هي ملفات اختبار غير موقّعة بمفتاح نشر إنتاجي. لا تنشرها على Google Play قبل إعداد توقيع إنتاجي، ومراجعة الخصوصية وبيانات المتجر، واختبار التطبيق على أجهزة فعلية.
