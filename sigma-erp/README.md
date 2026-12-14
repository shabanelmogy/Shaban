# وثائق Sigma الحالية

ابدأ من [تعليمات مساحة العمل](workspace/AGENTS.md) ثم
[قواعد سير العمل](workspace/.agents/SIGMA_WORKFLOW_RULES.md).
اختر المسار المناسب للمهمة واقرأ الأقسام المرتبطة بها.

| احتياجك | نقطة البداية |
|---|---|
| إنشاء شاشة | [مسار الإنشاء](#إنشاء-جديد) |
| مراجعة شاشة | [مسار المراجعة](#مراجعة-وضع-قائم) |
| فهم دورة عمل أو حساب | [المراجع الوظيفية](#مراجع-العمل-الوظيفية) |
| متابعة قرار مفتوح | [القرارات المؤجلة](#القرارات-المؤجلة) |
| اختيار المهارة | [مهارة المشروع](#المهارات-المستخدمة) |
| صياغة الطلب | [مرجع الأوامر](SIGMA_COMMAND_REFERENCE_AR.md) |

## إنشاء جديد

١. حدّد [حجم المهمة](master/01-governance-and-review-principles.md#proportional-process)
واختر نوع الشاشة من [الكتالوج](ui/screens/00-catalog.md). افحص المكوّنات
المشتركة المتاحة. للتغيير الكبير أو الغامض راجع
[متى يلزم التخطيط](master/01-governance-and-review-principles.md#maintenance-and-evolution-planning-before-implementation)
و[حزمة التخطيط](recipe-system/generated/PLAN-00-maintenance-evolution.md) بعد فحصها.

٢. قارن [المراجع الوظيفية](#مراجع-العمل-الوظيفية) بالمصدر والعقود الحالية.
ثبّت [العقود التي ستستهلكها الشاشة](master/04-required-decisions-artifacts-and-contract-invariants.md)
وسجّل القرارات الناقصة قبل تنفيذ الجزء المعتمد عليها.

٣. اتبع كتل الواجهة والخلفية التي يحددها نوع الشاشة، ثم راجع
[المطابقة ودليل المستخدم](master/07-end-to-end-reconciliation-and-final-report.md).

مثال للطلب

> أنشئ شاشة عرض العملاء وفق الوثائق الحالية، وراجع المكونات المشتركة قبل التنفيذ.

## مراجعة وضع قائم

١. راجع [حدود الأمر](workspace/.agents/SIGMA_WORKFLOW_RULES.md#2-task-modes-and-commands)
و[افتتاحية المراجعة](master/01-governance-and-review-principles.md#opening-disclosure-and-reference-sequence)
و[خطة التغطية](master/01-governance-and-review-principles.md#planning-a-review).

٢. ابحث باسم الميزة في [المراجعات المعتمدة](workspace/reviews/).
ابدأ بملخص الحالة إن وجد ثم افتح العقد والقسم المطلوب من المراجعة.

```text
workspace/reviews/**/<FEATURE>_*.md
```

٣. حدّد [نوع الشاشة](ui/screens/00-catalog.md) وقارن مسار العمل من الإدخال
إلى النتيجة بالمراجع والعقود. سجّل الفجوات والأدلة وفق
[متطلبات تسليم المراجعة](master/07-end-to-end-reconciliation-and-final-report.md#coverage-of-a-screen-review).

مثال للمراجعة فقط

> راجع شاشة العملاء واعرض النتائج دون تعديل أي ملف.

مثال للتنفيذ

> راجع شاشة العملاء ونفذ الإصلاحات المؤكدة ثم أكمل المطابقة ودليل المستخدم.

## مراجع العمل الوظيفية

### الأساس سبيد، وOdoo مكمل للنقص والغموض

ابدأ من [دليل سبيد وشرح الشاشة الأصلي](references/speed-analysis/README.md)
ثم تتبّع [الكود المؤرخ](references/speed-analysis/2026-10-28/README.md)
و[دورة العمل](references/speed-analysis/2026-10-28/workflows/00-review-cycles.md).
للنقص أو الغموض المتبقي راجع [وثائق أودو](references/odoo-rental/README.md)
وفق [ترتيب الأدلة](master/02-screenshot-and-visual-evidence-policy.md#speed-first-odoo-fills-missing-or-unclear-concepts).
للتأجير يتوفر [شرح عربي](references/odoo-rental/2026-11-02/CAR_RENTAL_GUIDE_AR.md)
و[جدول مقارنة](references/odoo-rental/2026-11-02/COMPARISON_MATRIX.md).

طبّق [قاعدة مراجعة الدليل](master/02-screenshot-and-visual-evidence-policy.md#mandatory-analysis-guide-review-before-screen-contracts)
و[مقارنة التفاصيل الوظيفية](master/02-screenshot-and-visual-evidence-policy.md#reference-product-functional-detail-target)
عند الإنشاء والصيانة. ارجع إلى مصدر سيجما لإثبات السلوك الحالي وإلى العقد لحسم القاعدة المحلية.

### نظام دقة الأرقام وتقريب الكميات

راجع [سياسة الأرقام والتقريب](references/numeric-policy/README.md) عند إنشاء حقل رقمي أو مراجعة حساب.

### إعدادات العملاء المؤثرة في الفواتير

طابق [إعدادات الفرد والشركة](references/customer-billing/README.md) مع عقد نوع الفاتورة قبل تعديل الإصدار أو التجميع أو الحسابات.

### إعدادات النظام واستخدامها في مراجعة الشاشات

استخدم [مرجع الإعدادات](references/settings/README.md) و[فهرس الحقول](references/settings/FIELD_CATALOG.md)
لتتبّع الإعداد من الحفظ إلى موضع استخدامه الفعلي.

## القرارات المؤجلة

يوضح [فهرس القرارات](workspace/reviews/Deferred/README.md) ما ينتظر حسم المالك.
وجود قرار في الفهرس لا يمنح تفويضًا بتنفيذه.

## المهارات المستخدمة

تحدد [مهارة شاشات سيجما](workspace/.agents/skills/sigma-screen-refactor/SKILL.md)
الكتل اللازمة للشاشة. استخدم مهارات المنهج والمخرجات حسب الحاجة،
ومهارة إنشاء المهارات عند صيانة المهارة نفسها.

## أين توجد القاعدة الحالية؟

| المجال | المرجع |
|---|---|
| التحليل والمراجعة | [الدليل الرئيسي](SIGMA_FEATURE_REVIEW_MASTER.md) |
| بناء الواجهة | [كتاب الواجهة](SIGMA_UI_PATTERNS.md) |
| الخدمات والحفظ | [كتاب الخلفية](SIGMA_BACKEND_PATTERNS.md) |
| العقود والأعمال الأخيرة | [فهرس المراجعات](workspace/reviews/INDEX.md) |
| التغييرات السابقة | [سجل التغيير](CHANGELOG.md) و[الأرشيف](archive/README.md) |

## كيف يقرأ الوكيل الوثائق الآن

راجع [قواعد القراءة حسب حجم المهمة](workspace/.agents/SIGMA_WORKFLOW_RULES.md#3-proportional-tier-and-opening)
و[تنظيم الكتل والملخصات](master/08-packet-generation-and-governance.md#current-state-entry-and-execution-skill).
توضح [خريطة المشروع](workspace/PROJECT_MAP.md#1-repository-layout) أماكن التطبيقات وعلاقتها بمستودع التوثيق.

## فحص الحزم والوثائق

شغّل الأمرين من جذر التوثيق. المسارات مستقلة عن مكان تثبيت التطبيق.

```powershell
.\recipe-system\Generate-SigmaRecipes.ps1 -Check
.\recipe-system\Check-BookReferences.ps1
```

راجع [نطاق الفحص وخيارات المسارات](recipe-system/README.md#read-only-companion-checks)
و[قواعد تحديث الحزم](master/08-packet-generation-and-governance.md#packet-rules).
