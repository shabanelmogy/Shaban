# الخطة الرئيسية لمراجعة النظام وضمان الجودة · Full System Audit & Quality Assurance

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

[تغطية المسح](DATA_RESET_COVERAGE.md) · [سجل التنفيذ](QA_EXECUTION_TRACKER.md) · [العيوب](DEFECT_REGISTER.md) · [المحاسبة](ACCOUNTING_VALIDATION_MATRIX.md) · [التكامل](INTEGRATION_TEST_MATRIX.md) · [التجاوب](RESPONSIVE_UI_QA_MATRIX.md) · [اختبارات منع التراجع](REGRESSION_TEST_MATRIX.md) · [القبول](QA_ACCEPTANCE_CRITERIA.md)

**الهدف** · إثبات أن دورة التأجير من العميل إلى العقد والفاتورة والتحصيل والتقرير صحيحة، وأن المحاسبة والموارد البشرية والعمليات المساندة تتبادل بيانات متسقة. لكل قرار نحدد مصدره وتوقيت تطبيقه وأثر تعديله ومصير بياناته عند إعادة الضبط.

**حدود التسليم** · أُغلقت [المرحلة صفر للبيئة التجريبية](PHASE_ZERO_AUDIT_RESULTS.md#trial-exit) يوم 14 ديسمبر 2026. شمل الفحص تشغيل المواقع الخمسة محليًا، والتحقق من [فصل قواعد الاستضافة](PHASE_ZERO_AUDIT_RESULTS.md#hosted)، والدخول وقراءة البيانات في المتصفح، ومطابقة ملفّي Excel لشركتين محليتين. أُجّل العمل على الإنتاج بقرار المالك، مع الاحتفاظ بنتيجة فشل I12 لحين إعادة الفحص قبل التشغيل الفعلي. اقتصرت تغييرات الكود السابقة على ثلاثة ملفات اختبارات. لم تتغير ملفات التطبيق أو إعداداته في دورة الإغلاق.

**المرحلة الأولى قيد التنفيذ** · بتاريخ 14 ديسمبر 2026 شملت [الجولة الثانية](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02) فحوصًا جزئية للمداخل الـ11. نجح 274 من 289 اختبارًا خلفيًا مختلفًا في الجولتين، ونجحت اختبارات الواجهة الـ314 عند الإعادة بعد إخفاق حالتين في التشغيل الأول. [سجل المراجعة](DEFECT_REGISTER.md#wave-one-follow-up) يوضح أسباب الإخفاقات وقراري إثبات الشيك وإلغاء سند البطاقة. لم تُغلق أي شاشة بعد.

في [الجولة الثالثة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-03) طابقت المراجعة 8 ملفات للسندات و8 لميزان المراجعة مع نتائج SQL محلية، وشملت [تقارير التحصيل حسب الفرع](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-reports). يظل فحص دورة العمل الكاملة بحسابات فعلية على بيئة التجربة مفتوحًا.

في [الجولة الرابعة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) بتاريخ 15 ديسمبر 2026، نجحت المطابقة البنكية في ست حالات ووصل عدد حالات السندات الناجحة محليًا إلى 15 من 28. ما زالت [تواريخ الشيكات وحالة عقد البيع وصافي البطاقات](DEFECT_REGISTER.md#banking-review) قيد المراجعة. لم تُعتمد المرحلة بعد.

في [الجولة الخامسة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) نجحت العينات المحلية لحالات السندات الـ28 بعد إصلاح الشيكات وتسويات البطاقات ومنع مراكز التكلفة المتوقفة. أجّل المالك تغيير أولوية الإعدادات في [D06](BUSINESS_RULES_DECISION_REGISTER.md#d06). [ورقة المطابقة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05) توضح المتبقي لكل شاشة قبل الاعتماد المستقل للمرحلة الأولى.

في [الجولة السادسة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) اختُبرت صلاحيات ستة حسابات محلية واعتماد ثلاثة سندات وطباعة أربعة ملفات وتصدير سبعة ملفات Excel. تطابقت حركات العميل والمورد مع الأستاذ في ثلاث فترات. تُسجل نتيجة مستحقات المورد بشكل منفصل في [سجل المراجعة](DEFECT_REGISTER.md#retest-06). يظل اعتماد المالية والمالك مفتوحًا.

في [الجولة السابعة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) اتأكد قرار عرض كل مستحقات المورد حتى نهاية اليوم المحدد. اتطابق المتبقي 40 مع الأستاذ وملفات التصدير. اتمنع تكرار تخصيص نفس الرصيد عند الاعتماد المتزامن على نسخة مستعادة. تظل قياسات الأداء محلية، ولا يُعتمد الإغلاق النهائي قبل المراجعة المستقلة.

تضم [ورقة المطابقة المالية](PHASE_ONE_FINANCE_RECONCILIATION.md) نتائج 150 قراءة محلية وحركة 22 قيدًا مرحّلًا. تظل المرحلة الأولى مفتوحة لحين الاعتماد المالي المستقل.

في [الجولة الثامنة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) تمت مراجعة التزامن في الشيكات، وانقطاع التنفيذ قبل تثبيت المعاملة، وفقد الرد بعد الحفظ، وترقيم القيود بين فرعين. صُححت قائمة طرق الدفع في سند القبض. بناءً على طلب المالك تظل المرحلة الأولى مفتوحة حتى الاعتماد المالي المستقل، وقياسات الأداء استرشادية فقط.

كشفت [الجولة التاسعة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-09) تعذّر الوصول لإجراءات الصفوف وتفاصيل كشف المورد في بعض المقاسات. نجحت 24 قراءة للأستاذ بنفس المهلة دون تكرار الخطأ، وما زال السبب الدقيق قيد المراجعة. يظل القبول معلقًا لحين معالجة مشكلات العرض والاعتماد المالي المستقل.

في [الجولة العاشرة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) نجح التحقق المحلي من إصلاحات الموبايل، وتطابقت 150 قراءة مالية و48 قراءة أداء نهائية. تظل المرحلة مفتوحة لحين استكمال القبول و[المراجعة المالية المستقلة](PHASE_ONE_FINANCE_REVIEW_AR.md).

في [الجولة الحادية عشرة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) نجحت الحالات الخلفية السابقة وعددها 485، واختبارات الواجهة وعددها 367. أظهر التوسّع [17 فشلًا إضافيًا في اختبارات كتالوج الصلاحيات](DEFECT_REGISTER.md#retest-11). تطابقت الأرصدة في 32 قراءة أداء و8 حالات للعملة الأجنبية. تظل المراجعة المالية معلّقة.

في [الجولة الثانية عشرة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) نجحت كل الحالات الـ17 التي فشلت في الجولة السابقة. أُرفقت [معاينة ملكية البيانات](DATA_RESET_COVERAGE.md#voucher-ownership-12) دون حذف أي بيانات. لم يُعتمد الإغلاق المالي.

## ابدأ من هنا

بدأت [المرحلة الخامسة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-01) يوم 20 ديسمبر 2026. نجح إصلاح [T14 محليًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-02). راجع [الصرف والطباعة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) و[اختبارات الإجازات والخصومات ومطابقة الأستاذ](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05) و[مسار التسوية النهائية والإلغاء](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06) و[الاستثناءات المتبقية بعد التصحيح](DATA_CORRECTION_REGISTER.md#z5-05) قبل اعتماد المرحلة. راجع [ملاحظات المرحلة الرابعة المفتوحة](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#handoff-5) بالتوازي. تبقى مراجعة التحويلات R مرتبطة بكل مسار حتى القبول الشامل.

بدأت [المرحلة الثالثة](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md) يوم ١٦ ديسمبر ٢٠٢٦. بدأت اختبارات [الحالات الأربع](QA_EXECUTION_TRACKER.md#wave-three-01) مع توثيق قراري الحظر والتعرفة والمرفقات. راجع [إعدادات كل شاشة](PHASE_THREE_SCREEN_SETTINGS.md) و[عينة التجربة](DATA_CORRECTION_REGISTER.md#trial-three) قبل تنفيذ دورة التسليم الكاملة. الاعتمادات السابقة مفتوحة.

بدأت [المرحلة الثانية](PHASE_TWO_BILLING_AUDIT_RESULTS.md) يوم 16 ديسمبر 2026. سجّلت [الجولة الثالثة](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) قرار إعادة الفوترة وإصلاح حجز إشعار الخصم المعلّق. اختبرت [الجولة الرابعة](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) التزامن على SQL Server محلي والطباعة وشاشات الموبايل والكمبيوتر. اختبرت [الجولة الخامسة](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) دورة الشراء والسداد والمرتجع والإشعار، وشملت [تصحيح بيانات التجربة](DATA_CORRECTION_REGISTER.md#batch-05) ومراجعة المراحل السابقة. غطت [الجولة السادسة](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) التحصيل والتخصيص المتزامن والإلغاء وتقرير الضريبة وطباعة المقدم. حُصرت [الحالات القديمة](DATA_CORRECTION_REGISTER.md#review-06) دون تغيير الاستضافة. غطّت [الجولة السابعة](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) صافي الاستلام والتقييم والطباعة والتنقل والخصم والإقرار وإقفال الشهر و[عينة العرض](DATA_CORRECTION_REGISTER.md#review-07). اعتمد المالك [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03) دون تغيير التجميع أو القيود. نجح [اختبار فاتورة المورد ١١ بعد نشر الموقعين ٧٤ و٧٥](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08). افصل [نتائج التنفيذ المحلي](QA_EXECUTION_TRACKER.md#wave-two-07) عن [الاعتماد الخارجي المفتوح](PHASE_TWO_EXTERNAL_REVIEW_AR.md) و[إعادة التحقق من الإصلاحات](DEFECT_REGISTER.md#wave-two-07). تظل المرحلة الأولى مفتوحة إلى حين [الاعتماد المالي المستقل](PHASE_ONE_FINANCE_REVIEW_AR.md).

[Start checklist](EXECUTION_READINESS.md#start) · [Progress dashboard](QA_PROGRESS_DASHBOARD.md) · [Vouchers](VOUCHER_QA_VARIANTS.md) · [Document lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) · [Customer portal](PLATFORM_QA_MATRIX.md) · [Performance and recovery](PERFORMANCE_AND_RECOVERY.md)

| المطلوب | أين نتابعه | نتيجة هذه الجولة |
|---|---|---|
| معرفة نقطة بدء مراجعة أي شاشة | [سجل الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) | 258 جذرًا داخل ERP، إضافةً إلى الدخول والأخطاء. 11 من الإجمالي للتحويل فقط |
| الوصول للإنشاء والعرض والتعديل والتقرير | [المسارات والقوائم](ROUTE_AND_MENU_INVENTORY.md) | 610 تسجيل مكوّن و82 تحويلًا، و333 تعريف رابط قائمة |
| فهم نطاق إعداد واختباره | [مصفوفة الإعدادات](SETTINGS_MASTER_MATRIX.md) | 27 تبويبًا و8 مداخل متخصصة خارجها |
| البحث باسم الخاصية | [فهرس الحقول](SETTINGS_FIELD_INVENTORY.md) | 946 سجلًا من نماذج الإعدادات، منها 311 في Common و181 مفتاحًا رئيسيًا للترقيم |
| أثر اختيارات داخل بطاقة أو مستند آخر | [العلاقات](CROSS_SCREEN_IMPACT_REGISTER.md) | 236 سجل أثر مقترحًا تغطي 260 مدخلًا، منها 11 لفوترة العميل مع مطابقة 26 حقلًا مشتركًا واختيار إضافي للشركات |
| تصحيح بيانات كل مرحلة والمراحل السابقة المتأثرة | [سجل التصحيح](DATA_CORRECTION_REGISTER.md#gate) | حصر وتصنيف، نسخة للقيم السابقة، تجربة تراجع، مقارنة الأثر وإعادة اختبار المسار قبل عرضه على العميل |
| تقرير دخول بيانات وحدة في Data Reset | [تغطية المسح](DATA_RESET_COVERAGE.md) | 15 نطاق وحدة و3 نطاقات خاصة، وAll مستقل، مع نموذج قرار بمستوى الجدول والصف |
| حسم قاعدة مختلف عليها | [سجل القرارات](BUSINESS_RULES_DECISION_REGISTER.md) | 16 موضوعًا بمصدر ومسؤول مقترح، بعضها مؤكد في نطاق محدود |
| القبول من البداية للنهاية | [خطة الاختبارات](END_TO_END_TEST_SCENARIOS.md) | 45 سيناريو أعمال و36 فحصًا تخصصيًا و[200 حالة تفصيلية](QA_EXECUTION_TRACKER.md#variants). لم تُنفذ ضمن هذا العمل |

## Execution package

| Workstream | Scope and deliverable | Gate before closure |
| --- | --- | --- |
| [Start checklist](EXECUTION_READINESS.md#start) | Confirm profile and scope, synthetic fixtures and approved recovery. Record automated test dependency [ENV-01](EXECUTION_READINESS.md#env01). | G0–G3 per operation. No blanket approval. |
| [Voucher extensions](VOUCHER_QA_VARIANTS.md) | Nine renamed PILOT rows and 28 VQ variants covering Payment, Receipt, accounting and recovery. | Treasury and finance reconcile source balances and each posting owner. |
| [Document lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) | 76 LC rows across six entry paths. Trace status, allowed action, denial, protected history and downstream outcome. | Confirm native transitions and all four direct-decision exceptions. |
| [Platform](PLATFORM_QA_MATRIX.md) | 38 active PORT registrations. The temporary CustomerMVC views remain in the [retirement inventory](PLATFORM_QA_MATRIX.md#mvc) only. | Confirm deployment and action availability, integration evidence and accessibility. |
| [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) | Six proposed workloads, six compatibility checks and eight interruption scenarios. | Freeze D12 thresholds after measurement and reconcile each recovered effect. |
| [Progress dashboard](QA_PROGRESS_DASHBOARD.md) | Report per ERP module and active portal, using one [variant register](QA_EXECUTION_TRACKER.md#scope) and attempt history. | G4–G6 and dated acceptance per slice. |

The extension rows refine the core cases. Count only distinct applicable variants for the selected build. See the [isolated runs](QA_EXECUTION_TRACKER.md#zero-runs) for automation results. See the [runtime ledger](QA_EXECUTION_TRACKER.md#runtime-runs) for local journeys and pending hosted acceptance.

## Audit work order · 2026-12-14

[Phase zero results](PHASE_ZERO_AUDIT_RESULTS.md) · Cycle Z0-20261214-01 covers the 21 shared roots, access reconciliation and selected isolated tests. [Cycle 02](PHASE_ZERO_AUDIT_RESULTS.md#runtime) exercised five local components and public routing. [Cycle 03](PHASE_ZERO_AUDIT_RESULTS.md#hosted) verified trial access and recorded [I12](DEFECT_REGISTER.md#z0-host) as a release finding. [Cycle 04](PHASE_ZERO_AUDIT_RESULTS.md#closure) closes the trial baseline.

This revision extends the original December 14 inventory. Keep the [screen register](SYSTEM_SCREEN_REVIEW_TRACKER.md) as the owner of root scope. The [route inventory](ROUTE_AND_MENU_INVENTORY.md) tracks individual registrations. The two global redirects explain why the 80 redirects beneath roots become 82 overall. The [portal appendix](ROUTE_AND_MENU_INVENTORY.md#platform) lists 38 active portal registrations outside those totals. Ten temporary MVC references are outside active acceptance. Verify each reachable operation and document jobs or dialogs that have no route.

| Step | Deliverable | Exit evidence |
| --- | --- | --- |
| 1 · Baseline | [Entry checklist](EXECUTION_READINESS.md#start) and [Integration matrix](INTEGRATION_TEST_MATRIX.md) for 14, 81, 10, 74 and 75 | Record builds, configuration, known fixtures and the result for each hop. Stop the affected journey when a dependency fails. |
| 2 · Select screens | [Screen tracker](SYSTEM_SCREEN_REVIEW_TRACKER.md) → [settings](SETTINGS_MASTER_MATRIX.md) → [field evidence](SETTINGS_FIELD_INVENTORY.md) → [impact](CROSS_SCREEN_IMPACT_REGISTER.md) | Before testing, map every operation, domain decision and data owner. All 260 roots have proposed paths. Use the [reverse lookup](CROSS_SCREEN_IMPACT_REGISTER.md#reverse) to identify affected comparisons and verify each operation. No link certifies the behavior. |
| 3 · First financial cycle | [Payment](END_TO_END_TEST_SCENARIOS.md#t29), [Receipt](END_TO_END_TEST_SCENARIOS.md#t15), deposits, advances, then [accounting checks](ACCOUNTING_VALIDATION_MATRIX.md) | Reconcile source, posted effect, allocation, effective ledger, period and historical evidence. Record unresolved variants separately. |
| 4 · Scale through the waves | [Execution ledger](QA_EXECUTION_TRACKER.md) and [responsive matrix](RESPONSIVE_UI_QA_MATRIX.md) | One record per revision, operation and variant. Distinguish source, visual and runtime outcomes. Review each report with its owning document, then reconcile across modules in wave 6. |
| 5 · Correct and repeat | [Defect register](DEFECT_REGISTER.md) and [regression selection](REGRESSION_TEST_MATRIX.md) | Preserve original failures. Link each retest to the corrected build, original evidence and dependent checks. |
| 6 · Decide | [Reset ownership](DATA_RESET_COVERAGE.md#dr-gate) and [acceptance rules](QA_ACCEPTANCE_CRITERIA.md) | Provide coverage denominators, blocked and unexecuted work, defect disposition, risk, reviewer and dated owner decision. |

The first batch is ready for operation review. Check the [dependency register](EXECUTION_READINESS.md#dependencies) before scheduling actual runs. Execution requires the applicable gates and permission. No consolidated pass rate exists. The 81 case definitions comprise 45 business scenarios, 16 accounting checks, 12 integration checks and 8 UI checks. The 12 regression packs reuse cases. Count a shared attempt once. The matrix roles are proposals until assigned.

### From impact to QA

The [impact register](CROSS_SCREEN_IMPACT_REGISTER.md#root-traces) retains X01–X36 for the first 60 roots and adds X37–X236 for 200 roots across 400 route registrations. Each added record links a proposed dependency comparison to a [K variant](QA_EXECUTION_TRACKER.md#variants). Keep the 81 core definitions and 200 K variants separate in coverage reporting. Neither count measures executed operations.

| Review area | Roots added | Registrations | Evidence | QA |
| --- | --- | --- | --- | --- |
| [Access and finance](IMPACT_ACCESS_AND_FINANCE.md) | 43 | 97 | [X37](CROSS_SCREEN_IMPACT_REGISTER.md#x37)–[X79](CROSS_SCREEN_IMPACT_REGISTER.md#x79) | [K001](QA_EXECUTION_TRACKER.md#k001)–[K043](QA_EXECUTION_TRACKER.md#k043) |
| [Fleet and operations](IMPACT_FLEET_AND_OPERATIONS.md) | 53 | 120 | [X80](CROSS_SCREEN_IMPACT_REGISTER.md#x80)–[X132](CROSS_SCREEN_IMPACT_REGISTER.md#x132) | [K044](QA_EXECUTION_TRACKER.md#k044)–[K096](QA_EXECUTION_TRACKER.md#k096) |
| [People and supply](IMPACT_PEOPLE_AND_SUPPLY.md) | 54 | 122 | [X133](CROSS_SCREEN_IMPACT_REGISTER.md#x133)–[X186](CROSS_SCREEN_IMPACT_REGISTER.md#x186) | [K097](QA_EXECUTION_TRACKER.md#k097)–[K150](QA_EXECUTION_TRACKER.md#k150) |
| [Imports and controls](IMPACT_IMPORTS_AND_CONTROLS.md) | 50 | 61 | [X187](CROSS_SCREEN_IMPACT_REGISTER.md#x187)–[X236](CROSS_SCREEN_IMPACT_REGISTER.md#x236) | [K151](QA_EXECUTION_TRACKER.md#k151)–[K200](QA_EXECUTION_TRACKER.md#k200) |

For a change, start at the screen, check both directions in Related and open the relevant evidence. Verify field ownership, permitted roles, operation timing, historical snapshots and any reset decision before running the selected [regression variants](REGRESSION_TEST_MATRIX.md#variants). Record disconfirmed dependencies with the actual reader or an exclusion and its evidence.

Wave 6 now includes the three [vehicle finance reports](CROSS_SCREEN_IMPACT_REGISTER.md#trace-loan) previously assigned to payroll. Reconcile them with Bill and the finance bank. Check whether the [Common financing option](SETTINGS_FIELD_INVENTORY.md#keys-common) affects source bill eligibility. Verify the report query independently.

See [execution boundaries](END_TO_END_TEST_SCENARIOS.md#boundaries) for unavailable actions, simulation, CSV previews and reset scope.

### كيف تستخدمها في عشر دقائق

ابدأ من [/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) أو [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) وافتح [X05](CROSS_SCREEN_IMPACT_REGISTER.md#x05). تتبع العملة من بطاقة العميل إلى [/MiscellaneousInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-miscellaneousinvoice) ثم قارنها بتوليد الإيجار في [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice). تجد أن اختيار العملة شيء والسماح بقيد غير العملة الأساسية شيء آخر. راجع [T05](END_TO_END_TEST_SCENARIOS.md#t05) وسجّل نتيجة كل نوع مستقلًا. ارجع إلى [قرار المسح](DATA_RESET_COVERAGE.md) لتحديد مصير التفضيل عند مسح العملاء ومصير اللقطة على الفاتورة. طبّق نفس الأسئلة على أي وحدة جديدة.

<a id="baseline-revisions"></a>

## خط الأساس وحدود الدليل

The original inventory below remains pinned to e49c832c and 75fd8122. Later impact evidence uses Angular 88c9d3f1 and backend a177d6a8. In particular, [direct eligibility](DOCUMENT_LIFECYCLE_MATRIX.md#exceptions) now excludes four keys. Record the actual candidate and compare all changed operations with both dated snapshots. An old linked line supplies historical context only.

- المصدر نسخة العمل بتاريخ 14 ديسمبر 2026، الواجهة e49c832c والخادم 75fd8122 والوثائق cc14972 مع تعديلات محلية سابقة. استُخرجت المسارات من شجرة تركيب TypeScript وأُتبعت الوحدات المحملة عند الحاجة، وطوبقت مع تعريفات القائمة والتبويبات. البيانات مرجعية للمراجعة ويجب تحديثها عند تغير المسارات. روابط الجرد الأصلي مثبتة على نسختي Git المذكورتين وتحتاج صلاحية قراءة المستودعين. مراجع الوثائق نسبية.
- التصنيف حسب المجلد يعطي 28 مجموعة تقنية، ولا يفرض تقسيمًا تجاريًا. المجموعات ليست عدد شاشات مستخدم فريدة. تضم /Reports وحدها 61 تسجيلًا. تشمل شاشة الفاتورة مسارات متعددة وقد تكون هناك واجهات أو إجراءات بلا مسار. تُحصر الحوارات والنوافذ وأوامر الجدول والطباعة والاستيراد ضمن مالكها قبل إغلاقه.
- يشمل [الملحق](ROUTE_AND_MENU_INVENTORY.md#platform) 38 تسجيلًا إضافيًا في بوابة المنصة و10 مناظر MVC باستثناء ملفات البنية المشتركة التي تبدأ بشرطة سفلية. تُراجع البوابة النشطة في مسار منفصل. مناظر MVC المؤقتة محفوظة لمراجعة الاعتماديات قبل الإزالة فقط. لا يثبت وجود ملف إمكان الوصول إليه. لم يُجر جرد كامل لوظائف الخلفية أو مهامها المجدولة أو جميع الجداول أو قيم قواعد الشركات. هذا عمل كل شريحة.
- حصر الإعدادات يتتبع التعريفات المختارة ويشير إلى المستهلكين المرشحين، وبعضهم مؤكد في الكود في مسارات محددة. الحقول المتداخلة وأسماء التوافق وتكرار نفس المورد بين محررين لا تمثل خيارات مستخدم مستقلة. الرقم 946 لا يعبّر عن عدد إعدادات مفعّلة. لا يوجد أساس لإعلان نسبة نجاح QA من مجرد الحصر.
- [قاعدة D4-28](../../../master/04-required-decisions-artifacts-and-contract-invariants.md#screen-dependencies-and-workflow-d4-28) تفرض تتبع ما تأخذه الشاشة وما تقدّمه. نضيف هنا قرار مصير البيانات وفهرسًا للعلاقات. ارجع إلى [خريطة المشروع](../../PROJECT_MAP.md) و[فهرس المراجعات](../INDEX.md) و[ترتيب المراجعة](../../../master/01-governance-and-review-principles.md#whole-application-review-order) و[معيار التخطيط](../../../recipe-system/templates/PLAN-00-maintenance-evolution.template.md).
- [الفصل 17 من المرجع](../../../references/speed-analysis/2026-10-27/Speed_Analysis_Guide.md) و[شرح إعدادات الإدارة](../../../references/speed-analysis/2026-10-28/sidebar/24-administration/screens/38-settings.md) يحددان احتياجات للمقارنة. نراجع الشرح الأصلي لكل شاشة عند وصول دورها. سلوك البرنامج المرجعي لا يقرر سياسة Sigma ولا يثبت حضور إعداد. تُقدّم العقود الجارية وقرارات المالك ويُسجّل أي تناقض مع التطبيق.

<a id="waves"></a>

## ترتيب العمل المقترح

نبدأ من مستند مالي واحد ونفتح معه كل مصدر يحتاجه، مع الاحتفاظ بنقطة مراجعة واحدة لكل شاشة. مرحلة الصفر هنا إعداد خط الأساس وقراءة الاعتماديات المشتركة، ولا تؤجل مراجعة السندات لحين إنهاء جميع الإعدادات.

| المرحلة | عدد الجذور المبدئي | النطاق والمخرج | أمثلة القبول |
| --- | --- | --- | --- |
| 0 | 21 | [مغلقة للتجربة](PHASE_ZERO_AUDIT_RESULTS.md#trial-exit) · التسلسل والعملة والصلاحيات والفرع والربط والإعدادات والاشتراكات. مخرجها مالك كل قاعدة وحالة غيابها، ومطابقة المدخلين الإضافيين مع سجل الوصول. | [T20](END_TO_END_TEST_SCENARIOS.md#t20) · [T26](END_TO_END_TEST_SCENARIOS.md#t26) · [I01](INTEGRATION_TEST_MATRIX.md#i01) · [I12](INTEGRATION_TEST_MATRIX.md#i12) |
| 1 | 11 | [بدأ التنفيذ](QA_EXECUTION_TRACKER.md#voucher-runs) · سندات الدفع والقبض والإشعارات والتأمينات والبنوك والقيود. ابدأ بدورة Payment ثم Receipt مع ربط الحسابات وافتح ما يلزم من المرحلة 2 فقط. | [T15](END_TO_END_TEST_SCENARIOS.md#t15) · [T16](END_TO_END_TEST_SCENARIOS.md#t16) · [T29](END_TO_END_TEST_SCENARIOS.md#t29) · [T30](END_TO_END_TEST_SCENARIOS.md#t30) · [T37](END_TO_END_TEST_SCENARIOS.md#t37) · [T38](END_TO_END_TEST_SCENARIOS.md#t38) · [R02](REGRESSION_TEST_MATRIX.md#r02) · [R03](REGRESSION_TEST_MATRIX.md#r03) · [R04](REGRESSION_TEST_MATRIX.md#r04) |
| 2 | 32 | الفواتير والتحصيل والمشتريات والتصنيف والحسابات وبيانات الأطراف. طابق العميل والإيجار والضريبة والمقدم مع القيد والدفتر. | [T01](END_TO_END_TEST_SCENARIOS.md#t01)–[T10](END_TO_END_TEST_SCENARIOS.md#t10) · [T17](END_TO_END_TEST_SCENARIOS.md#t17) · [T21](END_TO_END_TEST_SCENARIOS.md#t21) · [T38](END_TO_END_TEST_SCENARIOS.md#t38) · [R06](REGRESSION_TEST_MATRIX.md#r06) |
| 3 | 51 | الأسطول والعملاء والموردون والتأجير وLease والحركات. راجع سعر العقد والمرفقات والتسليم والإقفال والتسويات. | [T11](END_TO_END_TEST_SCENARIOS.md#t11) · [T12](END_TO_END_TEST_SCENARIOS.md#t12) · [T22](END_TO_END_TEST_SCENARIOS.md#t22) · [T41](END_TO_END_TEST_SCENARIOS.md#t41) · [R05](REGRESSION_TEST_MATRIX.md#r05) |
| 3.5 | 0 | أداء أول تشغيل بعد الخمول. قِس ظهور تسجيل الدخول وتهيئة الخدمات ثم ظهور بيانات لوحة التحكم والعقود. لا تُحتسب الشاشات مرتين. | [PF07–PF09](PERFORMANCE_AND_RECOVERY.md#startup) · [نتائج المرحلة](PHASE_THREE_HALF_STARTUP_RESULTS.md) |
| 3.6 | 0 | وضوح تاريخ البداية والنهاية في فلاتر البحث بعد فتح القائمة الجانبية وطيّها. يشمل القوائم والتقارير دون زيادة عدد الشاشات. | [معيار العرض](RESPONSIVE_UI_QA_MATRIX.md#range-visibility) · [نتائج الاختبار](evidence/Z36-20261218-01/README.md) |
| 3.7 | 0 | فروق العملة قبل المخزون. تتبع التقييم والتحصيل والسداد والتحويل والعكس. أُضيفت [شاشة التسوية](PHASE_THREE_SEVEN_CURRENCY.md#settlement-page) بعد لقطة الجذور المبدئية. | [خطة التنفيذ](PHASE_THREE_SEVEN_CURRENCY.md) · [FX01–FX10](QA_EXECUTION_TRACKER.md#currency-settlement) |
| 4 | 78 | [بدأ التنفيذ المحلي للورشة والمخزون](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md). تشمل المرحلة الورشة والمخزون والمبيعات والمعدات والليموزين والنقل والإدارة وباقي الوحدات. أضف سيناريو مستقلًا لكل دورة وفق وثيقتها قبل الإغلاق. | [T13](END_TO_END_TEST_SCENARIOS.md#t13) · [T21](END_TO_END_TEST_SCENARIOS.md#t21) · [T27](END_TO_END_TEST_SCENARIOS.md#t27) · [T39](END_TO_END_TEST_SCENARIOS.md#t39) · [T40](END_TO_END_TEST_SCENARIOS.md#t40) · [T42](END_TO_END_TEST_SCENARIOS.md#t42) · [T43](END_TO_END_TEST_SCENARIOS.md#t43) · [T44](END_TO_END_TEST_SCENARIOS.md#t44) · [T45](END_TO_END_TEST_SCENARIOS.md#t45) |
| 5 | 24 | [بدأ الفحص المحلي](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-01) · الموظفون والدوام والرواتب والإجازات ونهاية الخدمة. تتبع إعداد الموظف والبند وصولًا للصرف والقيد. | [T14](END_TO_END_TEST_SCENARIOS.md#t14) · [T18](END_TO_END_TEST_SCENARIOS.md#t18) · [T37](END_TO_END_TEST_SCENARIOS.md#t37) · [R08](REGRESSION_TEST_MATRIX.md#r08) |
| 6 | 32 | تقارير تمويل المركبات وتقارير كل دورة بعد مستنداتها ثم المطابقة عبر الوحدات، بما فيها العرض والطباعة والفلاتر. راجع أي تقرير خارج مجلد التقارير مع مستنده. | [T25](END_TO_END_TEST_SCENARIOS.md#t25) · [T28](END_TO_END_TEST_SCENARIOS.md#t28) · [A15](ACCOUNTING_VALIDATION_MATRIX.md#a15) · [R12](REGRESSION_TEST_MATRIX.md#r12) |
| 6.5 | 0 | أداء الدخول وظهور بيانات لوحة التحكم بعد الخمول وعلى شبكة بطيئة. لا تكرار لعدّ الشاشات. | [القياسات وشروط المراجعة](PHASE_SIX_HALF_STARTUP.md) |
| R | 11 | [نتائج اختبار التحويلات](PHASE_R_REDIRECTS.md) · تحقق من وجهة التحويل وسياق الرجوع والصلاحيات بالتزامن مع مالك المسار الجديد. | [T28](END_TO_END_TEST_SCENARIOS.md#t28) · [U01](RESPONSIVE_UI_QA_MATRIX.md#u01) · [U07](RESPONSIVE_UI_QA_MATRIX.md#u07) |
| القبول الشامل | دون عدّ إضافي | [نتائج الجولة الأولى](FINAL_ACCEPTANCE_REVIEW.md) · اجمع نتائج المراحل، راجع أثر أي تغيير على السيناريوهات السابقة وقرارات إعادة الضبط، وأغلق كل فجوة أو اذكر قرار تأجيلها. | [T23](END_TO_END_TEST_SCENARIOS.md#t23) · [T24](END_TO_END_TEST_SCENARIOS.md#t24) |


<a id="phase-4-2-1"></a>

### المرحلة 4.2.1 · سياسات المخزون والتكلفة

تبدأ مراجعة [الصرف بالسالب ومتوسط التكلفة](PHASE_FOUR_STOCK_COSTING_PLAN.md) مع دورة المخزون 4.2 وقبل اعتماد تكلفة الورشة 4.1. طابق الكمية لكل صنف وفرع، ثم تكلفة الحركة وأثرها في أمر العمل والمركبة والحسابات. راجع الاستلام ومرتجعات المورد من المرحلة الثانية، وأعد اختبار التقارير في المرحلة السادسة. تتبع [SC01–SC12](QA_EXECUTION_TRACKER.md#stock-costing) السيناريوهات القائمة دون إضافة شاشات أو تغيير أعداد الاختبارات الأساسية. الموافقة على المراجعة لا تفعّل الصرف بالسالب ولا تعتمد أسلوب تقييم جديدًا.

### أول دفعة جاهزة للمراجعة

1. [سند الدفع](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) ثم [سند القبض](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) مع [قرارات القيود](../JOURNAL_ENTRIES_DECISION_SHEET.md) و[دورة اليومية](../JVS_CURRENT_STATE.md). عيّنة مقترحة تشمل دفعًا نقديًا وبنكًا وتحويلًا وسندًا ناقص الربط. افحص الوضع الحالي للعملة، المركز، حساب الطرف، قرار الاعتماد وتوازن القيد.
2. افحص رابط [تأمين العميل](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) بالسند ثم حالة [المقدم](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) كاعتمادية. سجّل العملة والمبلغ المجمع والمخصص والمستحق وتغيّرها عند العكس، وميّز التأمين عن السند المصدر.
3. افتح ملف العميل من الطرف المقابل للفواتير، وتتبّع X01 إلى X11 في الاتجاهين قبل اعتماد أي قاعدة موحدة. افصل التوليد الدوري عن التسوية وعن الفاتورة اليدوية. المخرج المطلوب للمراجعة القادمة نتيجة لكل مسار وقرار معلّق ومصدره، قبل تنفيذ أي تعديل.

## Wave 1 · ownership and handoffs

Start with the [nine pilot variants](QA_EXECUTION_TRACKER.md#pilot). Compare [receipt funding](CROSS_SCREEN_IMPACT_REGISTER.md#x15) and [disbursement](CROSS_SCREEN_IMPACT_REGISTER.md#x20) separately. Follow the [dated financial decisions](BUSINESS_RULES_DECISION_REGISTER.md#d13), including the superseding Void clarification.

| Root | Impact | Execution | Finance | Proposed lead |
| --- | --- | --- | --- | --- |
| [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) | [X20](CROSS_SCREEN_IMPACT_REGISTER.md#x20) | [T29](QA_EXECUTION_TRACKER.md#qt29) | [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) | Treasury |
| [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) | [X15](CROSS_SCREEN_IMPACT_REGISTER.md#x15) | [T15](QA_EXECUTION_TRACKER.md#qt15) | [A02](ACCOUNTING_VALIDATION_MATRIX.md#a02) | Treasury |
| [/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) | [X16](CROSS_SCREEN_IMPACT_REGISTER.md#x16) | [T16](QA_EXECUTION_TRACKER.md#qt16) | [A04](ACCOUNTING_VALIDATION_MATRIX.md#a04) | Treasury |
| [/CreditNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-creditnote) | [X21](CROSS_SCREEN_IMPACT_REGISTER.md#x21) | [T30](QA_EXECUTION_TRACKER.md#qt30) | [A05](ACCOUNTING_VALIDATION_MATRIX.md#a05) | Receivables |
| [/DebitNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-debitnote) | [X22](CROSS_SCREEN_IMPACT_REGISTER.md#x22) | [T31](QA_EXECUTION_TRACKER.md#qt31) | [A06](ACCOUNTING_VALIDATION_MATRIX.md#a06) | Finance |
| [/PDCReceivable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcreceivable) | [X23](CROSS_SCREEN_IMPACT_REGISTER.md#x23) | [T32](QA_EXECUTION_TRACKER.md#qt32) | [A07](ACCOUNTING_VALIDATION_MATRIX.md#a07) | Treasury |
| [/PDCPayable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcpayable) | [X24](CROSS_SCREEN_IMPACT_REGISTER.md#x24) | [T33](QA_EXECUTION_TRACKER.md#qt33) | [A08](ACCOUNTING_VALIDATION_MATRIX.md#a08) | Treasury |
| [/CardTransactionBankTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cardtransactionbanktransfer) | [X25](CROSS_SCREEN_IMPACT_REGISTER.md#x25) | [T34](QA_EXECUTION_TRACKER.md#qt34) | [A09](ACCOUNTING_VALIDATION_MATRIX.md#a09) | Treasury |
| [/CashDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashdeposit) | [X26](CROSS_SCREEN_IMPACT_REGISTER.md#x26) | [T35](QA_EXECUTION_TRACKER.md#qt35) | [A10](ACCOUNTING_VALIDATION_MATRIX.md#a10) | Treasury |
| [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher) | [X27](CROSS_SCREEN_IMPACT_REGISTER.md#x27) | [T36](QA_EXECUTION_TRACKER.md#qt36) | [A11](ACCOUNTING_VALIDATION_MATRIX.md#a11) | General ledger |
| [/SalaryVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salaryvoucher) | [X28](CROSS_SCREEN_IMPACT_REGISTER.md#x28) | [T37](QA_EXECUTION_TRACKER.md#qt37) | [A12](ACCOUNTING_VALIDATION_MATRIX.md#a12) | Payroll |

Open linked payroll, bank, account and statement dependencies when first needed. Keep their full review in the owning wave. Repeat applicable create, edit, duplicate, denial, cancellation and output checks for each type. Close the Payment and Receipt pilot with a signed reconciliation before reusing its evidence format.

## بطاقة مراجعة كل شاشة

| المحور | الحد الأدنى المطلوب |
|---|---|
| المستخدم والغرض | الدور، الشركة والفرع، صلاحية الدخول والعملية، الاشتراك، المطلوب إنجازه، نقطة البداية والرجوع |
| الشاشات والحقول | القائمة والبحث والأعمدة مقابل نموذج العرض ومصدر البيانات، إنشاء وتعديل ونسخ وعرض وحوارات وتصدير، حقول مخفية أو إجبارية، أخطاء ورسائل |
| الإعدادات والبيانات المرجعية | اكتب لكل عملية الحقل والمالك ومفتاح النطاق ومصدر الحفظ ومكان القراءة، عند تفعيله وإيقافه وغيابه وفشل تحميله، والعمر والإبطال والحفاظ على المسودة |
| الأثر المتبادل | عدّد حقول الشاشة التي تؤثر في شاشة أخرى حتى لو خارج Settings. تتبع الأصل والنسخة المحفوظة، وما يحدث بعد التعديل والاستيراد والاعتماد والعكس وعند إعادة طباعة تاريخية |
| دورة المستند | حالات مسموحة ومحظورة، حدث الانتقال ومن يتخذه وشروط المنع وحالة استحقاق المستند التالي. تحقق من صلاحية API مستقلًا عن إخفاء الزر |
| محاسبة وضرائب | أصل المبلغ وعملة المستند والأساس والتقرير وسعر التحويل وتاريخه إن انطبق، دقة وموضع التقريب، ضريبة كل بند، طرفا القيد، الفترة، التخصيص والترحيل والعكس والمطابقة مع التقرير |
| تكامل وصحة البيانات | الجداول والأصول والتوابع والكاش والطوابير والملفات، العمل المتزامن وإعادة المحاولة وعدم ازدواج الأثر، مسؤولية التكامل والتراجع، [قرار كل نمط مسح](DATA_RESET_COVERAGE.md) |
| تصحيح البيانات القديمة | طبّق [خطوة التصحيح](DATA_CORRECTION_REGISTER.md#gate) على كل شاشة. حدّد تعارض المصدر وقرار المالك وأثر الإصلاح على المراحل السابقة. راجع [فرع كل سطر](BUSINESS_RULES_DECISION_REGISTER.md#d22) مستقلاً عن فرع الرأس. أعد فتح النتيجة المتأثرة حتى إعادة اختبارها. |
| تجربة المستخدم والجودة | العربية والإنجليزية والتواريخ والسمات ولوحة المفاتيح والاستجابة والتحميل والفشل ونتائج الصفر. افحص المكونات المشتركة وأي نسخ أو طبقات تمرير زائدة قبل اقتراح تعديل |
| أداء وتوثيق | قياس زمن وحجم الطلبات وحجم البيانات، ترقيم الصفحات والاستعلامات المتكررة وتكلفة الفهارس كتابة وقراءة. تحديث موضوع دليل الشاشة عند التنفيذ وتسجيل دليل قبول قابل للإعادة |

## قرار التصميم والفجوات

| الاتجاه | القرار المقترح ومبرره |
|---|---|
| Keep | احتفظ بالعقود الحالية ونماذج الحفظ ومسارات الترقيم والاعتماد التي ثبتت لكل نوع. لا تعِد تسمية خيارات محفوظة بغرض التنظيم فقط. |
| Extend | وسّع التحقق من كل إعداد ليشمل المستهلكين خارج صفحته، وبطاقة كل شاشة لتشمل أثر البيانات وقرار المسح. |
| Create | أضف علاقة واختبارًا عند اكتشاف مستهلك جديد، واقترح فحص تغطية الجداول لاحقًا. |
| Refactor | مؤجل لحين إثبات ازدواج الملكية أو فقد إعداد عند استخدام محررين. يُراجع HR أولًا ثم الإلزام في المشتريات. |
| Replace / Remove | لا استبدال أو حذف مقرر. أي مسار قديم يراجع مع مستهلكيه وقيمه السابقة وخطة التوافق قبل التقاعد. |

**البدائل** · البدء بإعادة بناء كل الإعدادات يوسّع مخاطر الترحيل ولا يحدد صحة الفاتورة. البدء بالشاشات بلا سجل مشترك يكرر القواعد ويفوّت أثرها على وحدات أخرى. المسار الموصى به يربط الحصر المركزي بالعمل على دورة واحدة في كل مرة ويحافظ على مصدر واحد للقرار. لا ننشئ إعدادًا لمجرد وجوده في برنامج مرجعي. افصل الخيار التجاري القابل للتغيير عن التفضيل الشخصي، وصلاحية الدور، وبيانات البطاقة، وقاعدة توازن القيد.

## التحقق والتراجع وحدود البدء

- **عقد التنفيذ اللاحق** يحدّد مالك القاعدة، الحقل ونوعه ونطاقه وأسبقيته، مرحلتي القراءة والتثبيت، حالات الفشل واستجابة الواجهة والخادم، التوافق وموعد السريان والقيد والتقرير وأثر المسح. لا تعديل لقاعدة مالية أو صلاحية أو توقيت إلزام قبل حسم القرار في [السجل](BUSINESS_RULES_DECISION_REGISTER.md).
- **جاهزية البيانات** تتطلب فحصًا مقروءًا لنطاق الشركة ووجود الفروع والأدوار والحسابات والفترة والوحدات والبيانات التجريبية المناسبة. حضّر أمثلة موجبة وسالبة وسجلًا قديمًا ومستخدمًا محدودًا. لا نفترض أن شركة تجريبية صالحة لأي اختبار هدّام.
- **التوافق والترحيل** لا تغيير مخطط أو تصحيح بيانات أو ترحيل مطلوب لهذه الحزمة. قبل أي تنفيذ لاحق صنّف المفقود والمتعارض والمكرر واعتمد قاعدة للقديم والجديد. عند الحاجة لخطة ترحيل ابدأ بقراءة متوافقة، عاين نطاق التغيير والمجاميع، اختبر الاستعادة على نسخة معزولة، ثم حدّث المستهلكين. تجنب إعادة كتابة أثر مرحّل أو استخدام Reset كطريقة تراجع.
- **الرجوع عند الفشل** اعزل الشريحة وتحقق من عدم وجود قيد أو تخصيص جزئي، واستعد الإصدار السابق المتوافق والبيانات المصرح بها فقط. عالج أثرًا ماليًا مرحّلًا بمسار التصحيح المعتمد. اختبر أي تكامل خارجي بمحاكاة وسجّل سجلات الإرسال المعلّقة.
- **معيار الإغلاق** لا صفحة مكتملة دون دليل لكل إجراء ينطبق، أو سبب استثناء، وربط الإعدادات والأثر الوارد والصادر وقرار المسح ونتيجة QA. افصل النتيجة المصدرية عن نتيجة التشغيل. احسب نسبة التغطية على مستوى العمليات المثبتة من العمليات المنطبقة في كل شريحة، ونسبة النجاح على المنفّذ فقط، واعرض المحجوب وغير المنفذ منفصلين. في هذه الجولة لا نسبة نجاح تشغيلية.
- **التنفيذ اللاحق** يخضع [لبوابات الجودة](../../../master/05-continuous-quality-gates.md) و[المطابقة الختامية](../../../master/07-end-to-end-reconciliation-and-final-report.md). لا تعدل سجلًا مجمدًا. عند إضافة شاشة أو تغيير حقل أو جدول حدّث الفهرس وروابط الطرفين واختبار الأثر وقرار المسح، وراجع السجلات المتأثرة مجددًا.

## المرحلة السابعة · جاهزية الإصدار والاعتماد الخارجي

بعد إغلاق المرحلة السادسة تقنيًا، تُنفذ بوابات الاعتماد المالي والطباعة الفعلية وSSL وBackup/Restore والحساب المحدود وفق [خطة المرحلة السابعة](PHASE_SEVEN_RELEASE_READINESS.md). لا تُعتبر هذه المرحلة موافقة Production قبل اكتمال الأدلة وتوقيع المالك.

## المرحلة الثامنة · الاعتماد النهائي وقرار الإصدار

بعد إغلاق المرحلة السابعة تقنيًا، تجمع المرحلة الثامنة الأدلة الخارجية وتصدر قرار Go أو No-Go وفق [الخطة](PHASE_EIGHT_FINAL_ACCEPTANCE.md). لا يبدأ نشر Production تلقائيًا.

أُغلقت المرحلة الثامنة في 22 ديسمبر 2026 على الديمو. تُتابع [البنود الستة وقرار الإصدار](PHASE_EIGHT_FINAL_ACCEPTANCE.md#z8-close) بعد إغلاق الدورة. يظل الانتقال إلى الإنتاج معلقًا، والخطوة المقترحة تجربة قبول المستخدم على الديمو.
