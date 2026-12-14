# سجل التأثير المتبادل بين الشاشات

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

**شرط إغلاق أي شاشة** · اسأل ما الذي تقرؤه، وما الذي تكتبه ويغيّر مصير شاشة أخرى، حتى لو كان حقلًا في بطاقة عميل أو صفًا في تعرفة أو اختيارًا في مستند. افحص الطريقين مستقلين. يراجع صاحب الشاشة المستهلكة أثر كل سجل، ويراجع صاحب المصدر جميع المستهلكين المتأثرين. إذا لم يُعثر على أثر، وثّق حدود البحث قبل تسجيل «غير منطبق».

**مفتاح السجل** · حقل المصدر + حدث الحفظ + نوع المستند + العملية + المستفيد والفرع. عند تعدد الأنواع افتح صفوفًا مستقلة عند الاختبار لكل نوع. لكل صف خانة لإثبات قيمة المصدر، وقيمة المستهلك قبل التغيير وبعده، ووجهة الحساب، والأثر على المسودة والتاريخ والعكس و[قرار المسح](DATA_RESET_COVERAGE.md). لا تفترض أولوية عامة للإعداد على بطاقة العميل أو العكس.

## حالة العميل والفواتير

- في [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) راجع [حفظ بيانات الفوترة L307](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Customers/Individuals/IndividualPartnerService.cs:307>). وفي [/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) راجع [حفظ الشركة L343](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Customers/Companies/CompanyService.cs:343>). توجد نماذج إدخال مختلفة. قارن ما تعرضه كل بطاقة بما يُحفظ فعليًا، ثم اعمل من [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) بالعكس حتى مصدر السعر أو هوية المستفيد. لا تساوِ بين المستفيد والسائق وصاحب العقد تلقائيًا.
- استند إلى [مرجع فوترة العملاء](../../../references/customer-billing/README.md) و[عقد الإيجار](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md) و[الحالة الأحدث](../RENTAL_INVOICE_CURRENT_STATE.md) و[عقد العملة](../CURRENCY_DOCUMENT_SELECTION_CONTRACT_FREEZE.md). استعمل الحالة الأحدث عند اختلاف التواريخ ووثّق أي تعارض. يجب فحص مسار التسوية عند الإرجاع والتوليد الدوري كلًا على حدة.
- السيناريو المتكرر هو حفظ قيمة A ثم إنشاء عقد ومعاينة، ثم تغييرها إلى B قبل التوليد وبعد حفظ المسودة وبعد الترحيل. افحص هل يقرأ المستهلك القيمة مباشرة أم يثبتها وقت الحدث أو يعيد التحقق. سجّل الاستحقاق والسعر والضريبة والاسم والرقم والفترة والبريد والقيد والطباعة وإعادة فتح التقرير. لا تطبق سياسة مراجعة اليوم على مستند مرحل تلقائيًا.

<a id="x01"></a>

### X01 · العميل المستفيد ← فترة الائتمان

- الحقول — creditPeriod. نقطة الفحص — توليد فاتورة الإيجار الدوري ثم كشف الاستحقاق.
- دليل المصدر وحدوده — التوليد يضيف أيام الائتمان لتاريخ الدفعة ويحفظ الاستحقاق. قارن التوليد والطباعة وإعادة تشغيل التقرير بعد تعديل البطاقة.
- المراجع — [الحساب L254](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:254>) · [الحفظ L460](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:460>). الاختبار — [T01](END_TO_END_TEST_SCENARIOS.md#t01). الحالة — مفتوح للتشغيل.

<a id="x02"></a>

### X02 · العميل ← التعرض الائتماني

- الحقول — creditLimit. نقطة الفحص — معاينة التوليد وحساب العميل.
- دليل المصدر وحدوده — الحد الموجب يقارن بالتعرض وتحدّد حالة التجاوز. عقد الإيجار يصف تحذيرًا. اختبر الصفر والمساواة والتجاوز وتغير الرصيد بين المعاينة والحفظ.
- المراجع — [التجاوز L265](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:265>) · [عقد الإيجار](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md). الاختبار — [T02](END_TO_END_TEST_SCENARIOS.md#t02). الحالة — مفتوح للتشغيل.

<a id="x03"></a>

### X03 · المستفيد والفرع ← الهوية الضريبية

- الحقول — taxRule · trn · Company.vat. نقطة الفحص — فاتورة الإيجار والقيد والطباعة والتقرير.
- دليل المصدر وحدوده — التوليد يقرأ تصنيف المستفيد ويستخدم رقم فوترة العميل أولًا ثم رقم الشركة كبديل. راجع تمييز المعفى عن الصفري وفصل السائق وحفظ الهوية وقت الإصدار.
- المراجع — [قراءة L333](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceSourceService.cs:333>) · [لقطة L463](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:463>). الاختبار — [T03](END_TO_END_TEST_SCENARIOS.md#t03). الحالة — مفتوح للتشغيل.

<a id="x04"></a>

### X04 · العميل ← دورية الفوترة

- الحقول — invoicingRule · invoicingType · leaseInvoicingRule · leaseInvoicingType. نقطة الفحص — توليد الإيجار والتأجير الطويل.
- دليل المصدر وحدوده — يتقدم إعداد Lease الخاص عند توفره ثم العام. يراجع المساران قواعد الفترات السابقة. اختبر نهاية الشهر وتغيير القاعدة بعد فترة مستهلكة.
- المراجع — [إيجار L153](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceSourceService.cs:153>) · [طويل L177](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/LeaseInvoiceSourceService.cs:177>). الاختبار — [T04](END_TO_END_TEST_SCENARIOS.md#t04). الحالة — مفتوح للتشغيل.

<a id="x05"></a>

### X05 · العميل ← عملة الفاتورة

- الحقول — currencyId. نقطة الفحص — Miscellaneous مقابل التوليد الدوري للإيجار.
- دليل المصدر وحدوده — فاتورة Miscellaneous تقرأ تفضيل العميل أو الأساسية ثم ترفض غير الأساسية في الإنشاء الحالي. تغيير العميل إلى عملة مختلفة له قيد منفصل. الإيجار الدوري يضع الأساسية. لا تعمّم على التسوية والأنواع الأخرى.
- المراجع — [الاختيار L410](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/MiscellaneousInvoiceService.cs:410>) · [منع L81](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/MiscellaneousInvoiceService.cs:81>) · [تغيير L152](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/MiscellaneousInvoiceService.cs:152>) · [التوليد L363](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:363>). الاختبار — [T05](END_TO_END_TEST_SCENARIOS.md#t05). الحالة — مفتوح للتشغيل.

<a id="x06"></a>

### X06 · العميل ← عقد الإيجار ← الفاتورة

- الحقول — customerWiseDiscount. نقطة الفحص — سعر العقد وإجمالي الفاتورة.
- دليل المصدر وحدوده — عند تفعيل تطبيق خصم العميل وخصم يدوي يساوي صفرًا يقرأ العقد النسبة. تحقّق من عدم الخصم مرة ثانية عند الفوترة أو تمديد العقد.
- المراجع — [العقد L2663](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Rental/Agreements/RentalAgreementService.cs:2663>) · [عقد الإيجار](../RENTAL_CUSTOMER_BILLING_POLICY_CONTRACT_FREEZE.md). الاختبار — [T06](END_TO_END_TEST_SCENARIOS.md#t06). الحالة — مفتوح للتشغيل.

<a id="x07"></a>

### X07 · العميل ← رسم حدث ← فاتورة

- الحقول — rentalFineSurcharge · rentalSalikSurcharge · rentalDarbSurcharge · rentalType · salikRentalType · finesInvoice · tollsInvoice. نقطة الفحص — المخالفات وسالك ودرب وتجميع البنود.
- دليل المصدر وحدوده — مصدر الرسم يقرأ القيمة ونوعها. مصدر الفاتورة يميّز المنفصل عن المجمّع. اختبر تعديل الرسم بعد تسجيل الحدث ومطابقة المرجع والمستفيد.
- المراجع — [الرسم L136](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalBillingChargeService.cs:136>) · [تحصيل L357](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceSourceService.cs:357>). الاختبار — [T07](END_TO_END_TEST_SCENARIOS.md#t07). الحالة — مفتوح للتشغيل.

<a id="x08"></a>

### X08 · المستفيد ← قائمة إرسال البريد

- الحقول — emailInvoices · email. نقطة الفحص — فاتورة الإيجار ورسالة الإرسال.
- دليل المصدر وحدوده — تُنقل رغبة الإرسال إلى الفاتورة وتراجعها خدمة الصف. اختبر تغيير البريد وتكرار الحفظ وفشل النقل دون مراسلة حقيقية.
- المراجع — [لقطة L464](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:464>) · [قائمة الانتظار L20](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceEmailService.cs:20>). الاختبار — [T08](END_TO_END_TEST_SCENARIOS.md#t08). الحالة — مفتوح للتشغيل.

<a id="x09"></a>

### X09 · الشركة ← تجميع دفعة الفواتير

- الحقول — invoiceGenerationMethods · ProjectId · BranchId. نقطة الفحص — توليد دفعة إيجار.
- دليل المصدر وحدوده — عند اختيار MergeByProject ووجود مشروع ينتج مفتاح عميل ومشروع وفرع، وإلا عقد وفرع. راجع الفصل حسب المستفيد وعدم خلط سائق بشركة.
- المراجع — [التجميع L260](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceSourceService.cs:260>). الاختبار — [T09](END_TO_END_TEST_SCENARIOS.md#t09). الحالة — مفتوح للتشغيل.

<a id="x10"></a>

### X10 · المستفيد ← تجميع الرسوم

- الحقول — clubInvoicingCharges. نقطة الفحص — التوليد والتفصيل والطباعة.
- دليل المصدر وحدوده — ثبوت نقل القيمة وفحص تجانس المجموعة لا يثبت تجميع كل بند في المخرجات. مطلوب إثبات سلوك القيد والطباعة عند الحالتين.
- المراجع — [تجانس L229](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:229>) · [حفظ L465](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/RentalInvoiceGenerationService.cs:465>). الاختبار — [T10](END_TO_END_TEST_SCENARIOS.md#t10). الحالة — مفتوح للتشغيل.

<a id="x11"></a>

### X11 · العميل ← الأهلية والتعرفة

- الحقول — tariffCardId · isBlacklisted. نقطة الفحص — اختيار العميل والحجز والعقد ثم سعر الفاتورة.
- دليل المصدر وحدوده — مرشح. حدّد قرار المنع أو التنبيه ومتى يثبّت السعر. افصل بطاقة العميل عن صلاحية الفرع واختبر عميلًا له عقد قائم.
- المراجع — [تعرفة](../TARIFF_CARD_BRANCH_SETTINGS_UI_CONTRACT_FREEZE.md) · [الدورة](../RENTAL_CURRENT_STATE.md). الاختبار — [T11](END_TO_END_TEST_SCENARIOS.md#t11). الحالة — مفتوح للتشغيل.

<a id="x12"></a>

### X12 · الإعدادات ← العقد ← الفاتورة

- الحقول — agreementDocument.isRequired · printWithInvoice. نقطة الفحص — إرفاق وثائق الإيجار والتأجير الطويل.
- دليل المصدر وحدوده — عرض الوثائق وترتيبها موثقان. يحتاج موعد الإلزام وقائمة المرفقات المطبوعة إلى دليل وقرار مستقل.
- المراجع — [المستندات L2318](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Rental/Agreements/RentalAgreementService.cs:2318>) · [agreementDocument](SETTINGS_MASTER_MATRIX.md#set-agreementdocument). الاختبار — [T12](END_TO_END_TEST_SCENARIOS.md#t12). الحالة — مفتوح للتشغيل.

<a id="x13"></a>

### X13 · سياسة الاعتماد ← الفاتورة ← القيد

- الحقول — approvalLevel · documentType. نقطة الفحص — الفواتير المؤهلة والقيد والدفتر.
- دليل المصدر وحدوده — راجع الاعتماد المباشر والنهائي للأنواع الموصولة فقط. عند فشل الترحيل لا ينبغي اكتمال الاعتماد. افحص إعادة المحاولة والمسودة الملغاة.
- المراجع — [الترحيل L430](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs:430>) · [مرجع](../ERP_APPROVAL_CURRENT_STATE.md). الاختبار — [T13](END_TO_END_TEST_SCENARIOS.md#t13). الحالة — مفتوح للتشغيل.

<a id="x14"></a>

### X14 · مدخلا HR ← الرواتب

- الحقول — isBusinessUnitsWisePayrollProcess · isPreviousMonthSalesCommissionForPayrollProcess · monthDaysCalculationRule. نقطة الفحص — الرواتب والتسوية.
- دليل المصدر وحدوده — محرك الرواتب يعيد PayrollSettingsUnsupported عند تفعيل أحد الخيارين الأولين. يستخدم قاعدة ثلاثين يومًا عند غياب اختيار الأيام. اختبر الحفظ المتبادل وعدم فقد بقية الحقول.
- المراجع — [المحرك L537](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/HRM/Payroll/PayrollRunService.cs:537>) · [HrmSetting](SETTINGS_MASTER_MATRIX.md#set-standalone-hrmsetting). الاختبار — [T14](END_TO_END_TEST_SCENARIOS.md#t14). الحالة — مفتوح للتشغيل.

<a id="x15"></a>

### X15 · البنك وطريقة الدفع ← السند ← القيد

- الحقول — bankId · paymentMethodId · branchId. نقطة الفحص — سند القبض ثم الأستاذ.
- دليل المصدر وحدوده — التحويل البنكي يستعين بحساب البنك. الوسائل الأخرى تستعمل النوع والفرع والفئة لاختيار الحساب. افصل تحقق سند الدفع عن القبض.
- المراجع — [القبض L30](<G:/test/sigm-ang/SiGma/SiGma.Business/Services/Vouchers/ReceiptsAndPayments/Receipts/ReceiptService.PostingLines.cs:30>) · [LinkAccounts](SETTINGS_MASTER_MATRIX.md#set-linkaccounts). الاختبار — [T15](END_TO_END_TEST_SCENARIOS.md#t15). الحالة — مفتوح للتشغيل.

<a id="x16"></a>

### X16 · تأمين العميل ← سند القبض

- الحقول — approvalReceipt · branchId. نقطة الفحص — حالة الموافقة والتسوية.
- دليل المصدر وحدوده — إجراء التأمين يستهدف السند المرتبط بفرعه. اختبر غياب السند وإلغاءه ووجود شيك. راجع عند المسح بقاء الربط وحالة القيد.
- المراجع — [الإجراء L434](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CustomerDeposit/components/list/list.component.ts:434>) · [مرجع](../CUSTOMER_DEPOSITS_CYCLE_CONTRACT_FREEZE.md). الاختبار — [T16](END_TO_END_TEST_SCENARIOS.md#t16). الحالة — مفتوح للتشغيل.

<a id="x17"></a>

### X17 · فاتورة المقدم ← التحصيل ← التخصيص

- الحقول — مبلغ السند المرحّل والمخصصات القائمة. نقطة الفحص — التحصيل وحساب العميل والترحيل.
- دليل المصدر وحدوده — افصل الفاتورة المستقلة عن الناتجة من سند. اختبر التحصيل الجزئي والكامل والعكس وتطابق الرصيد مع التقرير.
- المراجع — [مرجع](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) · [تجربة سابقة](<G:/test/sigm-ang/reviews/DOCUMENT_APPROVAL_REVIEW_AR.md>). الاختبار — [T17](END_TO_END_TEST_SCENARIOS.md#t17). الحالة — مفتوح للتشغيل.

<a id="x18"></a>

### X18 · الحضور والعطلات ← الرواتب ← الحسابات

- الحقول — HrmSetting · holidaysSetting · AccountLinking. نقطة الفحص — الإضافي والاستحقاق والصرف والقيد.
- دليل المصدر وحدوده — صلة مرشحة متعددة الخطوات. طابق عناصر الموظف والدوام وتاريخ الاستحقاق بحسابات الرواتب ثم تحقق من عدم تضاعف الصرف.
- المراجع — [مرجع](../HRM_PAYROLL_CALCULATION_CONTRACT_FREEZE.md) · [مرجع](../HRM_PAYROLL_DISBURSEMENT_CONTRACT_FREEZE.md). الاختبار — [T18](END_TO_END_TEST_SCENARIOS.md#t18). الحالة — مفتوح للتشغيل.

<a id="x19"></a>

### X19 · إعدادات مراكز التكلفة ← المشتريات

- الحقول — costCenters.isMandatory · BillSettings.costCenterRequired · fields.paymentSettings. نقطة الفحص — فاتورة المورد والدفع والأستاذ.
- دليل المصدر وحدوده — تداخل مرشح يحتاج ترتيب أسبقية مع إعداد الحساب والفرع. افحص اختيار مركز غير نشط أو من مجموعة غير مناسبة.
- المراجع — [costCenters](SETTINGS_MASTER_MATRIX.md#set-costcenters) · [BillSettings](SETTINGS_MASTER_MATRIX.md#set-billsettings). الاختبار — [T19](END_TO_END_TEST_SCENARIOS.md#t19). الحالة — مفتوح للتشغيل.

## حصر حقول الفوترة في البطاقتين

تُعرض أسماء الخصائص دون أي قيم للعملاء. «استكمال» تعني أن مسار الاستهلاك لم يثبت في هذه الجولة. لا تعمّم سلوك إيجار قصير على Lease.

| المفتاح | الأفراد | الشركات | علاقة أولية | QA |
| --- | --- | --- | --- | --- |
| creditPeriod | [فرد L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:20>) | [شركة L54](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:54>) | [X01](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| creditLimit | [فرد L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:21>) | [شركة L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:55>) | [X02](CROSS_SCREEN_IMPACT_REGISTER.md#x02) | مفتوح |
| trn | [فرد L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:22>) | [شركة L56](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:56>) | [X03](CROSS_SCREEN_IMPACT_REGISTER.md#x03) | مفتوح |
| tariffCardId | [فرد L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:23>) | [شركة L74](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:74>) | [X11](CROSS_SCREEN_IMPACT_REGISTER.md#x11) | مفتوح |
| currencyId | [فرد L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:24>) | [شركة L75](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:75>) | [X05](CROSS_SCREEN_IMPACT_REGISTER.md#x05) | مفتوح |
| invoicingRule | [فرد L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:25>) | [شركة L57](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:57>) | [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04) | مفتوح |
| invoicingType | [فرد L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:26>) | [شركة L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:58>) | [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04) | مفتوح |
| leaseInvoicingRule | [فرد L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:27>) | [شركة L59](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:59>) | [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04) | مفتوح |
| leaseInvoicingType | [فرد L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:28>) | [شركة L60](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:60>) | [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04) | مفتوح |
| taxRule | [فرد L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:29>) | [شركة L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:76>) | [X03](CROSS_SCREEN_IMPACT_REGISTER.md#x03) | مفتوح |
| finesInvoice | [فرد L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:30>) | [شركة L70](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:70>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| tollsInvoice | [فرد L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:31>) | [شركة L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:67>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| rentalSalikSurcharge | [فرد L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:32>) | [شركة L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:61>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| rentalFineSurcharge | [فرد L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:33>) | [شركة L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:62>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| leaseSalikSurcharge | [فرد L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:34>) | [شركة L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:64>) | استكمال أثر رسوم Lease ومصدرها قبل اعتمادها | مفتوح |
| leaseFineSurcharge | [فرد L35](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:35>) | [شركة L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:65>) | استكمال أثر رسوم Lease ومصدرها قبل اعتمادها | مفتوح |
| rentalDarbSurcharge | [فرد L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:36>) | [شركة L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:71>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| leaseDarbSurcharge | [فرد L37](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:37>) | [شركة L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:72>) | استكمال أثر رسوم Lease ومصدرها قبل اعتمادها | مفتوح |
| customerWiseDiscount | [فرد L38](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:38>) | [شركة L73](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:73>) | [X06](CROSS_SCREEN_IMPACT_REGISTER.md#x06) | مفتوح |
| clubInvoicingCharges | [فرد L39](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:39>) | [شركة L77](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:77>) | [X10](CROSS_SCREEN_IMPACT_REGISTER.md#x10) | مفتوح |
| emailInvoices | [فرد L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:40>) | [شركة L79](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:79>) | [X08](CROSS_SCREEN_IMPACT_REGISTER.md#x08) | مفتوح |
| isBlacklisted | [فرد L41](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:41>) | [شركة L78](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:78>) | [X11](CROSS_SCREEN_IMPACT_REGISTER.md#x11) | مفتوح |
| salikLeaseType | [فرد L42](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:42>) | [شركة L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:68>) | استكمال أثر رسوم Lease ومصدرها قبل اعتمادها | مفتوح |
| salikRentalType | [فرد L43](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:43>) | [شركة L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:69>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| rentalType | [فرد L44](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:44>) | [شركة L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:63>) | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) | مفتوح |
| leaseType | [فرد L45](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/models/create.ts:45>) | [شركة L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/partner-editor.ts:66>) | استكمال أثر رسوم Lease ومصدرها قبل اعتمادها | مفتوح |
| invoiceGenerationMethods | لا يخص النموذج | [شركة L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/models/create.ts:33>) | [X09](CROSS_SCREEN_IMPACT_REGISTER.md#x09) | مفتوح |

## سجل الإغلاق عند تنفيذ أي مراجعة

| رقم العلاقة | المصدر ونطاقه | المستهلك والعملية | الأسبقية ووقت القراءة | السابق / الجديد / العكس | أثر المسح | النتيجة والدليل والمسؤول |
| --- | --- | --- | --- | --- | --- | --- |
| X… | يُستكمل | يُستكمل | قرار أو عقد | قِيَم متوقعة وفعلية | DR… | مفتوح |
