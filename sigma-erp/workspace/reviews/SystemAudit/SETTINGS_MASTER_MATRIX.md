# مصفوفة الإعدادات ومداخل التحقق

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

[تغطية المسح](DATA_RESET_COVERAGE.md) · [سجل التنفيذ](QA_EXECUTION_TRACKER.md) · [العيوب](DEFECT_REGISTER.md) · [المحاسبة](ACCOUNTING_VALIDATION_MATRIX.md) · [التكامل](INTEGRATION_TEST_MATRIX.md) · [التجاوب](RESPONSIVE_UI_QA_MATRIX.md) · [اختبارات منع التراجع](REGRESSION_TEST_MATRIX.md) · [القبول](QA_ACCEPTANCE_CRITERIA.md)

**Review evidence** · For every setting, link the editor and persisted key to [the field inventory](SETTINGS_FIELD_INVENTORY.md), all consuming actions and the [dependency register](CROSS_SCREEN_IMPACT_REGISTER.md). Record precedence when inputs disagree, the fallback for a missing value and the distinct failure behavior for an unavailable store. Repeat T20 for both roles, branches and companies. Include T19 for cost center conflicts. Keep D06, D08 and D10 open until the owners supply evidence.

تشمل 27 تبويبًا داخل الإعدادات و8 مداخل مستقلة واردة في [تحليل الأثر](../SETTINGS_CONSUMPTION_IMPACT_ANALYSIS.md). تمت مطابقة المسارات مع [المسارات L57](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L57) و[قائمة التبويبات L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/settings-layout/settings-layout.component.ts#L27). لا يُحسب /Setting مرتين لأنه يحوّل إلى /HrmSetting. شاشة /ApprovalDocuments تستعمل سياسات الاعتماد. صفحات العميل والتعرفة ووسيلة الدفع تنتج قواعد أيضًا، راجع [العلاقات](CROSS_SCREEN_IMPACT_REGISTER.md).

**طريقة القراءة** · الحالة المنقولة عن تحليل 24 نوفمبر تخص مثالًا محددًا في ذلك التحليل. «حفظ موصوف» يعني أن أثر التشغيل يحتاج دليلًا. روابط المستهلكين نقاط بحث مبدئية، وليست تقريرًا بأن كل خيار يعمل على كل رابط. كل المداخل بانتظار التحقق التشغيلي في هذه الخطة. للبحث من الشاشة ابدأ من [سجل الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md).

| المسار | المجموعة | صفوف الفهرس | الدليل السابق | أولوية مقترحة |
| --- | --- | --- | --- | --- |
| [common](SETTINGS_MASTER_MATRIX.md#set-common) | العامة | [311](SETTINGS_FIELD_INVENTORY.md#keys-common) | جزئي | P0 |
| [profile](SETTINGS_MASTER_MATRIX.md#set-profile) | الهوية والطباعة | [2](SETTINGS_FIELD_INVENTORY.md#keys-profile) | جزئي | P1 |
| [documentNumber](SETTINGS_MASTER_MATRIX.md#set-documentnumber) | ترقيم المستندات | [183](SETTINGS_FIELD_INVENTORY.md#keys-documentnumber) | جزئي | P0 |
| [userManagement](SETTINGS_MASTER_MATRIX.md#set-usermanagement) | إدارة المستخدمين | [4](SETTINGS_FIELD_INVENTORY.md#keys-usermanagement) | حفظ موصوف | P1 |
| [eSalik](SETTINGS_MASTER_MATRIX.md#set-esalik) | سالك | [19](SETTINGS_FIELD_INVENTORY.md#keys-esalik) | حفظ موصوف | P1 |
| [eDarb](SETTINGS_MASTER_MATRIX.md#set-edarb) | درب | [16](SETTINGS_FIELD_INVENTORY.md#keys-edarb) | حفظ موصوف | P1 |
| [finesSettings](SETTINGS_MASTER_MATRIX.md#set-finessettings) | المخالفات | [30](SETTINGS_FIELD_INVENTORY.md#keys-finessettings) | حفظ موصوف | P1 |
| [chargeSettings](SETTINGS_MASTER_MATRIX.md#set-chargesettings) | الرسوم | [7](SETTINGS_FIELD_INVENTORY.md#keys-chargesettings) | أثر محدد | P0 |
| [holidaysSetting](SETTINGS_MASTER_MATRIX.md#set-holidayssetting) | العطلات | [2](SETTINGS_FIELD_INVENTORY.md#keys-holidayssetting) | أثر محدد | P1 |
| [limousineSettings](SETTINGS_MASTER_MATRIX.md#set-limousinesettings) | الليموزين | [68](SETTINGS_FIELD_INVENTORY.md#keys-limousinesettings) | جزئي | P1 |
| [equipment](SETTINGS_MASTER_MATRIX.md#set-equipment) | المعدات | [1](SETTINGS_FIELD_INVENTORY.md#keys-equipment) | أثر محدد | P1 |
| [costCenters](SETTINGS_MASTER_MATRIX.md#set-costcenters) | مراكز التكلفة | [4](SETTINGS_FIELD_INVENTORY.md#keys-costcenters) | حفظ موصوف | P0 |
| [emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) | البريد الصادر | [9](SETTINGS_FIELD_INVENTORY.md#keys-emailsmtp) | أثر محدد | P1 |
| [fields](SETTINGS_MASTER_MATRIX.md#set-fields) | خيارات الحقول | [132](SETTINGS_FIELD_INVENTORY.md#keys-fields) | جزئي | P0 |
| [notificationsSettingsModel](SETTINGS_MASTER_MATRIX.md#set-notificationssettingsmodel) | الإشعارات | [12](SETTINGS_FIELD_INVENTORY.md#keys-notificationssettingsmodel) | حفظ موصوف | P1 |
| [paymentGatewaySetting](SETTINGS_MASTER_MATRIX.md#set-paymentgatewaysetting) | بوابة الدفع | [4](SETTINGS_FIELD_INVENTORY.md#keys-paymentgatewaysetting) | حفظ موصوف | P1 |
| [approvalLevel](SETTINGS_MASTER_MATRIX.md#set-approvallevel) | سياسات الموافقة | [8](SETTINGS_FIELD_INVENTORY.md#keys-approvallevel) | أثر محدد | P0 |
| [formsAndFields](SETTINGS_MASTER_MATRIX.md#set-formsandfields) | النماذج والحقول | [8](SETTINGS_FIELD_INVENTORY.md#keys-formsandfields) | حفظ موصوف | P1 |
| [vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) | مصروفات المركبات | [1](SETTINGS_FIELD_INVENTORY.md#keys-vehicleexpenses) | أثر محدد | P1 |
| [workshopSetting](SETTINGS_MASTER_MATRIX.md#set-workshopsetting) | الورشة | [14](SETTINGS_FIELD_INVENTORY.md#keys-workshopsetting) | حفظ موصوف | P1 |
| [brokerSetting](SETTINGS_MASTER_MATRIX.md#set-brokersetting) | الوسيط | [3](SETTINGS_FIELD_INVENTORY.md#keys-brokersetting) | حفظ موصوف | P1 |
| [nationIDFormat](SETTINGS_MASTER_MATRIX.md#set-nationidformat) | تنسيق الهوية | [2](SETTINGS_FIELD_INVENTORY.md#keys-nationidformat) | حفظ موصوف | P1 |
| [directDebitAuthorizationSetting](SETTINGS_MASTER_MATRIX.md#set-directdebitauthorizationsetting) | الخصم المباشر | [8](SETTINGS_FIELD_INVENTORY.md#keys-directdebitauthorizationsetting) | حفظ موصوف | P1 |
| [apiKeySetting](SETTINGS_MASTER_MATRIX.md#set-apikeysetting) | مفاتيح الربط والبيانات التجريبية | [5](SETTINGS_FIELD_INVENTORY.md#keys-apikeysetting) | جزئي | P1 |
| [enterpriseDashboard](SETTINGS_MASTER_MATRIX.md#set-enterprisedashboard) | لوحة الإدارة | [5](SETTINGS_FIELD_INVENTORY.md#keys-enterprisedashboard) | قرار | P1 |
| [hrmSetting](SETTINGS_MASTER_MATRIX.md#set-hrmsetting) | الموارد البشرية المختصرة | [3](SETTINGS_FIELD_INVENTORY.md#keys-hrmsetting) | جزئي | P1 |
| [agreementDocument](SETTINGS_MASTER_MATRIX.md#set-agreementdocument) | مستندات العقود | [3](SETTINGS_FIELD_INVENTORY.md#keys-agreementdocument) | جزئي | P1 |
| [AccountSetting](SETTINGS_MASTER_MATRIX.md#set-accountsetting) | تصنيف الحسابات | [11](SETTINGS_FIELD_INVENTORY.md#keys-accountsetting) | مدخل مستقل | P1 |
| [BillSettings](SETTINGS_MASTER_MATRIX.md#set-billsettings) | فواتير الموردين | [2](SETTINGS_FIELD_INVENTORY.md#keys-billsettings) | مدخل مستقل | P0 |
| [LeaseCostSetting](SETTINGS_MASTER_MATRIX.md#set-leasecostsetting) | تكلفة التأجير الطويل | [9](SETTINGS_FIELD_INVENTORY.md#keys-leasecostsetting) | مدخل مستقل | P1 |
| [LinkAccounts](SETTINGS_MASTER_MATRIX.md#set-linkaccounts) | ربط الحسابات | [6](SETTINGS_FIELD_INVENTORY.md#keys-linkaccounts) | مدخل مستقل | P0 |
| [FinancialReportSettings](SETTINGS_MASTER_MATRIX.md#set-financialreportsettings) | القوائم المالية | [20](SETTINGS_FIELD_INVENTORY.md#keys-financialreportsettings) | مدخل مستقل | P0 |
| [EmailTemplates](SETTINGS_MASTER_MATRIX.md#set-emailtemplates) | قوالب الرسائل | [5](SETTINGS_FIELD_INVENTORY.md#keys-emailtemplates) | مدخل مستقل | P1 |
| [AccountLinking](SETTINGS_MASTER_MATRIX.md#set-accountlinking) | ربط حسابات الموارد البشرية | [6](SETTINGS_FIELD_INVENTORY.md#keys-accountlinking) | مدخل مستقل | P0 |
| [HrmSetting](SETTINGS_MASTER_MATRIX.md#set-standalone-hrmsetting) | الموارد البشرية التفصيلية | [23](SETTINGS_FIELD_INVENTORY.md#keys-standalone-hrmsetting) | مدخل مستقل | P0 |

## فروق يلزم تتبعها

المقارنة الحرفية مع حصر Common القديم تعطي ستة أسماء حاضرة جديدة وأربعة أسماء قديمة غائبة. قد يكون بعضها تصحيح تهجئة. لا يُفترض ترحيل بيانات أو إسقاط مفاتيح من هذه المقارنة.

| الاتجاه | أسماء الخصائص |
| --- | --- |
| في تخطيط اليوم فقط | allPricesWithoutTax · displayExtendedAgreementDetailsInLogAndExport · halfDaySlab1From · halfDaySlab2From · isPoNoMandatoryForCompanyIn · showYearFilterInDateRange |
| في الفهرس السابق فقط | displayExtendedAgreementDetailsInLogAndExportRentalLease · halfDaySlab1Fom · halfDaySlab2Fom · isPoNoMandatoryForComapnyIn |



- يسرد [المرجع القديم](../../../references/settings/README.md) 24 صفحة. التبويبات الإضافية في التسجيل هي emailSmtp وvehicleExpenses وenterpriseDashboard. يحتوي Fields على 20 مجموعة منها أمر الشراء وطلب الشراء كلٌ على حدة.
- تتطابق 311 خاصية عامة بين تخطيط مجموعات العرض والنموذج بعد استبعاد id. الرقم التاريخي 309 يعود إلى حصر أقدم. يختلف `ddaReceiptsPaymentMethods` عن الحقول العادية إذ يعالجه المكوّن صراحةً خارج CommonDTO. يظهر الاسم القديم separateMaleAndModelInFleet في النوع إلى جانب separateMakeAndModelInFleet المستخدم في النموذج. يلزم فحص توافق البيانات قبل اتخاذ أي قرار.
- يوجد 181 مفتاحًا أساسيًا للترقيم بعد استبعاد id ومعها حقلا نوع الفاتورة وكودها في النموذج الفرعي. لا نستنتج من ذلك تطبيق 181 قاعدة ترقيم. راجع [مولّد كل مستند](../../../references/settings/DOCUMENT_NUMBER_SETTINGS_BY_SCREEN.md).
- تفصل المراجعة بين [الملف الشخصي والطباعة](../../../references/settings/PROFILE_SETTINGS_BY_SCREEN.md) و[إعدادات الهوية والدخول](../../../references/settings/USER_MANAGEMENT_SETTINGS_BY_SCREEN.md). في Forms & Fields توجد ستة نماذج بحسب [التعداد](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/shared/enums/formType.ts) وتستحق حقولها الديناميكية حصرًا لكل نوع في مرحلة التنفيذ.
- نطاق الحصر أسماء الإعدادات في الكود. قيم الشركات والأفرع الفعلية، وما يظهر حسب الاشتراك والدور، وأسبقية إعدادات البطاقة والمستند تحتاج تحققًا مستقلًا.

<a id="set-common"></a>

### العامة · /Settings/common

**ضوابط العملات · [المرحلة 3.7](PHASE_THREE_SEVEN_CURRENCY.md)**

تتبّع عملة الأساس النشطة ودقة العملتين وسعر التحويل المؤرخ وروابط الربح والخسارة المحققة وغير المحققة لكل شركة. افحص فرع السطر وصلاحياته والفترة المفتوحة. وجود روابط الحسابات لا يتيح ترحيل تسوية بلا تخصيص مثبت. لا يوجد إعداد جديد لتجاوز المنع.

<a id="stock-policy"></a>

**سياسة المخزون · [4.2.1](PHASE_FOUR_STOCK_COSTING_PLAN.md#baseline)**

اعتُمد [المتوسط المتحرك](BUSINESS_RULES_DECISION_REGISTER.md#d26) كأساس لقراءة التقريرين لكل شركة وفرع وصنف. لا يوجد مفتاح جديد لتغييره أو للسماح بالصرف السالب. يعتمد التقرير على الافتتاحية المرحّلة وصافي الاستلام والفاتورة المرتبطة وسعر التحويل المالي المحفوظ وأصل الحركة.

لم يظهر في [إعدادات الاستلام والصرف](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/17f0ad911da33785a2b4b0abf1174ba9c41b89ae/src/app/modules/Administration/Settings/components/common/common.component.html#L1356-L1375) أو نماذج [الورشة](#set-workshopsetting) المفحوصة مفتاح يسمح بتجاوز الرصيد. خيار الصرف التلقائي من الاستلام لا يمنح استثناءً عند الاعتماد. لا تضف مفتاحًا افتراضيًا إلى حصر الحقول الفعلية.

- بدأنا [SC05](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings) باختبار تحويل قيم الإعدادات. في [Z4-16](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) حفظنا القيم وأعدنا قراءتها على SQL Express. بقي إنشاء مسودة الصرف مرتبطًا باختيار [إذن الاستلام](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-goodsreceivednote) في كل تركيبات الإعداد العام واختيار المستند. لم نغيّر القيمة الافتراضية.
- [عناصر تقييم المخزون المقترحة](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#decisions) تخص قرار D26. افتراضات الشحن والعبوة وقابلية استرداد الضريبة في النموذج ليست حقولًا مثبتة في شاشة الإعدادات. لم يتغيّر حصر الحقول.
- في [فحص الاستلام Z4-12](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) كانت قيمة AutoIssueOfItemsInJcFromGrn في صف الإعداد العام الوحيد للشركة التجريبية false. وثّقت [Z4-16](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) غياب تأثير الإعداد العام على قرار الخادم. في [Z4-17](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-preference) أصبح محرر الإذن يقرأ التفضيل لاختيار مسودة الصرف افتراضيًا في إنشاء إذن مخزون بالعملة الأساسية. يبقى قرار المستخدم هو المرسل، ولا تتغير الأذونات المحفوظة. عند تعطيل الخيار يمكن طلب الصرف يدويًا. لا يُخصم الرصيد إلا باعتماد إذن الصرف.
- [افتتاحية المخزون](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) تعتمد على تاريخ الدفعة في أول السنة المالية وفترة مفتوحة وربط حساب المخزون وحقوق ملكية الأرصدة الافتتاحية. يحدد القيد المرتبط فرع الرصيد القائم. يتطلب [الصف الجديد](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) فرعًا نشطًا من فروع الجلسة المسموح بالحركة عليها (canTransact). لا يلزم Branch.Lookup إضافي. يحتفظ الصف التاريخي غير المحدد بحالته. لا تستخدم الفرع الافتراضي للصنف لإثبات رصيد فرع. تفحص [حماية التخفيض والحذف](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) المتاح الحالي و[رصيد كل توقيت محفوظ](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) للصنف والفرع، دون مفتاح تجاوز جديد. إلغاء اعتماد الاستلام يزيل أثره من توقيت الاعتماد الأصلي، والإبطال يعكس الأثر في توقيت الإبطال. تظل صلاحيات الإجراءين مستقلة.
- تتبع في SC05 شاشة الإعداد ثم الطلب والحفظ وإعادة القراءة والمستهلك الفعلي في الخادم. وثّق غياب المسار إن لم يوجد. لا تفترض وجود إعداد لمتوسط التكلفة.
- إذا تقررت إضافة استثناء وفق [D25](BUSINESS_RULES_DECISION_REGISTER.md#d25)، اختبر القيمة عند غياب الإعداد، تغييرها ومن يملك التغيير وسريانها بعد إعادة الدخول وتبديل الشركة والفرع. حدّد أثرها عند الاعتماد المتزامن وراجع تقييم العجز مع [D26](BUSINESS_RULES_DECISION_REGISTER.md#d26).

- نقطة الدخول [تعريف المسار L65](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L65) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/common/common.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-common) · [الدليل المرتبط](../COMMON_SETTINGS_FEATURE_REVIEW.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsCommonModel/GetMySetting`, shared Angular singleton cache.
- المداخل المطلوب مطابقتها — [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/Bill](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bill) · [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle).
- اختبار المراجعة — أثر التغيير على مسودة قديمة وقيمة الضريبة وتحديث القراءة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-profile"></a>

### الهوية والطباعة · /Settings/profile

- نقطة الدخول [تعريف المسار L73](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L73) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/profile/profile.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-profile) · [الدليل المرتبط](../PROFILE_SETTINGS_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsProfileModel/Mine` read, profile resource writes.
- المداخل المطلوب مطابقتها — [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job).
- اختبار المراجعة — تحديد المخرجات التي تعرض الهوية فعليًا ومعاينة وثيقة قديمة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-documentnumber"></a>

### ترقيم المستندات · /Settings/documentNumber

- نقطة الدخول [تعريف المسار L89](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L89) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/document-number/document-number.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-documentnumber) · [الدليل المرتبط](../DOCUMENT_NUMBER_SETTINGS_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsDocumentNumberModel/GetSettings` and resource write.
- المداخل المطلوب مطابقتها — [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher) · [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement).
- اختبار المراجعة — مولّد المستند الفعلي والتزامن والفرع واليدوي وتكرار الرقم. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-usermanagement"></a>

### إدارة المستخدمين · /Settings/userManagement

- نقطة الدخول [تعريف المسار L97](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L97) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/user-management/user-management.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-usermanagement) · [الدليل المرتبط](../USER_MANAGEMENT_SETTINGS_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `RegistrationSettings/Mine`.
- المداخل المطلوب مطابقتها — [/auth](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-auth) · [/User](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-user).
- اختبار المراجعة — فصل التسجيل عن إنشاء المستخدم وعن الدخول. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-esalik"></a>

### سالك · /Settings/eSalik

- نقطة الدخول [تعريف المسار L105](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L105) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/e-salik/e-salik.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-esalik) · [الدليل المرتبط](../E_SALIK_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `ESalikSettings` accounts and `MasterSalikSettings/Mine`.
- المداخل المطلوب مطابقتها — [/FleetDownloadProcessTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocesstolls) · [/ImportSalikTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importsaliktolls) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice).
- اختبار المراجعة — فصل تعريف الحساب عن تحميل الحدث وعن احتساب رسم المستفيد. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-edarb"></a>

### درب · /Settings/eDarb

- نقطة الدخول [تعريف المسار L113](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L113) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/e-darb/e-darb.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-edarb) · [الدليل المرتبط](../E_DARB_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `EDarbSettings` accounts and `MasterDarbSettings/Mine`.
- المداخل المطلوب مطابقتها — [/FleetDownloadProcessDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessdarbtolls) · [/ImportDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importdarbtolls) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice).
- اختبار المراجعة — عدم تكرار العبور وتحديد المركبة والمستفيد والفترة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-finessettings"></a>

### المخالفات · /Settings/finesSettings

- نقطة الدخول [تعريف المسار L179](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L179) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/fines/fines.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-finessettings) · [الدليل المرتبط](../FINES_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `TrafficFile` and `SettingsFinesModel/Mine`.
- المداخل المطلوب مطابقتها — [/FleetDownloadProcessFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessfines) · [/TrafficFine](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-trafficfine) · [/ImportFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importfines) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice).
- اختبار المراجعة — فصل معالجة المخالفة عن رسمها ووجهة فاتورتها. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-chargesettings"></a>

### الرسوم · /Settings/chargeSettings

- نقطة الدخول [تعريف المسار L187](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L187) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/charges/charges.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-chargesettings) · [الدليل المرتبط](../CHARGES_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `ChargeSettings`.
- المداخل المطلوب مطابقتها — [/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement) · [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/RentalTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentaltariff).
- اختبار المراجعة — حدث الرسم ومصدر السعر والضريبة عند الإقفال. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-holidayssetting"></a>

### العطلات · /Settings/holidaysSetting

- نقطة الدخول [تعريف المسار L81](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L81) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/holidays-setting/holidays-setting.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-holidayssetting) · [الدليل المرتبط](../HOLIDAYS_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsHolidayModel`.
- المداخل المطلوب مطابقتها — [/DriverTimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-drivertimesheet) · [/Overtime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-overtime) · [/StaffTimesheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stafftimesheet) · [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll).
- اختبار المراجعة — يوم عطلة في جدول وحضور وإضافي وكشف راتب. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-limousinesettings"></a>

### الليموزين · /Settings/limousineSettings

- نقطة الدخول [تعريف المسار L127](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L127) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/limousine/limousine.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-limousinesettings) · [الدليل المرتبط](../LIMOUSINE_SETTINGS_COMPLETION_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `LimousineSettings/Mine` and `MineOptions`.
- المداخل المطلوب مطابقتها — [/TripBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripbooking) · [/LimoQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limoquotation) · [/LimousineInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineinvoice).
- اختبار المراجعة — فصل تعديل الضريبة عن توزيع الرحلات وتوليد الفواتير. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-equipment"></a>

### المعدات · /Settings/equipment

- نقطة الدخول [تعريف المسار L262](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L262) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/equipment/equipment.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-equipment) · [الدليل المرتبط](../EQUIPMENT_RENTAL_CURRENT_STATE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `EquipmentSettings` GET/POST.
- المداخل المطلوب مطابقتها — [/EquipmentRentalInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalinvoice) · [/DeliveryNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deliverynote) · [/TimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-timesheet).
- اختبار المراجعة — جرب الإنشاء اليدوي والتوليد من التسليم بجدول ساعات وبدونه. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-costcenters"></a>

### مراكز التكلفة · /Settings/costCenters

- نقطة الدخول [تعريف المسار L254](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L254) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/cost-centers/cost-centers.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-costcenters) · [الدليل المرتبط](../COST_CENTER_SETTINGS_COMPLETION_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsCostCentersModel/Mine` and `MineOptions`.
- المداخل المطلوب مطابقتها — [/Account](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-account) · [/Bill](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bill) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher).
- اختبار المراجعة — تعارض الإلزام والافتراضي والمجموعتين مع إعداد المستند والحساب. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-emailsmtp"></a>

### البريد الصادر · /Settings/emailSmtp

- نقطة الدخول [تعريف المسار L135](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L135) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/email-smtp-settings/email-smtp-settings.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-emailsmtp) · [الدليل المرتبط](../EMAIL_SMTP_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `SettingsEmailSmtpModel/Mine` and `SendTestEmail`.
- المداخل المطلوب مطابقتها — [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/FleetAlerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetalerts) · [/Reports/VehicleRentalDetails](ROUTE_AND_MENU_INVENTORY.md#r-reports-vehiclerentaldetails).
- اختبار المراجعة — فصل اختبار الاتصال عن تفعيل الإرسال الفعلي وحالة الفشل. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-fields"></a>

### خيارات الحقول · /Settings/fields

- [اختبار الحفظ والأثر](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) · يعيد [مرتجع الأصناف](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemreturn) تقييم إلزام السبب عند إنشاء المسودة وتعديلها واعتمادها. يفرض [أمر العمل](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job) فحص الجودة عند الإغلاق إذا فُعّل. إيقاف إلزام السبب وحده حافظ على شرط الجودة.

- نقطة الدخول [تعريف المسار L246](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L246) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/fields/fields.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-fields) · [الدليل المرتبط](../FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `FieldsSettings` batch GET/POST.
- المداخل المطلوب مطابقتها — [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) · [/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle) · [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder) · [/PurchaseRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaserequest) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher).
- اختبار المراجعة — قارن الحقول المأخوذة من الخادم بكل محرر مع التحقق عند الحفظ. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-notificationssettingsmodel"></a>

### الإشعارات · /Settings/notificationsSettingsModel

- نقطة الدخول [تعريف المسار L141](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L141) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/notifications/notifications.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-notificationssettingsmodel) · [الدليل المرتبط](../NOTIFICATIONS_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `NotificationsSettingsModel` and booking rows keyed by action.
- المداخل المطلوب مطابقتها — [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [/FleetServiceBookings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetservicebookings).
- اختبار المراجعة — متى يحدث التنبيه ولمن وما مصير إعادة المحاولة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-paymentgatewaysetting"></a>

### بوابة الدفع · /Settings/paymentGatewaySetting

- نقطة الدخول [تعريف المسار L149](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L149) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/payment-gateway-setting/payment-gateway-setting.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-paymentgatewaysetting) · [الدليل المرتبط](../PAYMENT_GATEWAY_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `PaymentGateway/Mine`.
- المداخل المطلوب مطابقتها — [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt).
- اختبار المراجعة — الأهلية ومرجع التحصيل ومنع التسجيل المزدوج في بيئة اختبار. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-approvallevel"></a>

### سياسات الموافقة · /Settings/approvalLevel

- نقطة الدخول [تعريف المسار L157](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L157) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/approvals/approvals.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-approvallevel) · [الدليل المرتبط](../ERP_APPROVAL_CURRENT_STATE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — Shared `DocumentApprovalWorkflowService` and backend `DocumentApprovalService`.
- المداخل المطلوب مطابقتها — [/ApprovalDocuments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-approvaldocuments) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) · [/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder).
- اختبار المراجعة — بدون مستويات وبمستوى وبقرار جارٍ وتاريخ سابق ومن يرحّل. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-formsandfields"></a>

### النماذج والحقول · /Settings/formsAndFields

- نقطة الدخول [تعريف المسار L238](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L238) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/forms-and-fields/forms-and-fields.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-formsandfields) · [الدليل المرتبط](../FORMS_AND_FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `FormConfiguration/GetByType/{type}` and `Mine/{type}`.
- المداخل المطلوب مطابقتها — [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) · [/Supplier](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplier) · [/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle) · [/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job).
- اختبار المراجعة — حدّد صاحب الإلزام عند التداخل مع Fields وافحص المستندات والترتيب. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-vehicleexpenses"></a>

### مصروفات المركبات · /Settings/vehicleExpenses

- نقطة الدخول [تعريف المسار L165](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L165) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/vehicle-expense-settings/vehicle-expense-settings.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-vehicleexpenses) · [الدليل المرتبط](../VEHICLE_EXPENSE_REPORT_ACCOUNT_SELECTION_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `VehicleExpenseSettings/Mine`.
- المداخل المطلوب مطابقتها — [/Reports/VehicleExpense](ROUTE_AND_MENU_INVENTORY.md#r-reports-vehicleexpense).
- اختبار المراجعة — قارن اختيار حساب بالاختيار الفارغ وباستبعادات تقرير الربحية. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-workshopsetting"></a>

### الورشة · /Settings/workshopSetting

- [اختبار حفظ إعدادات سعر القطع](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) · ثبت حفظ الهامش في المدى من صفر إلى 100 حتى منزلتين. لم يتغير سعر المهمة عند الصرف في المقارنة المحلية. يظل مصدر آخر شراء وتوقيت إعادة التسعير وإلزام قابلية التحرير بحاجة إلى عقد تشغيل. لا تعتبر هذه الخيارات طريقة تقييم مخزون.

- نقطة الدخول [تعريف المسار L171](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L171) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/workshop/workshop.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-workshopsetting) · [الدليل المرتبط](../WORKSHOP_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `WorkshopSetting/Mine`.
- المداخل المطلوب مطابقتها — [/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job) · [/WorkOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workorder) · [/ItemIssue](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissue) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice).
- اختبار المراجعة — مخزون وأجور ومركز تكلفة وقيد إغلاق أمر الشغل. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-brokersetting"></a>

### الوسيط · /Settings/brokerSetting

- نقطة الدخول [تعريف المسار L195](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L195) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/broker/broker.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-brokersetting) · [الدليل المرتبط](../BROKER_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `BrokerSetting/Mine` and `MineOptions`.
- المداخل المطلوب مطابقتها — [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement).
- اختبار المراجعة — ربط المجموعة بالعقد وأثره في الطباعة والعمولة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-nationidformat"></a>

### تنسيق الهوية · /Settings/nationIDFormat

- نقطة الدخول [تعريف المسار L203](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L203) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/nation-id-format/nation-idformat.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-nationidformat) · [الدليل المرتبط](../NATIONAL_ID_FORMAT_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `NationalIdFormatSettingModel/Mine`.
- المداخل المطلوب مطابقتها — [/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [/Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staff).
- اختبار المراجعة — تحقق الصيغة حسب الدولة في شاشة الإدخال والخادم. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-directdebitauthorizationsetting"></a>

### الخصم المباشر · /Settings/directDebitAuthorizationSetting

- نقطة الدخول [تعريف المسار L121](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L121) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/dda/dda.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-directdebitauthorizationsetting) · [الدليل المرتبط](../DDA_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `DirectDebitAuthorizationSetting/Mine`.
- المداخل المطلوب مطابقتها — [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/ImportCustomers](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importcustomers).
- اختبار المراجعة — راجع خريطة الاستيراد والحقل المطلوب قبل ربط السند. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-apikeysetting"></a>

### مفاتيح الربط والبيانات التجريبية · /Settings/apiKeySetting

- نقطة الدخول [تعريف المسار L216](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L216) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/api-key/api-key.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-apikeysetting) · [الدليل المرتبط](../SETTINGS_CONSUMPTION_IMPACT_ANALYSIS.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `ApiKeySetting/Mine` plus the separate mock-data settings and generation endpoints.
- المداخل المطلوب مطابقتها — [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle).
- اختبار المراجعة — افصل الخرائط عن تفضيلات مولّد البيانات ولا تسجّل أي سر. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-enterprisedashboard"></a>

### لوحة الإدارة · /Settings/enterpriseDashboard

- نقطة الدخول [تعريف المسار L224](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L224) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/enterprise-dashboard/enterprise-dashboard.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-enterprisedashboard) · [الدليل المرتبط](../ENTERPRISE_DASHBOARD_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `EnterpriseDashboardSettings/Mine`.
- المداخل المطلوب مطابقتها — [/dashboard](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dashboard) · [/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit).
- اختبار المراجعة — تحديد مصدر الشبكات وانتهاء الحجز المسبق وصلاحية العرض. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-hrmsetting"></a>

### الموارد البشرية المختصرة · /Settings/hrmSetting

- نقطة الدخول [تعريف المسار L211](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L211) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/hrm/hrm.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-hrmsetting) · [الدليل المرتبط](../HRM_CURRENT_STATE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `HrmSetting`.
- المداخل المطلوب مطابقتها — [/HrmSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrmsetting) · [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [/Overtime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-overtime).
- اختبار المراجعة — تبديل أحد الخيارات الثلاثة والتحقق من عدم فقد بقية إعدادات الرواتب. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-agreementdocument"></a>

### مستندات العقود · /Settings/agreementDocument

- نقطة الدخول [تعريف المسار L230](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L230) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/agreement-document/agreement-document.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-agreementdocument) · [الدليل المرتبط](../AGREEMENT_DOCUMENT_SETTINGS_SCREEN_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — `AgreementDocument/Mine`.
- المداخل المطلوب مطابقتها — [/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice).
- اختبار المراجعة — فرق بين عرض المرفق والإلزام عند الإجراء والإدراج بالطباعة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-accountsetting"></a>

### تصنيف الحسابات · /AccountSetting

- نقطة الدخول [تعريف المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/AccountSetting/account-setting.routes.ts#L7) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/AccountSetting/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-accountsetting) · [الدليل المرتبط](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/Account](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-account) · [/Ledger](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-ledger) · [/BalanceSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheet).
- اختبار المراجعة — تصنيف الحساب وموقعه في القوائم وحالة حساب له حركة. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-billsettings"></a>

### فواتير الموردين · /BillSettings

- نقطة الدخول [تعريف المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/billsettings.routes.ts#L8) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-billsettings) · [الدليل المرتبط](../Authorization/BILL_SETTINGS_EDITOR_ACCESS_HANDOFF.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/Bill](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bill) · [/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder) · [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment).
- اختبار المراجعة — إلزام مركز التكلفة والحقل الخاص ومقارنة تبويب Fields قبل الحفظ والترحيل. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-leasecostsetting"></a>

### تكلفة التأجير الطويل · /LeaseCostSetting

- نقطة الدخول [تعريف المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostSetting/leasecostsetting.routes.ts#L7) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostSetting/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-leasecostsetting) · [الدليل المرتبط](../LEASE_COST_SETTING_DISCOVERY_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/LeaseInquiry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseinquiry) · [/LeaseQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasequotation) · [/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement).
- اختبار المراجعة — الأعوام والنسبة وقيمة المركبة وتوقيت تثبيت تكلفة العرض. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-linkaccounts"></a>

### ربط الحسابات · /LinkAccounts

- نقطة الدخول [تعريف المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Link%20Accounts/LinkAccounts/linkaccounts.routes.ts#L8) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Link%20Accounts/LinkAccounts/components/details/details.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-linkaccounts) · [الدليل المرتبط](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher).
- اختبار المراجعة — مطابقة كل مصدر ترحيل وفرعه بحساب صالح واختبار غياب الربط. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-financialreportsettings"></a>

### القوائم المالية · /FinancialReportSettings

- نقطة الدخول [تعريف المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FinancialReportSettings/financial-report-settings.routes.ts#L6) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FinancialReportSettings/components/workspace/workspace.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-financialreportsettings) · [الدليل المرتبط](../Accounts/FINANCIAL_REPORT_SETTINGS_FEATURE_REVIEW.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/CashFlowStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashflowstatement) · [/IncomeStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatement) · [/BalanceSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheet).
- اختبار المراجعة — مجموع السطور والتصنيف وإعادة عرض فترة مقفلة ومطابقة دفتر الأستاذ. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-emailtemplates"></a>

### قوالب الرسائل · /EmailTemplates

- نقطة الدخول [تعريف المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/emailTemplates/emailTemplates.routes.ts#L8) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/emailTemplates/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-emailtemplates) · [الدليل المرتبط](../EMAIL_TEMPLATES_SETTINGS_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking).
- اختبار المراجعة — مصدر المستلم ولغة الرسالة والبيانات المحفوظة وقت الطلب وعدم تكرار الإرسال. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-accountlinking"></a>

### ربط حسابات الموارد البشرية · /AccountLinking

- نقطة الدخول [تعريف المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Account%20Linking/LinkAccounts/linkaccounts.routes.ts#L7) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Account%20Linking/LinkAccounts/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-accountlinking) · [الدليل المرتبط](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_CONTRACT_FREEZE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [/SalaryVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salaryvoucher) · [/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher).
- اختبار المراجعة — فصل ربط عناصر الراتب عن الربط العام ومطابقة قيد الاستحقاق والصرف. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.

<a id="set-standalone-hrmsetting"></a>

### الموارد البشرية التفصيلية · /HrmSetting

- نقطة الدخول [تعريف المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Settings/HrmSetting/hrmsetting.routes.ts#L5) · [المكوّن](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Settings/HrmSetting/components/list/list.component.ts) · [المفاتيح](SETTINGS_FIELD_INVENTORY.md#keys-standalone-hrmsetting) · [الدليل المرتبط](../HRM_CURRENT_STATE.md).
- مصدر القراءة أو الحفظ حسب الحصر السابق — راجع نموذج الحفظ وسجل المسارات.
- المداخل المطلوب مطابقتها — [/Attendance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-attendance) · [/Overtime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-overtime) · [/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [/ProcessLeaveSalary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processleavesalary) · [/FinalSettlementProcess](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-finalsettlementprocess).
- اختبار المراجعة — قارن التبويبين ومصدر الحفظ المشترك، ثم أيام الشهر والبدلات وما يرفضه محرك الرواتب. سجّل نتيجة اختلاف القيمة وغيابها وفشل القراءة مع المستند السابق والجديد.
