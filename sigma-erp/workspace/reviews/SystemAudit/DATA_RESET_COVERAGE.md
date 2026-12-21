# Data Reset · قرار تغطية كل وحدة وبياناتها

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

[تغطية المسح](DATA_RESET_COVERAGE.md) · [سجل التنفيذ](QA_EXECUTION_TRACKER.md) · [العيوب](DEFECT_REGISTER.md) · [المحاسبة](ACCOUNTING_VALIDATION_MATRIX.md) · [التكامل](INTEGRATION_TEST_MATRIX.md) · [التجاوب](RESPONSIVE_UI_QA_MATRIX.md) · [اختبارات منع التراجع](REGRESSION_TEST_MATRIX.md) · [القبول](QA_ACCEPTANCE_CRITERIA.md)

**الحالة الحالية** · توجد خدمة ومعاينة وتصنيف بالنطاقات والعلاقات. لا يظهر في الخدمة والاختبارات المفحوصة شرط يُلزم كل جدول جديد بقرار صريح في جميع الأنماط. الانضمام إلى نطاق يختلف عن ظهور زر للوحدة في الواجهة. حتى إضافة إعداد جديد إلى جدول قديم تستحق مراجعة أثره على السجلات المحتفظ بها.

**ضابط المراجعة المقترح من الآن** · لكل وحدة جديدة أو تغيير يخزّن بيانات، أضف سجلًا لكل مجموعة بيانات متجانسة ثم حدّد الجداول والصفوف المملوكة لها. القرار «يدخل»، «يبقى»، «جزئي بشرط محدد»، «خارج النطاق بدليل»، أو «قرار معلق». المعلق يمنع إغلاق هذا البند. الشاشة التي تعرض فقط تربط بمالك البيانات وتبرّر عدم وجود قرار حذف مستقل. لا يُفهم من هذا المستند تفويض بإعادة الضبط.

## ما يفعله النظام حاليًا

- المدخل [/DataReset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-datareset) مستقل وفق [خدمة الواجهة L23](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataReset/data-reset.service.ts#L23). يراجع [المتحكم L14](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.ServerAPI/Controller/DatabaseResetController.cs#L14) سياسة TenantAdmin والتفعيل البيئي. الصلاحية غير قابلة للتوزيع كمنحة عادية. يختلف هذا عن ورود المسار في جرد الوصول القديم.
- [اكتشاف الجداول L824](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L824) يستعمل نموذج EF العلائقي ويستبعد سجل الترحيلات. يُستدل على الشركة عبر SubscriptionId أو رابط مفتاح أساسي مطابق لمفتاح أجنبي إلى أصل مرتبط، بحد عمق 4. لا تعني كل علاقة أجنبية ملكية. تستبعد [حدود الشركة L598](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L598) ما لا تثبت ملكيته والجداول المحمية، وتشمل حماية الهوية والتدقيق والمنصة سلسلة الأصول التي تشير إليها وفق [قواعد الحماية L569](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L569).
- تعرض [المعاينة L98](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L98) قوائم الجداول المشتركة والمحمية والمرشحة والنطاقات. يحدّد [المخطط L17](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/TenantResetPlanner.cs#L17) ترتيب التوابع والدورات. تخطيط الترتيب لا يحسم قرار الأعمال.
- يوجد 15 نطاق وحدة و3 نطاقات خاصة في [التعريفات L46](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L46)، بالإضافة إلى All المستقل. يتكون الاختيار النهائي بعد توسيع العلاقات وتطبيق حدود الشركة. يجب مطابقة المعاينة مع الأثر المتوقع على مستوى الصفوف.

| النمط | مصدر الاختيار الحالي | ما يلزم التحقق منه |
| --- | --- | --- |
| Modules | [أسماء وبادئات وتوابع L407](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L407) | قد تدخل بيانات وحدة أخرى بحكم علاقات الاعتماد. اختبر جمع نطاقين وإزالة التكرار. |
| transactions | [اتحاد قواعد الحركات L954](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L954) | افحص الجداول الرئيسية ذات البادئة المشتركة. لا تعمّم قاعدة الوحدة على كل الحركات. |
| opening-balances | [خدمة مستقلة](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Accounts/OpeningBalances/OpeningBalanceResetService.cs) | مصدر الافتتاح والمتولد منه فقط. لا تُخلط مع باقي الوحدات أو تُمسح كل القيود. |
| go-live | [استثناء إعدادات وأصولها L438](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L438) · [قائمة الحماية L875](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L875) | تُختار بقية جداول الشركة بعد الحماية. لا تعتمد على احتواء الاسم على Setting لإثبات الاحتفاظ بكل تهيئة. |
| All | [كل المملوك بعد الحماية L143](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L143) | لا تسري بالضرورة حماية Go-Live نفسها. لا تفترض بقاء كل إعداد. اختبر الملكية والاستعادة قبل التفكير في تنفيذ منفصل. |

## ربط النطاقات الحالية بالشاشات التي تبدأ منها المراجعة

الأمثلة مفاتيح بحث، وليست قائمة بالحذف الفعلي. راجع خاصية كل جدول مشترك وحالات السجل، لا اسم الموديول وحده.

| النطاق في الخدمة | مداخل أعمال متأثرة | القرار لكل جدول |
| --- | --- | --- |
| accounting | [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) | مطلوب مع المراجعة |
| banking | [/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) · [/CashDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashdeposit) · [/BankReconciliation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bankreconciliation) | مطلوب مع المراجعة |
| sales | [/SalesAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesagreement) · [/SalesQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesquotation) | مطلوب مع المراجعة |
| purchasing | [/GoodsReceivedNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-goodsreceivednote) · [/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder) · [/PurchaseReturn](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasereturn) | مطلوب مع المراجعة |
| rental | [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) | مطلوب مع المراجعة |
| lease | [/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement) · [/LeaseInquiry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseinquiry) | مطلوب مع المراجعة |
| limousine | [/TripBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripbooking) · [/LimousineInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineinvoice) | مطلوب مع المراجعة |
| transportation | [/TransportationAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationagreements) · [/TransportationInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationinvoice) | مطلوب مع المراجعة |
| fleet | [/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle) · [/FleetAccidents](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetaccidents) | مطلوب مع المراجعة |
| equipment | [/EquipmentRentalOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalorder) · [/EquipmentRentalInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalinvoice) | مطلوب مع المراجعة |
| assets | [/asset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-asset) · [/depreciation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciation) | مطلوب مع المراجعة |
| workshop | [/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job) · [/WorkOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workorder) | مطلوب مع المراجعة |
| inventory | [/Item](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-item) · [/ItemIssue](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissue) · [/StockTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocktransfer) | مطلوب مع المراجعة |
| hr | [/Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staff) · [/Attendance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-attendance) · [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) | مطلوب مع المراجعة |
| crm-partners | [/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) · [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [/Supplier](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplier) | مطلوب مع المراجعة |

## أمثلة تضبط قرار الوحدة الجديدة

- تفضيلات الفوترة داخل العميل تُراجع مع بيانات العميل والمستفيد عند مسح العملاء. لا نفترض أن كل معلومات الفوترة إعداد عام محفوظ. افحص ما يحدث للعقود ومسودات الفاتورة واللقطات والقيود والأرصدة التابعة، واستبعد أي تغيير لشركة أخرى.
- في [مصنّف الموارد البشرية L1098](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L1098) و[مصنّف الإيجار L1020](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L1020) يظهر DriverTimeSheet في أكثر من نطاق. وفي [مصنّف المحاسبة L972](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs#L972) تندرج البادئة Payment، بينما يذكر Go-Live وسيلة الدفع ضمن الإعداد. افحص أسماء الجداول الفعلية والعلاقات والحماية قبل استنتاج النتيجة. لا يكفي تشابه الأسماء لإثبات حذف فعلي.
- إعدادات الموافقات والدورات والقرارات وسجل التدقيق بيانات مختلفة. لا تخلط الاحتفاظ بسياسة الشركة مع مصير موافقة مستند محذوف. تتطلب الملفات الخاصة ومهام البريد والطوابير والكاش والملفات المستوردة فحصًا مستقلًا عن جداول EF.

## نموذج القرار الإلزامي في الخطة

الصفوف أمثلة مقترحة للفصل بين المالكين. تحتاج ربطًا بأسماء الجداول الفعلية ودليل المعاينة قبل أي تنفيذ. «معلّق» لا يجيز المسح.

| المالك والبيانات | الوحدة | الحركات | الافتتاح | قبل التسليم | الكل | التبعيات أو سبب الاستثناء |
| --- | --- | --- | --- | --- | --- | --- |
| العميل وبيانات فوترة البطاقة | crm-partners · راجع | بقاء مقترح | بقاء مقترح | قرار | قرار | هوية المستفيد والفاتورة وسجلها |
| سند منشأ من الافتتاح | accounting · راجع | قرار | مرتبط بالمصدر فقط | قرار | قرار | التخصيص والتأمين والقيد |
| سياسة الاعتماد | قرار | بقاء مقترح | خارج النطاق المقترح | بقاء مقترح | قرار | منفصلة عن سجل القرار والتكليف |
| تقرير بلا كتابة | لا يوجد جدول مستقل | تابع للمصدر | تابع للمصدر | تابع للمصدر | تابع للمصدر | تحديث القراءة، افحص جدولًا مشتقًا إن وُجد |
| DR-… · وحدة جديدة / جدول أو صف / رابط الشركة | معلّق | معلّق | معلّق | معلّق | معلّق | اسم المالك والدليل والاعتماديات والاختبار |

<a id="dr-gate"></a>
## Data ownership gate for every change

Open a DR record when adding or renaming a table, introducing a new kind of row, changing a tenant key or relationship, adding a persisted field or introducing an external store. A new field can alter retention without changing its table. A missing classification blocks audit closure for that change. The audit gate does not enable a deletion operation.

| Record | Store, key and row predicate | Owning path and dependents | Modules | Transactions | Opening balances | Go-live | All | Evidence to obtain |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| DR-01 | Voucher header, lines and settlement link by tenant and source type | Payment, Receipt, JV, ledger and opening source | Pending | Pending | Pending | Pending | Pending | Trace each child separately, include applied and unapplied balances. |
| DR-02 | Customer billing preference vs issued document snapshot | Customer cards, rental agreement, invoice and reprint | Pending | Pending | Pending | Pending | Pending | Compare retained snapshot and customer defaults before and after a change. |
| DR-03 | Approval policy vs live instance, decision and audit history | Settings, approver, receipt and linked deposit | Pending | Pending | Pending | Pending | Pending | Resolve every owner and protected dependency with two tenants. |
| DR-04 | Report or export without independent writes | Ledger, statements, printed and derived output | Trace source | Trace source | Trace source | Trace source | Trace source | Prove read-only status. Create separate records for stored projections and files. |

These are intake groups. Expand them into one row per physical table or store and ownership predicate before deciding. Record the exact schema, tenant key path, parent, shared or protected dependencies, external files, relevant module combinations, prior and new decision, author, approval date and evidence. For each mode record Include, Retain, Conditional with a testable predicate, or Out of scope with proof. Trace source requires a linked decision. Pending cannot pass.

For [T23](END_TO_END_TEST_SCENARIOS.md#t23) compare the distinct model stores with the register in both directions. Flag missing, duplicate, renamed and conflicting classifications. For [T24](END_TO_END_TEST_SCENARIOS.md#t24) compare expected and observed protected, shared and candidate IDs per mode, including mixed module scopes, dependency cycles, opening rows and a second company. A mismatch blocks [G3](QA_ACCEPTANCE_CRITERIA.md). Keep counts and sanitized differences. No destructive test is part of this review.

## فحص آلي مقترح لاحقًا

1. احتفظ بسجل صريح باسم الوحدة ونوع البيانات والجدول ومفتاح الشركة والتصنيف لكل نطاق والروابط المشروطة والمخازن الخارجية. اربط أي تغيير في الجدول أو علاقاته أو تغيير اسمه بالقرار السابق. اربط اختلاف المالك داخل جدول مشترك بشرط صفوف قابل للاختبار.
2. قارن الجداول المميزة في نموذج EF بالسجل في اختبار البناء. ارفض التغطية الناقصة والتكرار المتعارض والتصنيف بلا مالك. قارن أيضًا بين النموذج والمخطط المستهدف قراءةً عند مراجعة الترحيل. أبلغ عن جدول خارج النموذج دون ضمه تلقائيًا للمسح.
3. طابق النتيجة المتوقعة لكل نطاق بنتيجة المخطط بعد توسيع التوابع والحماية، وفسّر كل إضافة أو استثناء. عند إدخال وحدة جديدة لا تُنشئ زرًا مستقلًا تلقائيًا. احسم هل تتبع نطاقًا قائمًا أم تتطلب نطاقًا مستقلًا.
4. افحص بمخطط وبيانات معزولة لشركتين، تراكم التخصيصات، الروابط واللقطات وإعادة المحاولة والفشل في المنتصف. طابق أي أثر خارجي وخطة الاستعادة. لا توجد في هذه الحزمة إضافة لفحص البناء أو تغيير في آلية المسح. [T23](END_TO_END_TEST_SCENARIOS.md#t23) و[T24](END_TO_END_TEST_SCENARIOS.md#t24) لم يُنفّذا.

تبدأ المراجعة من [مراجعة الشاشة](../DATA_RESET_FEATURE_REVIEW.md) و[التصور الأقدم](../COMPANY_DATA_RESET_MAINTENANCE_EVOLUTION_PLAN.md) و[اختبارات الوصول والترتيب L15](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/tests/SiGma.BranchAccess.Tests/DatabaseResetAccessTests.cs#L15). تسود التعريفات الحالية على المقترح القديم. لم يتم استدعاء أي عملية معاينة أو تنفيذ على قاعدة بيانات.

<a id="impact-ownership"></a>

## Ownership for X37–X236

Use the [root comparisons](CROSS_SCREEN_IMPACT_REGISTER.md#root-traces) and [QA variants](QA_EXECUTION_TRACKER.md#variants) to locate candidate owners. Apply the [data gate](#dr-gate) separately for every affected store. No deletion or reset is authorized by a comparison.

| Path | Ownership question | Required retained evidence |
| --- | --- | --- |
| Redirects and aliases such as [Equipment](IMPACT_FLEET_AND_OPERATIONS.md#detail-045) | Follow the actual destination and mode. A redirect creates no independent business owner. | Destination record, allowed parameters and unchanged counts. |
| Reads such as [Detailed stock](IMPACT_PEOPLE_AND_SUPPLY.md#detail-135) and [Loan installments](IMPACT_IMPORTS_AND_CONTROLS.md#detail-193) | Identify the writer behind each figure. Classify persisted exports, snapshots and preferences separately. | Source cutoff, signed quantities or balances, filters and control totals. |
| Imports such as [Vehicles](IMPACT_IMPORTS_AND_CONTROLS.md#detail-151) and [Closed leases](IMPACT_IMPORTS_AND_CONTROLS.md#detail-167) | Separate batch metadata, staged rows, committed masters, relationships and consumers. | Row outcome, duplicate key, retained history and refreshed lookups. Preview alone cannot establish ownership. |
| [Live corrections](IMPACT_ACCESS_AND_FINANCE.md#detail-042) and [models](IMPACT_ACCESS_AND_FINANCE.md#detail-043) | Classify templates, actual changes and audit evidence independently. | Original and revised IDs, reason, effective date and immutable records. |
| [Reset review](IMPACT_IMPORTS_AND_CONTROLS.md#detail-190) | Compare preview counts with each owner decision and tenant exclusion. Stop at preview. | Scope, protected records, baseline and unresolved stores. |

<a id="voucher-ownership-12"></a>
## معاينة جداول المرحلة الأولى · 15 ديسمبر 2026

[جولة التحقق](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · [سجل الجداول والعلاقات](evidence/Z1-20261215-12/ownership.csv) · [قرار مالك البيانات D09](BUSINESS_RULES_DECISION_REGISTER.md#d09)

النتيجة من المعاينة البرمجية لنموذج EF المحلي مع اتصال مغلق. اختيرت 52 جدولًا فعليًا تخص جذور المرحلة ومجموعة من تبعياتها بالاسم. لا تشمل كل جداول التطبيق أو الملفات الخارجية. يوضح كل صف اسم الجدول ومصدر ملكية الشركة والنطاقات المرشحة وعلاقات المفاتيح الخارجية وسلوك الحذف المعرّف في النموذج. جميع قرارات الاحتفاظ الفعلية معلّقة. لم يُنفّذ أي مسح.

| النطاق | ما ظهر في العينة | المراجعة المطلوبة |
| --- | --- | --- |
| الوحدات والحركات | 44 جدولًا مرشحًا للحركات. تضم قائمة المحاسبة PaymentMethod وPaymentGateway وPaymentSettings وBillSettings وCreditNoteSettings. | راجع الاحتفاظ بالإعدادات مستقلًا عن المستندات قبل السماح بأي تنفيذ. |
| الشركة | 50 جدولًا بمفتاح SubscriptionId مباشر. يرث TaxAdvanceInvoice الهوية عبر InvoiceBase. صنّفت المعاينة ReceiptChargeAllocation ضمن الجداول المشتركة رغم ارتباطه بالسند عبر ReceiptId مع Cascade. | طابق أثر حذف الأصل على الطفل مع مالك البيانات. غياب الجدول عن القائمة المباشرة لا يثبت بقاءه. |
| الافتتاح | 7 من الجداول المحددة تظهر في قائمة الافتتاح. الخدمة المنفصلة تقيّد القيود بنوع OpeningBalanceJV والودائع بمصدر OpeningBalanceDepositId، وتفحص الترحيل والتخصيص والاستخدام. | افصل الصفوف العادية عن الافتتاحية داخل الجداول المشتركة. تحقّق من ارتباط طرفي التخصيص والتسوية البنكية. |
| التجهيز للتشغيل والكل | 45 مرشحًا للتجهيز و51 لنطاق الكل في العينة. ApprovalLevel خارج قائمة التجهيز، بينما ApprovalLevelAssignment وسجلات DocumentApprovalRun والقرارات والخطوات ضمنها. | افصل سياسة الاعتماد وتوزيع المكلفين عن سجل كل مستند بحسب الشركة والنوع ورقم السجل والجيل. |
| التقارير | قراءة الأستاذ وكشف المورد تعتمد على المصادر أعلاه. لم تُضف التعديلات جدولًا مستقلًا للتقارير. | افصل مخرجات التصدير والنسخ المؤرشفة عن بيانات المصدر. |

لا تغطي المعاينة وحدها [اختبار اكتشاف المخزن غير المصنّف](END_TO_END_TEST_SCENARIOS.md#t23) أو [المقارنة بين شركتين](END_TO_END_TEST_SCENARIOS.md#t24). لا تعني أعداد المرشحين عدد الجداول التي ستُحذف أو عدد الصفوف المتأثرة.

## التصحيح قبل الاعتماد

اربط كل قرار ملكية بملف [تصحيح بيانات التجربة](DATA_CORRECTION_REGISTER.md#gate). تُعالج الأخطاء القابلة للإثبات مع الحفاظ على المستندات والتبعيات. لا تمنح موافقة التصحيح إذن مسح وحدة أو تغيير كل الفروع. راجع [دفعة ديسمبر](DATA_CORRECTION_REGISTER.md#batch-05) قبل إعادة اختبار المراحل المتأثرة.

## بداية التحقق الشامل في 21 ديسمبر

أُجريت [معاينة النموذج واختبارات T23 وT24](FINAL_ACCEPTANCE_REVIEW.md) مع بقاء اتصال SQL Server مغلقًا. يوسّع [الجرد الحالي](evidence/ZG-20261221-01/model-coverage.csv) العينة السابقة حتى 443 جدولًا ويصف ناتج الخدمة فقط. راجع خصوصًا ItemReturnSource وReceiptChargeAllocation. لا يُحوّل هذا الجرد D09 إلى قرار أو يجيز تنفيذ مسح.
