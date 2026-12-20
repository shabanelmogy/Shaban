# المرحلة السادسة — خطة التنفيذ

| Status | Owner verification pending |
| --- | --- |
| Draft | yes |

المرحلة مفتوحة. مرجع النطاق هو [المرحلة 6](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves) وعمود المرحلة في [سجل الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md). يشمل ذلك 32 مدخلًا، منها 28 برقم K وأربعة دون رقم. لا يُستنتج النجاح من إغلاق المرحلة الخامسة.

## نطاق التنفيذ ومعايير القبول

1. تتبع تمويل المركبات والأصول والمخزون والمشتريات والورشة والنقل والموارد البشرية والمتابعة والبنوك إلى مستنداتها. افحص إعدادات كل مدخل والفرع والفترة والصلاحية وسلوك البيانات الفارغة.
2. طابق الأستاذ والميزان والدخل والأرصدة الافتتاحية والحركات والإلغاء والإقفال وفق [T25](END_TO_END_TEST_SCENARIOS.md#t25) و[A15](ACCOUNTING_VALIDATION_MATRIX.md#a15). أعد فحص [SC01–SC12](QA_EXECUTION_TRACKER.md#stock-costing) على بيانات معزولة.
3. راجع العربية والإنجليزية والعرض الضيق والكمبيوتر والطباعة والتصدير وفق [T28](END_TO_END_TEST_SCENARIOS.md#t28). سجّل عدد الطلبات وحجم النتائج والوقت وفق [R12](REGRESSION_TEST_MATRIX.md#r12). تظل D12 استرشادية.
4. قارن كل نتيجة ببيانات المصدر. لا يكفي فتح الرابط أو نجاح HTTP أو ملف فارغ. افصل غياب الخيار عن فشله، وفحص المتصفح عن الطابعة الفعلية.

| موضوع | المعيار والمرجع | ما يجب التحقق منه |
| --- | --- | --- |
| التقرير | UI20 وUI21، مكونا report-page وreport-actions، وكشف StatementOfAccount | الفلتر المرسل والنتائج والطباعة والتصدير لنفس النطاق |
| الحسابات | BE17 وواجهة TrailBalance | إجماليات الخادم، وعزل الفروع، وعدم تكرار الآباء والأبناء |
| التجهيز | Master5 واختبارات BranchDataScope وDriverTimeSheet | فصل إنشاء بيانات الاختبار عن صلاحية المستخدم الخاضع للفحص |

## ملحق جاهزية النشر

### هدف الملحق

تحويل نتائج التدقيق التجريبي إلى حزمة جاهزية إصدار قابلة للمراجعة، مع معالجة عناصر التشغيل والأمان والمراقبة التي ظهرت في المراحل السابقة.

## نطاق الجولة الأولى

1. تثبيت قائمة الإصدار والـcommits المنشورة.
2. مراجعة إعدادات Production وHTTPS لكل خدمة.
3. مراجعة أسرار الاتصال وكلمات مرور حسابات التجربة قبل أي نقل إنتاجي.
4. فحص النسخ الاحتياطي والاسترجاع لقواعد بيانات الخدمات الثلاث.
5. إعادة قياس أول تشغيل بعد الخمول وطلبات 503 مع سجل زمني.
6. مراجعة تحذيرات الحزم وحجم Angular وتحديد ما يلزم إصلاحه قبل Production.
7. التحقق من التصدير والطباعة على جهاز فعلي عند توفره.
8. إعداد سجل قبول نهائي منفصل للاعتماد المالي والخارجي.

## قواعد التنفيذ

- لا تُجرى تغييرات على قواعد Production أثناء الجولة التجريبية.
- كل إصلاح يسجل بدليل ونسخة رجوع واختبار إعادة.
- يظل الاعتماد المالي والخارجي قرارًا مستقلًا عن نتائج الاختبارات الآلية.

## نقطة البداية

الدليل الأول في المرحلة السادسة سيكون `Z6-20261220-01` لمراجعة جاهزية الإصدار والإعدادات المنشورة.

## Z6-20261220-01 result

The first readiness round passed profile validation and repeated login stability checks. HTTPS is available on sites 81, 10, and 14. Sites 74 and 75 still fail TLS negotiation and remain HTTP-only. This requires hosting configuration and cannot be completed by changing application code alone.

## Z6-20261220-02 result

The follow-up completed the workstation build and public root probes after short intervals. Backend Release and Angular hosted builds passed with existing warnings. Fifteen public root probes across three rounds returned HTTP 200 with no 503, with the first round slower than the two later rounds. Platform tests passed 226/226 after correcting the test-container registration. Angular lint exhausted available Node memory, and the long Branch Access suite still contains known fixture/InMemory failures. Security and Subscription backups exist, while Operations backup and provider-side restore verification remain blocked by hosting path and permission limitations. See [Z6-20261220-02](evidence/Z6-20261220-02/README.md).

## Readiness evidence only

The readiness checks below do not close the report audit. The phase remains blocked from Production approval by provider SSL, provider-assisted backup/restore evidence, unresolved automated test findings, physical output verification, and independent financial/external acceptance. See [PHASE_SIX_CLOSEOUT.md](PHASE_SIX_CLOSEOUT.md) and [PHASE_SIX_ACCEPTANCE_REGISTER.md](PHASE_SIX_ACCEPTANCE_REGISTER.md).



## Z6-20261220-03 result

The focused regression slice completed at 71/71 after correcting fixture omissions and the non-relational attachment-history test path. A Backend Release rebuild passed with zero errors and four package warnings. See [Z6-20261220-03](evidence/Z6-20261220-03/README.md). The broad Branch Access suite remains an independent SQL-fixture gate.
