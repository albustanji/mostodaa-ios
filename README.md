# مستودع مسروجي — iPhone / Capacitor

هذا المشروع يحول الـFrontend الحالي إلى تطبيق iPhone باستخدام Capacitor.

## مهم

- الـBackend الحالي لا يتم تضمينه داخل التطبيق.
- التطبيق يستمر باستخدام API الحالي.
- صور الفواتير تستمر بالمرور عبر الـBackend إلى Cloudflare R2.
- لا توجد مفاتيح Cloudflare أو Apple أو API keys داخل المستودع.
- Bundle ID الحالي: `com.mostodaa.masrouji`

## على Windows

لا تحتاج Xcode على Windows. يمكنك رفع هذا المشروع إلى GitHub.

## بناء iOS عبر Codemagic

الملف `codemagic.yaml` مجهز لبناء IPA وإرساله إلى TestFlight.

قبل تشغيله ستحتاج Apple Developer Program وApp Store Connect، ثم إعداد Codemagic Apple Developer Portal integration باسم يطابق القيمة في `codemagic.yaml`.

في Codemagic يجب أن تكون App Store Connect API key بصلاحية App Manager، وأن يتم إعداد توقيع iOS للتطبيق ذي Bundle ID:

`com.mostodaa.masrouji`

بعد ذلك شغّل workflow:

`Mostodaa iOS TestFlight`

## الكاميرا

الواجهة الحالية تستخدم منطق رفع الفاتورة الموجود أصلًا. تمت إضافة Capacitor Camera بحيث يفتح iPhone الكاميرا/الصور من داخل التطبيق، ثم يعاد استخدام دالة معالجة الفاتورة الحالية.

## Cloudflare R2

لا تعدّل إعدادات R2 في هذا المشروع. التطبيق يرسل `invoiceImage` إلى الـBackend، والـBackend هو المسؤول عن تخزين الصورة في R2.

## ملاحظات قبل App Store النهائي

1. مراجعة اسم التطبيق وBundle ID.
2. استبدال أيقونة الاختبار إذا أردت تصميمًا نهائيًا.
3. إضافة سياسة الخصوصية ورابطها في App Store Connect.
4. تجهيز screenshots للـiPhone.
5. مراجعة وصف التطبيق وبيانات App Store Connect.
