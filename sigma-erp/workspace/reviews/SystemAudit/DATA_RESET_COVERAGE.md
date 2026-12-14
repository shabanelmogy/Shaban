# Data Reset · قرار تغطية كل وحدة وبياناتها

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

**الحالة الحالية** · توجد خدمة ومعاينة وتصنيف بالنطاقات والعلاقات. لا يظهر في الخدمة والاختبارات المفحوصة شرط يُلزم كل جدول جديد بقرار صريح في جميع الأنماط. الانضمام إلى نطاق يختلف عن ظهور زر للوحدة في الواجهة. حتى إضافة إعداد جديد إلى جدول قديم تستحق مراجعة أثره على السجلات المحتفظ بها.

**ضابط المراجعة المقترح من الآن** · لكل وحدة جديدة أو تغيير يخزّن بيانات، أضف سجلًا لكل مجموعة بيانات متجانسة ثم حدّد الجداول والصفوف المملوكة لها. القرار «يدخل»، «يبقى»، «جزئي بشرط محدد»، «خارج النطاق بدليل»، أو «قرار معلق». المعلق يمنع إغلاق هذا البند. الشاشة التي تعرض فقط تربط بمالك البيانات وتبرّر عدم وجود قرار حذف مستقل. لا يُفهم من هذا المستند تفويض بإعادة الضبط.

## ما يفعله النظام حاليًا

- المدخل [/DataReset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-datareset) مستقل وفق [خدمة الواجهة L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataReset/data-reset.service.ts:23>). يراجع [المتحكم L14](<G:/test/sigm-ang/SiGma/SiGma.ServerAPI/Controller/DatabaseResetController.cs:14>) سياسة TenantAdmin والتفعيل البيئي. الصلاحية غير قابلة للتوزيع كمنحة عادية. يختلف هذا عن ورود المسار في جرد الوصول القديم.
- [اكتشاف الجداول L824](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:824>) يستعمل نموذج EF العلائقي ويستبعد سجل الترحيلات. يُستدل على الشركة عبر SubscriptionId أو رابط مفتاح أساسي مطابق لمفتاح أجنبي إلى أصل مرتبط، بحد عمق 4. لا تعني كل علاقة أجنبية ملكية. تستبعد [حدود الشركة L598](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:598>) ما لا تثبت ملكيته والجداول المحمية، وتشمل حماية الهوية والتدقيق والمنصة سلسلة الأصول التي تشير إليها وفق [قواعد الحماية L569](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:569>).
- تعرض [المعاينة L98](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:98>) قوائم الجداول المشتركة والمحمية والمرشحة والنطاقات. يحدّد [المخطط L17](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/TenantResetPlanner.cs:17>) ترتيب التوابع والدورات. تخطيط الترتيب لا يحسم قرار الأعمال.
- يوجد 15 نطاق وحدة و3 نطاقات خاصة في [التعريفات L46](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:46>)، بالإضافة إلى All المستقل. يتكون الاختيار النهائي بعد توسيع العلاقات وتطبيق حدود الشركة. يجب مطابقة المعاينة مع الأثر المتوقع على مستوى الصفوف.

| النمط | مصدر الاختيار الحالي | ما يلزم التحقق منه |
| --- | --- | --- |
| Modules | [أسماء وبادئات وتوابع L407](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:407>) | قد تدخل بيانات وحدة أخرى بحكم علاقات الاعتماد. اختبر جمع نطاقين وإزالة التكرار. |
| transactions | [اتحاد قواعد الحركات L954](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:954>) | افحص الجداول الرئيسية ذات البادئة المشتركة. لا تعمّم قاعدة الوحدة على كل الحركات. |
| opening-balances | [خدمة مستقلة](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Accounts/OpeningBalances/OpeningBalanceResetService.cs>) | مصدر الافتتاح والمتولد منه فقط. لا تُخلط مع باقي الوحدات أو تُمسح كل القيود. |
| go-live | [استثناء إعدادات وأصولها L438](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:438>) · [قائمة الحماية L875](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:875>) | تُختار بقية جداول الشركة بعد الحماية. لا تعتمد على احتواء الاسم على Setting لإثبات الاحتفاظ بكل تهيئة. |
| All | [كل المملوك بعد الحماية L143](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:143>) | لا تسري بالضرورة حماية Go-Live نفسها. لا تفترض بقاء كل إعداد. اختبر الملكية والاستعادة قبل التفكير في تنفيذ منفصل. |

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
- في [مصنّف الموارد البشرية L1098](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:1098>) و[مصنّف الإيجار L1020](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:1020>) يظهر DriverTimeSheet في أكثر من نطاق. وفي [مصنّف المحاسبة L972](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/DataReset/DatabaseResetService.cs:972>) تندرج البادئة Payment، بينما يذكر Go-Live وسيلة الدفع ضمن الإعداد. افحص أسماء الجداول الفعلية والعلاقات والحماية قبل استنتاج النتيجة. لا يكفي تشابه الأسماء لإثبات حذف فعلي.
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

## فحص آلي مقترح لاحقًا

1. احتفظ بسجل صريح باسم الوحدة ونوع البيانات والجدول ومفتاح الشركة والتصنيف لكل نطاق والروابط المشروطة والمخازن الخارجية. اربط أي تغيير في الجدول أو علاقاته أو تغيير اسمه بالقرار السابق. اربط اختلاف المالك داخل جدول مشترك بشرط صفوف قابل للاختبار.
2. قارن الجداول المميزة في نموذج EF بالسجل في اختبار البناء. ارفض التغطية الناقصة والتكرار المتعارض والتصنيف بلا مالك. قارن أيضًا بين النموذج والمخطط المستهدف قراءةً عند مراجعة الترحيل. أبلغ عن جدول خارج النموذج دون ضمه تلقائيًا للمسح.
3. طابق النتيجة المتوقعة لكل نطاق بنتيجة المخطط بعد توسيع التوابع والحماية، وفسّر كل إضافة أو استثناء. عند إدخال وحدة جديدة لا تُنشئ زرًا مستقلًا تلقائيًا. احسم هل تتبع نطاقًا قائمًا أم تتطلب نطاقًا مستقلًا.
4. افحص بمخطط وبيانات معزولة لشركتين، تراكم التخصيصات، الروابط واللقطات وإعادة المحاولة والفشل في المنتصف. طابق أي أثر خارجي وخطة الاستعادة. لا توجد في هذه الحزمة إضافة لفحص البناء أو تغيير في آلية المسح. [T23](END_TO_END_TEST_SCENARIOS.md#t23) و[T24](END_TO_END_TEST_SCENARIOS.md#t24) لم يُنفّذا.

تبدأ المراجعة من [مراجعة الشاشة](../DATA_RESET_FEATURE_REVIEW.md) و[التصور الأقدم](../COMPANY_DATA_RESET_MAINTENANCE_EVOLUTION_PLAN.md) و[اختبارات الوصول والترتيب L15](<G:/test/sigm-ang/SiGma/tests/SiGma.BranchAccess.Tests/DatabaseResetAccessTests.cs:15>). تسود التعريفات الحالية على المقترح القديم. لم يتم استدعاء أي عملية معاينة أو تنفيذ على قاعدة بيانات.
