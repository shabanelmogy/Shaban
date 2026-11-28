# مراجعة تبويب إدارة المستخدمين

| البند | القيمة |
|---|---|
| الحالة | تنفيذ مراجعة تبويب الإعدادات |
| النطاق | إعدادات الاشتراك، شكل UI06، حفظ BE16 |
| تاريخ المراجعة | ٢١ نوفمبر ٢٠٢٦ |
| قبول المتصفح | معلق |

تُظهر الصورة أربع اختيارات وزر حفظ واحد. يحدد دليل Speed في القسم ١٧ سياق
الإدارة. تتطابق الخيارات مع شاشة ٣٨ بتاريخ ٢٨ أكتوبر ٢٠٢٦، ويثبت مسار
R0103 والتابع `saveUserSettings` في C0431 حفظ اختيارات التبويب معًا.
المرجع المحلي المثبّت لـOdoo لا يمد هذه الشريحة بعقد للتسجيل الذاتي. النطاق
والمطابقة في [العقد](USER_MANAGEMENT_SETTINGS_CONTRACT_FREEZE.md).

## إصلاحات المصدر

- The four choices appear in one compact FormSection using the shared Settings
  options grid. The notice, retry, fixed Save and discard confirmation remain
  available in the same workspace.
- كان التحميل يستخدم واجهة سجلات عامة مع طلب إعدادات بيانات تجريبية منفصل.
  كان فشل الرد قد يترك الصفحة مستعدة لإنشاء سجل بالقيم الابتدائية. تستخدم
  الصفحة الآن طلب قراءة مباشرًا واحدًا عند الفتح دون كاش. يختار الخادم
  أحدث سجل حي للاشتراك عبر مالك BE16 ويمنع الحفظ قبل قراءة سجل صالح
  أو رد ناجح صريح بلا سجل. لا يجري استعلام تعداد أو إعادة قراءة بعد الحفظ.
  زمن الفتح الفعلي يحتاج قياسًا في التطبيق.
- تحفظ واجهة الاشتراك الاختيارات الأربعة في طلب واحد. يملك
  `SettingsWorkspaceAdminEndpointRules` حماية القراءة والحفظ لمدير الاشتراك.
  تظل عمليات الإنشاء الإداري والتفعيل والدخول مرتبطة بمالكيها الحاليين.
  يحدد [المرجع حسب الشاشة](../../references/settings/USER_MANAGEMENT_SETTINGS_BY_SCREEN.md)
  الأدلة والقرارات المطلوبة لأي ربط لاحق.
- موضع شرح الاستخدام بالعربية والإنجليزية هو
  `src/app/modules/UserGuide/content/settings-topics.ts` تحت دليل الإدارة
  والإعدادات. لم تُستحدث مكونات مشتركة، ولم يُستخدم وكلاء فرعيون لهذه الشريحة.

## القاعدة التجريبية

طُبّقت الهجرة `20261121203730_EnforceSingleRegistrationSettingsPerTenant` على
`db_a82a9c_sigmaoperations1` بعد التحقق من وجود سجل حي واحد وعدم وجود
اشتراكات مكررة. احتوى SQL المراجع على فهرس فريد مفلتر على `SubscriptionId`
في جدول `RegistrationSettings` وإدخال سجل الهجرة. أثبت الفحص اللاحق وجود
الفهرس وسجل الهجرة وبقاء سجل الإعدادات وقيمه.

## التحقق الآلي

- نجح بناء Angular بإعداد التطوير، ونجح `ngc -p tsconfig.app.json --noEmit`
  على المصدر النهائي.
- نجح اختبارا Karma المخصصان للتبويب. شملت الحالات منع الحفظ عند فشل
  القراءة أو نقص بياناتها، قبول رد ناجح بلا سجل، عرض الخيارات الأربعة،
  الإرسال من زر الحفظ، والاحتفاظ بالمسودة عند فشل الطلب.
- نجح بناء Release للخلفية ونجح ٧٦ اختبارًا مفلترًا لصلاحيات مساحة
  الإعدادات، بما فيها منع تجاوز قيد مدير الاشتراك عند القراءة والحفظ.
  تحقّق EF من مطابقة النموذج لأحدث هجرة.
- نجح ESLint في ملفات التبويب والدليل والترجمات. أبلغ في الخدمة المشتركة
  عن مخالفتي `prefer-inject` في مُنشئ `BaseService`. أظهر فحص نسخة
  المستودع قبل التعديل المخالفتين نفسيهما.
- روجعت الفروق في مستودعات الواجهة والخلفية والتوثيق، وفُحصت روابط
  المرجع ونطاق ملف الهجرة. لم يُشغّل قبول التطبيق في المتصفح.

## Single-section follow-up

Angular compilation passed with `ngc -p tsconfig.app.json --noEmit`. Both scoped
Karma tests passed, including the check that all four checkboxes render without
an internal tab list. ESLint passed for the six changed TypeScript and HTML
files. Browser appearance remains pending.

Suggested commits for this follow-up:

- Frontend: `fix(settings): show user management choices in one section`
- Documentation: `docs(settings): record the simplified user management layout`

## تحقق المالك

Open the tab as a tenant administrator and check that all four choices appear
together in Arabic and English. Edit and save, then reopen the tab to verify the
stored choices. Check the discard confirmation and denied access for a
non-admin. Browser acceptance remains pending.

## مقترحات تسجيل التغييرات

- للواجهة `fix(settings): align user management editor with singleton reads and writes`
- للخلفية `fix(settings): enforce one registration settings row per tenant`
- للتوثيق `docs(settings): map registration preferences to consuming screens`
