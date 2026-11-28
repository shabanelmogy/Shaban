# حالات تحتاج إلى دليل إضافي — Sigma

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| آخر تحديث | 2026-10-03 |
| الغرض | حفظ الحالات المشكوك في أثرها لمراجعتها لاحقًا وفق قرار المالك |

## طريقة استخدام السجل

نسجل لكل حالة السلوك الذي أثبته المصدر، والأثر المحتمل، والدليل الناقص،
وطريقة التحقق، وقرار المالك. حالة `Uncertain` تتبع
[Master block 4](master/04-required-decisions-artifacts-and-contract-invariants.md#artifact-status-and-closure-g3-2026-10-01).
عند إثبات الأثر يُحدّث السجل ويُربط بمراجعة الميزة وخطة الإصلاح؛ بدء التنفيذ
يحتاج تفويضًا يشمل الحالة. الاحتفاظ بالشرح السابق يوثق سبب تغيير التقييم.

## فهرس الحالات

| ID | الموضوع | تقييم الدليل | قرار المالك | المطلوب لإعادة المراجعة |
|---|---|---|---|---|
| SUS-001 / R3 | توقف التحميل العميق عند تكرار نوع علاقة | شرط المصدر مؤكد؛ نقص بيانات مطلوبة في شاشة أخرى غير مثبت | مؤجل بطلب المالك — 2026-10-03 | مسار مستخدم فعليًا + علاقة مطلوبة في DTO/UI + مقارنة المتوقع بالفعلي |
| SUS-002 / R6 | تحميل علاقات زائدة في استعلامات القوائم العامة | تحميل العلاقات مؤكد؛ بطء قائمة بعينها غير مقاس | متابعة أثناء مراجعة كل قائمة — 2026-10-03 | تتبع endpoint الفعلي + مطابقة الاستعلام مع ListVM وأعمدة القائمة |
| SUS-003 | Opening-balance allocation across screens | Credit Notes includes eligible customer opening balances. Other allocation entry points need review. | Future cross-screen review requested by owner — 2026-11-24 | Check eligible opening-balance types, access, available amounts, and reversal behavior per screen. |
| SUS-004 | Credit Notes operation performance | The owner reported slow initial list opening. Stage timings are pending. | Review and optimize view, create, edit and delete — 2026-11-24 | Apply [Master5 topic 05/02](master/05/02-performance-loading-cache-evidence.md#view-create-edit-and-delete-performance) and the [Credit Notes review](workspace/reviews/CREDIT_NOTES_MAINTENANCE_EVOLUTION_PLAN.md#view-create-edit-and-delete-performance). |

## SUS-003 — Opening-balance allocation across screens

The On Account Credit Note action settles an eligible posted customer opening debit on the same control account and in base currency. The allocation links existing journal lines. Company-wide opening balances retain their existing branch ownership. See the [Credit Notes allocation contract](workspace/reviews/CREDIT_NOTES_ON_ACCOUNT_ALLOCATION_CONTRACT_FREEZE.md).

When reviewing other screens, trace their allocation readers and writers, including Receipts, Debit Notes and Journal Vouchers. Check the customer or supplier control account, access to branchless entries, balances after partial settlement, and lifecycle guards for replacement or reversal. Review each screen’s supported direction and opening-balance type against its owning contract.

## SUS-001 — توقف التحميل العميق عند تكرار النوع

### الدليل الموجود

في [Repository.LoadNavigationsRecursiveAsync](<F:/My Work/Sigma/SigmaBackend/SiGma.Repos/Repository/Repository.cs:475>)،
يستخدم `inverseAlreadyVisited` زيارة **النوع** لمنع تحميل reference أو
التعمق داخل collection، مع وجود visited أخرى بالمفتاح `(Type, Id)`.
قد يتوقف التعمق عندما يكون السجل التالي من نوع سبق زيارته، ولو اختلف رقمه.

يوجد مستهلك فعلي للتحميل المشترك:

`CompanyPartnerService.getDetails`
→ `GET /Company/GetByWithNavigationsId/{id}`
→ `Service.DetailWithNavigationsAsync`
→ `GetByIdDeepAsync`.

عقد CompanyDetailVM يحتوي Drivers/Documents/Contacts؛ وجود هذه الحقول
ومسار التحميل وحدهما لا يثبت أن قيمة مطلوبة منها تضيع بسبب شرط النوع.

### تصحيح مثال الحسابات

شجرة دليل الحسابات الحالية تستخدم
[AccountService.GetAccountNestedListAsync](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/AccountServices/AccountService.cs:151>)
عبر `GET /Account/TreeList`؛ تقرأ الحسابات وتبني الشجرة من ParentId.
لا تستدعي GetByIdDeepAsync. نموذج تفاصيل الحساب الحالي يستخدم `/Account/GetById`.

مثال مستويات الحسابات في المراجعة السابقة يخص endpoint الموروث
`/Account/GetByWithNavigationsId`؛ لا يثبت خللًا في شاشة دليل الحسابات الحالية.

### ما ينقص لإثبات الأثر

1. تحديد شاشة تستعمل التحميل المشترك، وعلاقة بعينها تحتاجها الشاشة.
2. توثيق IDs والعلاقات التي تجعل شرط النوع يمنع تحميل تلك العلاقة.
3. مقارنة الـ DTO المتوقع بالاستجابة الفعلية، وتحديد الحقل الناقص.
4. التأكد أن النقص سببه loader، وليس mapping أو فلترة أو بيانات غائبة.

يمكن تتبع المسار في المصدر أولًا، ثم تجربة طلب القراءة عند تصريح المالك
بالتحقق التشغيلي. لم تُنفذ تجربة API أو DB أو اختبار runtime لهذه الحالة.

### القرار الحالي

**مؤجل بطلب المالك:** «تخطاها الوقتى وممكن نعمل ملف حالات مشكوك فيها فى documentation».
لا تغيير للـ loader في هذه المتابعة. عند العودة، تُحدّد العلاقات المطلوبة
وحماية الدوران وحجم graph قبل اختيار الإصلاح.

التفاصيل التاريخية:
[توضيح R3 في مراجعة Repository](<F:/My Work/Sigma/reviews/REPOS_COMPREHENSIVE_FEATURE_REVIEW.md>).

## SUS-002 — مراجعة العلاقات المحملة مع كل قائمة

### الدليل الموجود وحدوده

في [Repository.FindAllByAsync](<F:/My Work/Sigma/SigmaBackend/SiGma.Repos/Repository/Repository.cs:299>)
و[GetAllWithNavigationsAsync](<F:/My Work/Sigma/SigmaBackend/SiGma.Repos/Repository/Repository.cs:379>)،
تُضاف العلاقات المسجلة في EF تلقائيًا باستخدام `Include`، دون اختيارها وفق
احتياج القائمة. تحميل عدة collections شقيقة قد يضاعف صفوف SQL وحجم البيانات
قبل تجميع النتائج. السلوك مؤكد من المصدر؛ لم يُقَس زمن التنفيذ أو يثبت بطء
شاشة محددة بسببه.

مثال توضيحي: endpoint الموروث `GET /Company/GetAllWithNavigations` قد يحمّل
Contacts وDrivers وDocuments وCreditCards. وجود 5 و10 و4 و2 صفوف على الترتيب
لشركة واحدة قد ينتج نحو `5 × 10 × 4 × 2 = 400` صف SQL في استعلام الوصل.
الأعداد افتراضية لتوضيح الأثر، وليست بيانات أو قياسًا من قاعدة المالك.
قائمة Companies المعتادة تستخدم بالفعل
[CompanyService.MaterializeListAsync](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CompanyService.cs:47>)
مع `ProjectTo<CompanyListVM>`؛ لذلك المثال لا يثبت أن هذه الشاشة تستعمل
endpoint العلاقات العام أو تعاني البطء المذكور.

### المطلوب أثناء مراجعة كل قائمة

1. تتبع طلب الواجهة حتى استعلام الخدمة الفعلي؛ لا يكفي وجود method عامة.
2. مطابقة الحقول والعلاقات المحملة مع أعمدة القائمة وListVM وبيانات الأفعال.
3. عند وجود تحميل زائد، استخدام `Select` أو `ProjectTo` وفق نمط الميزة،
   أو تحديد العلاقات المطلوبة فقط إذا كان تحميل الكيانات لازمًا.
4. إذا كانت عدة collections كاملة مطلوبة فعلًا، تقييم `AsSplitQuery`
   وحدود عدد النتائج وعدد الطلبات واتساق القراءة؛ لا تعميمه على Repository.
5. تسجيل المستهلك والأثر المؤكد في مراجعة القائمة، مع إبقاء أي قياس تشغيلي
   غير منفذ معلنًا كذلك.

### القرار الحالي

المالك: «ممكن تذكرها فى الملاحظات انا طبيعى براجع كل القوائم».
تُتابع الملاحظة ضمن مراجعة كل قائمة؛ لا إصلاح عام للـRepository في هذه المهمة.
التفاصيل التاريخية في
[R6 بمراجعة Repository](<F:/My Work/Sigma/reviews/REPOS_COMPREHENSIVE_FEATURE_REVIEW.md>).

## بيانات أي حالة جديدة

- ID وعنوان الحالة.
- المسار الفعلي ومراجع المصدر.
- ما أثبته المصدر وما يزال احتمالًا.
- الأثر المحتمل والشروط اللازمة لحدوثه.
- الدليل الناقص وطريقة التحقق.
- قرار المالك وتاريخه.
- النتيجة عند العودة، ورابط مراجعة الإصلاح إن ثبتت المشكلة.
