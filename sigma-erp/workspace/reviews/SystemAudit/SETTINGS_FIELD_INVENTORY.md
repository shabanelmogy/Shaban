# حقول الإعدادات حسب مصدرها

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

استخدم البحث باسم الخاصية. لكل سجل مفتاح مركّب من المسار والنموذج والخاصية. يشير رابط السطر إلى التصريح في نسخة العمل المحلية. الوصف العربي من مفردات الواجهة عند توفر تطابق. راجع تسمية الحقل في القالب قبل الاعتماد. تُذكر أسماء حقول الاتصال دون أي قيم.

- لا يمثل عدد الصفوف عدد خيارات مستقلة. تتضمن البيانات مجموعات وبنودًا فرعية وحقولًا تتكرر عبر محررين، وقد تأتي اختيارات إضافية من الخادم. استُبعدت معرّفات الصفوف وبيانات التتبع والحذف وحالات وجود كلمة المرور. يلزم مراجعة أسماء التوافق القديم والحقول المتولدة وقت التشغيل.
- طوبقت مفاتيح Common مع مجموعات العرض والنموذج، ومفاتيح الترقيم الرئيسية مع نموذج الحفظ في الواجهة. بقية الصفوف مستخرجة من نماذج الإدخال والأنواع المتداخلة المختارة، دون إثبات الحفظ أو الاستهلاك التشغيلي. أوصاف «قراءة» و«حفظ» في Common تخص [حصر نوفمبر](../../../references/settings/COMMON_SETTINGS_BY_SCREEN.md) فقط.
- عند الفحص حدّث حالة الحقل هنا وسجّل كل أثر مستقل في [سجل العلاقات](CROSS_SCREEN_IMPACT_REGISTER.md). استخدم «معلن»، «محفوظ»، «قراءة مؤكدة»، «جزئي»، «متحقق بالتشغيل»، «قرار» أو «غير منطبق بدليل». لا تنتقل من تصريح إلى تشغيل بمجرد وجود مرجع نصي.

<a id="keys-common"></a>

## العامة · common

[common](SETTINGS_MASTER_MATRIX.md#set-common) · 311 سجلًا · [مرجع](../COMMON_SETTINGS_FEATURE_REVIEW.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| system / dateTimeCurrency | `timeZone` | المنطقة الزمنية | number | [CommonDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:4>) | قراءة قديمة |
| system / dateTimeCurrency | `dateFormat` | تنسيق التاريخ | number | [CommonDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:5>) | قراءة قديمة |
| system / dateTimeCurrency | `tenantLoginTimeout` | وقت انتهاء الجلسة | number | [CommonDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:6>) | حفظ قديم |
| system / dateTimeCurrency | `currencyCode` | رمز العملة | string | [CommonDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:7>) | قراءة قديمة |
| system / dateTimeCurrency | `currencyName` | العملة | string | [CommonDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:8>) | قراءة قديمة |
| system / dateTimeCurrency | `decimalCurrencyName` | العملة العشرية | string | [CommonDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:9>) | قراءة قديمة |
| system / dateTimeCurrency | `currencyDecimals` | عدد ارقام العملة | number | [CommonDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:11>) | قراءة قديمة |
| system / dateTimeCurrency | `autoCalculateAmountInWords` | تحويل الرقم إلى كلمات | boolean | [CommonDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:10>) | حفظ قديم |
| system / dateTimeCurrency | `autoFixedDecimalRounding` | تقريب تلقائي للكسور العشرية الثابتة | boolean | [CommonDTO L221](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:221>) | حفظ قديم |
| system / generalBehaviour | `warningOnChangingBranch` | إظهار تنبيه عند تغيير الفرع | boolean | [CommonDTO L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:104>) | حفظ قديم |
| system / generalBehaviour | `showYearFilterInDateRange` | إظهار فلتر السنة في نطاق التاريخ | boolean | [CommonDTO L228](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:228>) | معلن |
| system / generalBehaviour | `enableAdditionalNotesField` | تفعيل حقل ملاحظات إضافية | boolean | [CommonDTO L38](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:38>) | حفظ قديم |
| system / generalBehaviour | `enableCostCenterGroup2` | تفعيل مجموعة مركز التكلفة 2 | boolean | [CommonDTO L168](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:168>) | حفظ قديم |
| tax / taxRate | `taxPercentage` | نسبة الضريبة | number | [CommonDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:12>) | قراءة قديمة |
| tax / taxRate | `allPricesWithoutTax` | إضافة الضريبة | boolean | [CommonDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:13>) | معلن |
| tax / taxRate | `taxInclusion` | تضمين الضريبة | number | [CommonDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:14>) | قراءة قديمة |
| tax / taxRate | `postTaxInclusive` | ترحيل الضريبة شاملة | boolean | [CommonDTO L238](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:238>) | قراءة قديمة |
| tax / taxRate | `isTaxOptional` | ضريبة اختيارية | boolean | [CommonDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:15>) | قراءة قديمة |
| tax / taxRate | `applyTaxOnTollFineParkingSurchargeForTaxExemptedCustomers` | تطبيق الضريبة على رسوم التحصيلات والغرامة والشاحنات | boolean | [CommonDTO L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:22>) | حفظ قديم |
| tax / taxImports | `taxCalculationOnBillImport` | احتساب الضريبة عند استيراد الفواتير | boolean | [CommonDTO L237](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:237>) | حفظ قديم |
| tax / taxImports | `taxPercentageInBillAndJvImport` | نسبة الضريبة في الفاتورة واستيراد قيود اليومية | boolean | [CommonDTO L141](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:141>) | حفظ قديم |
| tax / taxImports | `importVoucherLinesWithTax` | استيراد بنود السندات مع الضريبة | boolean | [CommonDTO L142](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:142>) | حفظ قديم |
| rental / pricingAndDuration | `dailyRateFromDays` | من الأيام | number | [CommonDTO L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:24>) | حفظ قديم |
| rental / pricingAndDuration | `dailyRateToDays` | إلى الأيام | number | [CommonDTO L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:25>) | حفظ قديم |
| rental / pricingAndDuration | `weeklyRateFromDays` | من الأيام | number | [CommonDTO L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:26>) | حفظ قديم |
| rental / pricingAndDuration | `weeklyRateToDays` | إلى الأيام | number | [CommonDTO L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:27>) | حفظ قديم |
| rental / pricingAndDuration | `enableWeeklyMonthlyRental` | إضافة الإيجار الأسبوعي/الشهري | boolean | [CommonDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:17>) | حفظ قديم |
| rental / pricingAndDuration | `enableHourlyRental` | إضافة الإيجار الساعة | boolean | [CommonDTO L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:20>) | حفظ قديم |
| rental / pricingAndDuration | `weeklyAgreementChargedMinimumOneWeek` | العقد الأسبوعي يُحتسب بحد أدنى أسبوع واحد | boolean | [CommonDTO L150](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:150>) | حفظ قديم |
| rental / pricingAndDuration | `reflectAllChargeTypesFromSettingsInRentalTariff` | إظهار كل أنواع الرسوم من الإعدادات في تعرفة التأجير | boolean | [CommonDTO L241](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:241>) | حفظ قديم |
| rental / pricingAndDuration | `rentalGracePeriodIndividualMinutes` | فترة إجازة الإيجار الفردي | number | [CommonDTO L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:18>) | حفظ قديم |
| rental / pricingAndDuration | `rentalGracePeriodCompanyMinutes` | فترة إجازة الإيجار الشركة | number | [CommonDTO L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:19>) | حفظ قديم |
| rental / pricingAndDuration | `individualGracePeriodHours` | فترة السماح للأفراد (ساعات) | number | [CommonDTO L239](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:239>) | حفظ قديم |
| rental / pricingAndDuration | `companyGracePeriodHours` | فترة السماح للشركات (ساعات) | number | [CommonDTO L240](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:240>) | حفظ قديم |
| rental / pricingAndDuration | `halfDaySlab1From` | النصف اليوم 1 من | number | [CommonDTO L79](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:79>) | معلن |
| rental / pricingAndDuration | `halfDaySlab1To` | النصف اليوم 1 إلى | number | [CommonDTO L80](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:80>) | حفظ قديم |
| rental / pricingAndDuration | `halfDaySlab2From` | النصف اليوم 2 من | number | [CommonDTO L81](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:81>) | معلن |
| rental / pricingAndDuration | `halfDaySlab2To` | النصف اليوم 2 إلى | number | [CommonDTO L82](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:82>) | حفظ قديم |
| rental / pricingAndDuration | `weekEndDay1` | النهايات الأسبوعية 1 | number | [CommonDTO L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:83>) | حفظ قديم |
| rental / pricingAndDuration | `weekEndDay2` | النهايات الأسبوعية 2 | number | [CommonDTO L84](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:84>) | حفظ قديم |
| rental / pricingAndDuration | `weekEndKMsLimit` | حد مسافة نهاية الأسبوع | number | [CommonDTO L86](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:86>) | حفظ قديم |
| rental / pricingAndDuration | `mixWeekEnds` | مزيج نهايات الأسبوع | boolean | [CommonDTO L85](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:85>) | حفظ قديم |
| rental / agreementOpening | `enableManualAgreementNoField` | تمكين إدخال رقم العقد يدويًا | boolean | [CommonDTO L100](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:100>) | حفظ قديم |
| rental / agreementOpening | `enablePickAndDropLocationInAgreement` | تفعيل موقع الاستلام والتسليم في العقد | boolean | [CommonDTO L130](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:130>) | حفظ قديم |
| rental / agreementOpening | `takeSignatureOnAgreementOpenedWebCreated` | أخذ التوقيع عند فتح العقد المُنشأ من الويب | boolean | [CommonDTO L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:132>) | حفظ قديم |
| rental / agreementOpening | `takeSignatureOnAgreementOpeningInMobileApp` | أخذ التوقيع عند فتح العقد في تطبيق الجوال | boolean | [CommonDTO L131](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:131>) | حفظ قديم |
| rental / agreementOpening | `enableFutureAgreementCheckOut` | تفعيل خاصية إتمام عملية الشراء بموجب الاتفاقية المستقبلية | boolean | [CommonDTO L37](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:37>) | حفظ قديم |
| rental / agreementOpening | `doNotAllowAgreementCreationIfDocumentsAreExpired` | عدم السماح بإنشاء عقد إذا كانت المستندات منتهية | boolean | [CommonDTO L151](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:151>) | حفظ قديم |
| rental / agreementOpening | `doNotAllowRentalAgreementCreationIfNoDocumentsAttached` | عدم السماح بإنشاء عقد إيجار إذا لم تُرفق المستندات | boolean | [CommonDTO L152](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:152>) | حفظ قديم |
| rental / agreementOpening | `enableTermsAndConditionsOnAgreementCheckOut` | تفعيل الشروط والأحكام عند إنهاء العقد | boolean | [CommonDTO L160](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:160>) | حفظ قديم |
| rental / agreementOpening | `allowComplimentaryAgreement` | السماح بعقد مجاني/مجاملة | boolean | [CommonDTO L203](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:203>) | حفظ قديم |
| rental / agreementOpening | `showBlackListedCustomerInAgreement` | عرض العملاء المحظورين في الاتفاقية | boolean | [CommonDTO L44](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:44>) | حفظ قديم |
| rental / agreementOpening | `agreementAndCustomerBalanceInRentalAgreement` | رصيد العقد والعميل في عقد الإيجار | boolean | [CommonDTO L231](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:231>) | حفظ قديم |
| rental / agreementOpening | `salesPersonMandatoryInCustomerWhileOpeningRentalAgreement` | الموظف مطلوب في العميل أثناء فتح الاتفاقية | boolean | [CommonDTO L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:36>) | حفظ قديم |
| rental / agreementOpening | `salesPersonSelectionInsteadOfSearching` | اختيار مسؤول المبيعات بدلًا من البحث | boolean | [CommonDTO L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:113>) | حفظ قديم |
| rental / agreementOpening | `doNotRentMultipleVehiclesOnSameDriverCheck` | عدم تأجير عدة مركبات على نفس السائق | boolean | [CommonDTO L149](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:149>) | حفظ قديم |
| rental / agreementOpening | `restrictVehicleSelectionInAgreementsByFleetType` | تقييد اختيار المركبة في العقود حسب نوع الأسطول | boolean | [CommonDTO L250](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:250>) | حفظ قديم |
| rental / agreementOpening | `includeCompanyDriversAndStaffInAdditionalDriverSearch` | تضمين سائقي وموظفي الشركة في البحث عن سائق إضافي | boolean | [CommonDTO L243](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:243>) | حفظ قديم |
| rental / agreementOpening | `disableKmInOutAndDriversInAgreement` | إيقاف إدخال/إخراج الكيلومترات والسائقين في العقد | boolean | [CommonDTO L179](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:179>) | حفظ قديم |
| rental / agreementOpening | `quotationIsMandatoryForAllIndividualCustomersForWeeklyAndMonthly` | العرض السعري إلزامي لجميع العملاء الأفراد للعقود الأسبوعية والشهرية | boolean | [CommonDTO L192](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:192>) | حفظ قديم |
| rental / agreementOpening | `youngDriverExperienceYears` | سنوات الخبرة | number | [CommonDTO L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:28>) | حفظ قديم |
| rental / agreementOpening | `ageLessThanYears` | العمر أقل من عدد سنوات محدد | number | [CommonDTO L78](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:78>) | حفظ قديم |
| rental / agreementChanges | `agreementAutoEndDate` | تعيين تاريخ انتهاء العقد تلقائيًا | boolean | [CommonDTO L193](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:193>) | حفظ قديم |
| rental / agreementChanges | `dontAllowAgreementExtensionIfVehicleOnAnotherBooking` | منع تمديد العقد إذا كانت المركبة على حجز آخر | boolean | [CommonDTO L242](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:242>) | حفظ قديم |
| rental / agreementChanges | `carryForwardKmsOnRentalAgreementExtension` | ترحيل الكيلومترات عند تمديد عقد التأجير | boolean | [CommonDTO L246](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:246>) | حفظ قديم |
| rental / agreementChanges | `extendLimit30Days` | حد التمديد 30 يومًا | boolean | [CommonDTO L247](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:247>) | حفظ قديم |
| rental / agreementChanges | `upgradeDowngradeAgreements` | ترقية / تخفيض العقود | boolean | [CommonDTO L244](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:244>) | حفظ قديم |
| rental / agreementChanges | `doNotCarryForwardSignatureOnAgreementUpgradeDowngrade` | عدم ترحيل التوقيع عند ترقية/تخفيض العقد (العقد وسجل الحركة) | boolean | [CommonDTO L245](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:245>) | حفظ قديم |
| rental / agreementChanges | `documentRequiredOnAgreementClose` | المستند إلزامي عند إغلاق العقد | boolean | [CommonDTO L248](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:248>) | حفظ قديم |
| rental / agreementChanges | `calculateAndShowAgreementChargesTillNow` | حساب وعرض رسوم العقد حتى الآن | boolean | [CommonDTO L154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:154>) | حفظ قديم |
| rental / agreementChanges | `displayExtendedAgreementDetailsInLogAndExport` | عرض تفاصيل العقد الموسعة في السجل والتصدير (إيجار/تأجير تمويلي) | boolean | [CommonDTO L234](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:234>) | معلن |
| rental / vehicleMovementsAndInspection | `kmsConfirmationPopupOnCheckIn` | نافذة تأكيد الكيلومترات عند تسجيل الدخول | boolean | [CommonDTO L170](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:170>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `dontAllowCheckInWithZeroKms` | عدم السماح بتسجيل الدخول بكيلومترات صفر | boolean | [CommonDTO L172](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:172>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `autoSetVehicleStatusNotReadyOnRentalAgreementClosing` | تعيين حالة المركبة غير جاهزة تلقائيًا عند إغلاق عقد التأجير | boolean | [CommonDTO L249](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:249>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `isLeftHandDriving` | القيادة من اليمين | boolean | [CommonDTO L48](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:48>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `showDamagesPicturesOnCheckCard` | عرض صورة الأضرار على البطاقة | boolean | [CommonDTO L49](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:49>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `showVehicleReplacementFuelChargesInAgreement` | عرض رسوم وقود استبدال المركبة في العقد | boolean | [CommonDTO L251](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:251>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `considerExtraFuelInWhileFuelChargesCalculation` | أخذ الوقود الإضافي في الاعتبار عند احتساب رسوم الوقود | boolean | [CommonDTO L204](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:204>) | حفظ قديم |
| rental / vehicleMovementsAndInspection | `showFuelPercentageInsteadOfFraction` | إظهار نسبة الوقود بدلًا من الكسر | boolean | [CommonDTO L195](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:195>) | حفظ قديم |
| booking / booking | `vehicleTypeOptionalInBooking` | جعل نوع المركبة اختياريًا عند الحجز | boolean | [CommonDTO L101](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:101>) | حفظ قديم |
| booking / booking | `enableManualBookingNoField` | تفعيل حقل رقم الحجز اليدوي | boolean | [CommonDTO L129](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:129>) | حفظ قديم |
| booking / booking | `allowDepositInBookingWithoutReceivingAmount` | السماح بإضافة عربون في الحجز دون استلام المبلغ | boolean | [CommonDTO L103](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:103>) | حفظ قديم |
| booking / booking | `showFlightAndCustomerContactDetailsInBookingView` | عرض بيانات الرحلة وتواصل العميل في عرض الحجز | boolean | [CommonDTO L257](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:257>) | حفظ قديم |
| booking / booking | `manuallyConfirmBooking` | تأكيد الحجز يدويًا | boolean | [CommonDTO L159](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:159>) | حفظ قديم |
| booking / booking | `createNewBookingAlwaysAsConfirmed` | إنشاء حجز جديد دائمًا كمؤكد | boolean | [CommonDTO L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:62>) | قراءة قديمة |
| booking / booking | `setVehicleOptionalInBookingConfirmation` | جعل اختيار المركبة اختياريًا عند تأكيد الحجز | boolean | [CommonDTO L102](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:102>) | حفظ قديم |
| booking / booking | `onBookingConfirmationVehicleSubstatusToBeChangedToPendingCustomerDelivery` | عند تأكيد الحجز يتم تغيير حالة المركبة إلى في انتظار تسليم العميل | boolean | [CommonDTO L212](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:212>) | حفظ قديم |
| booking / booking | `allowAgreementCreationFromBookingWhenVehicleInAnotherBranch` | السماح بإنشاء عقد من حجز عندما تكون المركبة في فرع آخر | boolean | [CommonDTO L259](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:259>) | حفظ قديم |
| booking / tariffAndQuotation | `rentalQuotationsValidityDays` | مدة صلاحية عروض الإيجار | number | [CommonDTO L236](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:236>) | حفظ قديم |
| booking / tariffAndQuotation | `tariffCardExplicitSelectionInBookingAgreement` | اختيار البطاقة التسعيرية في الاتفاقية | boolean | [CommonDTO L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:61>) | حفظ قديم |
| booking / tariffAndQuotation | `makeTariffCardMandatoryInAgreementAndBooking` | جعل بطاقة التعرفة إلزامية في العقد والحجز | boolean | [CommonDTO L260](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:260>) | حفظ قديم |
| booking / tariffAndQuotation | `allowTariffRateEditingOnBookingCreation` | السماح بتعديل سعر التعرفة عند إنشاء الحجز (عند وجود الصلاحية) | boolean | [CommonDTO L258](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:258>) | حفظ قديم |
| booking / webBooking | `webBookingApiKey` | مفتاح واجهة برمجة تطبيقات الحجز عبر الويب | string | [CommonDTO L53](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:53>) | حفظ قديم |
| booking / webBooking | `rateCardForWebBookingPlugin` | قائمة نوع الرسوم | number | [CommonDTO L54](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:54>) | حفظ قديم |
| booking / webBooking | `showGroupWithAvailableVehicle` | عرض المجموعات مع المركبات المتاحة | boolean | [CommonDTO L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:55>) | حفظ قديم |
| booking / webBooking | `googleApiKey` | مفتاح API Google | string | [CommonDTO L56](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:56>) | حفظ قديم |
| lease / leaseAgreement | `createLeaseAgreementByWizard` | إنشاء عقد تأجير عن طريق المعالج | boolean | [CommonDTO L171](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:171>) | حفظ قديم |
| lease / leaseAgreement | `doNotChangeAutoLeaseAgreementEndDateWhileChangingMonth` | عدم تغيير تاريخ نهاية عقد الإيجار التلقائي عند تغيير الشهر | boolean | [CommonDTO L252](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:252>) | حفظ قديم |
| lease / leaseInvoicing | `leaseInvoicesIndividualsRule` | قاعدة فواتير عقود الإيجار للأفراد | number | [CommonDTO L91](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:91>) | حفظ قديم |
| lease / leaseInvoicing | `leaseInvoicesIndividualsType` | نوع فواتير عقود الإيجار للأفراد | number | [CommonDTO L93](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:93>) | حفظ قديم |
| lease / leaseInvoicing | `leaseInvoicesCompaniesRule` | قاعدة فواتير عقود الإيجار للشركات | number | [CommonDTO L92](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:92>) | حفظ قديم |
| lease / leaseInvoicing | `leaseInvoicesCompaniesType` | نوع فواتير عقود الإيجار للشركات | number | [CommonDTO L94](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:94>) | حفظ قديم |
| lease / leaseInvoicing | `leaseExcessKmsInvoicingRule` | فوترة الإيجار: قاعدة فوترة الكيلومترات الزائدة | number | [CommonDTO L253](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:253>) | حفظ قديم |
| invoicing / invoiceGeneration | `generateDailyInvoiceForDailyAgreement` | إضافة إنشاء الفاتورة اليومية للإيجار اليومي | boolean | [CommonDTO L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:21>) | حفظ قديم |
| invoicing / invoiceGeneration | `generateDailyInvoiceForAnyPeriod` | إنشاء فاتورة يومية لأي فترة | boolean | [CommonDTO L120](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:120>) | حفظ قديم |
| invoicing / invoiceGeneration | `doNotGenerateInvoiceOnAgreementClosing` | عدم إنشاء فاتورة عند إغلاق العقد | boolean | [CommonDTO L118](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:118>) | حفظ قديم |
| invoicing / invoiceGeneration | `enableFutureInvoicing` | تفعيل الفوترة المستقبلية | boolean | [CommonDTO L135](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:135>) | حفظ قديم |
| invoicing / invoiceGeneration | `branchWiseInvoicing` | إصدار الفواتير على مستوى الفروع | boolean | [CommonDTO L194](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:194>) | حفظ قديم |
| invoicing / invoiceGeneration | `invoicingCutoffDate` | تاريخ إغلاق الفاتورة | Date | [CommonDTO L35](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:35>) | حفظ قديم |
| invoicing / invoiceGeneration | `invoiceDateAsGenerationDate` | تاريخ الفاتورة كتاريخ الإصدار | boolean | [CommonDTO L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:58>) | حفظ قديم |
| invoicing / invoiceGeneration | `invoiceDateAsGenerationDateForAllInvoices` | تاريخ الفاتورة كتاريخ الإصدار لجميع الفواتير | boolean | [CommonDTO L59](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:59>) | حفظ قديم |
| invoicing / invoiceGeneration | `showPoNoInInvoicingEngine` | عرض رقم أمر الشراء في محرك الفوترة | boolean | [CommonDTO L266](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:266>) | حفظ قديم |
| invoicing / invoiceGeneration | `showAgreementNotesInInvoiceDescription` | عرض ملاحظات العقد في وصف الفاتورة | boolean | [CommonDTO L267](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:267>) | حفظ قديم |
| invoicing / invoiceGeneration | `invoiceFuelChargesOnReplacement` | فوتر رسوم الوقود على سيارة الاستبدال | boolean | [CommonDTO L137](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:137>) | حفظ قديم |
| invoicing / invoiceMerging | `allowInvoiceMergingOnToDate` | إضافة إمكانية تطبيق الضريبة على رسوم التحصيلات والغرامة والشاحنات | boolean | [CommonDTO L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:23>) | حفظ قديم |
| invoicing / invoiceMerging | `allowInvoiceMergingWithoutToDate` | السماح بدمج الفواتير دون اعتبار تاريخ النهاية (الحالة المبكرة) | boolean | [CommonDTO L261](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:261>) | حفظ قديم |
| invoicing / invoiceMerging | `allowInvoiceMergingOnSameMonth` | السماح بدمج الفواتير في نفس الشهر | boolean | [CommonDTO L262](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:262>) | حفظ قديم |
| invoicing / invoiceMerging | `addRowInMergeInvoices` | إضافة سطر في الفواتير المدمجة | boolean | [CommonDTO L264](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:264>) | حفظ قديم |
| invoicing / invoiceMerging | `mergeInvoicesForAllBranches` | دمج الفواتير لجميع الفروع | boolean | [CommonDTO L265](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:265>) | حفظ قديم |
| invoicing / recurringInvoicing | `monthlyInvoicesIndividualsRule` | قاعدة الفواتير الشهرية للأفراد | number | [CommonDTO L87](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:87>) | حفظ قديم |
| invoicing / recurringInvoicing | `monthlyInvoicesIndividualsType` | نوع الفواتير الشهرية للأفراد | number | [CommonDTO L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:89>) | حفظ قديم |
| invoicing / recurringInvoicing | `monthlyInvoicesCompaniesRule` | قاعدة الفواتير الشهرية للشركات | number | [CommonDTO L88](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:88>) | حفظ قديم |
| invoicing / recurringInvoicing | `monthlyInvoicesCompaniesType` | نوع الفواتير الشهرية للشركات | number | [CommonDTO L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:90>) | حفظ قديم |
| invoicing / recurringInvoicing | `monthlyExcessKmsInvoicingRule` | الفوترة الشهرية: قاعدة فوترة الكيلومترات الزائدة | number | [CommonDTO L263](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:263>) | حفظ قديم |
| invoicing / recurringInvoicing | `enableCustomerWiseSettingForMonthlyInvoicing` | تفعيل إعدادات العميل للفواتير الشهرية | boolean | [CommonDTO L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:33>) | حفظ قديم |
| invoicing / recurringInvoicing | `defaultInvoicingRuleForWeeklyInvoicesIndividuals` | قاعدة الفوترة الافتراضية للفرد | number | [CommonDTO L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:31>) | حفظ قديم |
| invoicing / recurringInvoicing | `defaultInvoicingRuleForWeeklyInvoicesCompanies` | قاعدة الفوترة الافتراضية للشركات التي تصدر فواتير أسبوعية | number | [CommonDTO L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:32>) | حفظ قديم |
| invoicing / recurringInvoicing | `generateWeeklyInvoicesForWeeklyAgreementsIndividuals` | إضافة إنشاء الفاتورة الأسبوعية للإيجار الأسبوعي الفردي | boolean | [CommonDTO L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:29>) | حفظ قديم |
| invoicing / recurringInvoicing | `generateWeeklyInvoicesForWeeklyAgreementsCompanies` | إضافة إنشاء الفاتورة الأسبوعية للإيجار الأسبوعي الشركة | boolean | [CommonDTO L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:30>) | حفظ قديم |
| invoicing / recurringInvoicing | `useRentalInvoicingRuleForWeeklyInvoicesIndividuals` | استخدام قاعدة فواتير عقود الإيجار للأفراد | boolean | [CommonDTO L95](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:95>) | حفظ قديم |
| invoicing / recurringInvoicing | `useRentalInvoicingRuleForWeeklyInvoicesCompanies` | استخدام قاعدة فواتير عقود الإيجار للشركات | boolean | [CommonDTO L96](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:96>) | حفظ قديم |
| invoicing / advanceTax | `makeReceiptDepositOptionalInAdvanceTaxInvoice` | جعل عربون الإيصال اختياريًا في فاتورة الضريبة المقدمة | boolean | [CommonDTO L107](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:107>) | حفظ قديم |
| invoicing / advanceTax | `autoCalculateTaxInAdvanceTaxInvoice` | احتساب الضريبة تلقائيًا في فاتورة الضريبة المقدمة | boolean | [CommonDTO L270](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:270>) | حفظ قديم |
| invoicing / advanceTax | `showDescriptionForAtiAllocationInInvoice` | عرض الوصف لتوزيع ATI في الفاتورة | boolean | [CommonDTO L108](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:108>) | حفظ قديم |
| invoicing / advanceTax | `deleteAtiReversal` | حذف عكس فاتورة الضريبة المقدمة | boolean | [CommonDTO L271](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:271>) | حفظ قديم |
| invoicing / advanceTax | `generateAdvanceTaxInvoiceFromAdvanceTaxReceipt` | إنشاء فاتورة ضريبية مقدمة من إيصال الضريبة المقدمة | boolean | [CommonDTO L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:110>) | حفظ قديم |
| invoicing / advanceTax | `generateAdvanceAsAtrAndGenerateAtiBookingAgreement` | إنشاء الدفعة المقدمة كـ ATR وإنشاء ATI عند عقد الحجز | boolean | [CommonDTO L111](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:111>) | حفظ قديم |
| invoicing / advanceTax | `agreementStartDateAsAdvanceReceiptAndDepositDate` | اعتبار تاريخ بداية العقد كتاريخ استلام وإيداع مقدّم | boolean | [CommonDTO L211](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:211>) | حفظ قديم |
| invoicing / creditAndMisc | `createCreditNotesForRentalOnly` | إنشاء إشعارات دائنة للتأجير فقط | boolean | [CommonDTO L268](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:268>) | حفظ قديم |
| invoicing / creditAndMisc | `agreementNoInCreditAndDebitNote` | رقم العقد في الإشعار الدائن والمدين | boolean | [CommonDTO L269](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:269>) | حفظ قديم |
| invoicing / creditAndMisc | `selectChargesTypeInMiscInvoice` | اختيار نوع الرسوم في الفاتورة المتنوعة | boolean | [CommonDTO L174](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:174>) | حفظ قديم |
| invoicing / creditAndMisc | `allowZeroChargesInMisc` | السماح برسوم صفرية في الفواتير المتنوعة | boolean | [CommonDTO L189](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:189>) | حفظ قديم |
| invoicing / creditAndMisc | `allowQuantityAndRateColumnInMiscInvoice` | السماح بعمود الكمية والسعر في الفاتورة المتنوعة | boolean | [CommonDTO L223](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:223>) | حفظ قديم |
| payments / receiptAllocation | `ddaReceiptsPaymentMethods` | — | number[] | [CommonForm L238](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/common/common.component.ts:238>) | نموذج الواجهة |
| payments / receiptAllocation | `receiptOnScreenAllocationWithReceivables` | تخصيص الإيصالات على الشاشة مع التحصيلات | boolean | [CommonDTO L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:97>) | حفظ قديم |
| payments / receiptAllocation | `receiptOnScreenAllocationWithTypesOfCharges` | إيصال على الشاشة تخصيص مع أنواع الرسوم | boolean | [CommonDTO L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:34>) | حفظ قديم |
| payments / receiptAllocation | `agreementReceiptAllocateOnlyWithAgreementInvoices` | تخصيص إيصال العقد مع فواتير العقد فقط | boolean | [CommonDTO L121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:121>) | حفظ قديم |
| payments / receiptAllocation | `doNotAllowReceiptCreationWithoutAgreement` | لا يُسمح بإنشاء إيصال بدون اتفاقية | boolean | [CommonDTO L39](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:39>) | حفظ قديم |
| payments / receiptAllocation | `chargesTypeWiseAllocationBasedOnDueAmounts` | التخصيص حسب نوع الرسوم بناءً على المبالغ المستحقة | boolean | [CommonDTO L273](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:273>) | حفظ قديم |
| payments / receiptAllocation | `allowReceiptOnScreenAllocationPartially` | الإيصالات على الشاشة تخصيصًا جزئيًا | boolean | [CommonDTO L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:40>) | حفظ قديم |
| payments / receiptAllocation | `allowAutoAllocationOnReceipts` | السماح بالتخصيص التلقائي في سندات القبض | boolean | [CommonDTO L274](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:274>) | حفظ قديم |
| payments / receiptAllocation | `allowOverAllocationForCreditNotesReceipts` | السماح بتخصيص زائد لإشعارات وأذون الخصم | boolean | [CommonDTO L173](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:173>) | حفظ قديم |
| payments / receiptAllocation | `autoAdjustRoundingDifferencesInReceipts` | تسوية فروق التقريب تلقائيًا في سندات القبض | boolean | [CommonDTO L275](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:275>) | حفظ قديم |
| payments / receiptAllocation | `showAgreementInReceipt` | إظهار رقم/بيانات العقد في الإيصال | boolean | [CommonDTO L227](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:227>) | حفظ قديم |
| payments / receiptAllocation | `allowPaymentsBelowOne` | السماح بمدفوعات أقل من 1 | boolean | [CommonDTO L277](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:277>) | حفظ قديم |
| payments / receiptAllocation | `allowPartialRefund` | السماح باسترداد جزئي | boolean | [CommonDTO L127](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:127>) | حفظ قديم |
| payments / receiptAllocation | `useCustomerBranchForVouchers` | استخدام فرع العميل لفواتير الورق | boolean | [CommonDTO L42](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:42>) | حفظ قديم |
| payments / receiptAllocation | `staffFineReceipt` | سند قبض مخالفات الموظفين | boolean | [CommonDTO L281](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:281>) | حفظ قديم |
| payments / cardsAndDeposits | `makeCreditCardInfoRequiredInReceipt` | جعل معلومات بطاقة الائتمان مطلوبة في إيصال | boolean | [CommonDTO L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:71>) | حفظ قديم |
| payments / cardsAndDeposits | `creditCardLast4Digits` | آخر 4 أرقام من بطاقة الائتمان | boolean | [CommonDTO L158](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:158>) | حفظ قديم |
| payments / cardsAndDeposits | `fixedCreditCardCommissionInReceipt` | عمولة ثابتة لبطاقة الائتمان في سند القبض | boolean | [CommonDTO L278](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:278>) | حفظ قديم |
| payments / cardsAndDeposits | `addVatAmountForCreditCardCommissionInReceipt` | إضافة ضريبة القيمة المضافة على عمولة بطاقة الائتمان في سند القبض | boolean | [CommonDTO L279](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:279>) | حفظ قديم |
| payments / cardsAndDeposits | `autoCreditCardCommission` | عمولة بطاقة الائتمان التلقائية | boolean | [CommonDTO L280](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:280>) | حفظ قديم |
| payments / cardsAndDeposits | `showBankDetailForDebitCardInReceipt` | عرض بيانات البنك لبطاقة الخصم في سند القبض | boolean | [CommonDTO L276](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:276>) | حفظ قديم |
| payments / cardsAndDeposits | `addPaymentInCreditCardBankTransfer` | إضافة دفعة في تحويل بطاقة الائتمان/البنك | boolean | [CommonDTO L128](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:128>) | حفظ قديم |
| payments / cardsAndDeposits | `createCardTransactionsBankTransferByDateRange` | إنشاء تحويل بنكي لحركات البطاقات حسب فترة زمنية | boolean | [CommonDTO L283](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:283>) | حفظ قديم |
| payments / cardsAndDeposits | `showAllTypeOfPaymentsInCashDeposits` | إظهار جميع أنواع المدفوعات في الإيداعات النقدية | boolean | [CommonDTO L123](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:123>) | حفظ قديم |
| payments / cardsAndDeposits | `allowAutoAllocationOnCashDeposits` | السماح بالتخصيص التلقائي في الإيداعات النقدية | boolean | [CommonDTO L282](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:282>) | حفظ قديم |
| payments / cheques | `doNotShowUnapprovedPdc` | عدم إظهار شيكات مؤجلة غير معتمدة | boolean | [CommonDTO L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:114>) | حفظ قديم |
| payments / cheques | `allowPdcPrintingBeforeClearance` | السماح بطباعة شيكات مؤجلة قبل التحصيل | boolean | [CommonDTO L217](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:217>) | حفظ قديم |
| payments / cheques | `allowResubmitOnChequeReceivables` | السماح بإعادة التقديم في شيكات العملاء | boolean | [CommonDTO L116](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:116>) | حفظ قديم |
| payments / cheques | `enableCurrentPreviousDatedChequeDirectlyToBank` | تمكين تحويل الشيكات المؤرخة الحالية/السابقة مباشرة إلى البنك | boolean | [CommonDTO L140](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:140>) | حفظ قديم |
| payments / cheques | `enableCurrentPreviousDatedChequePayableDirectlyToBank` | تمكين الشيكات الحالية/السابقة المستحقة مباشرة للبنك | boolean | [CommonDTO L143](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:143>) | حفظ قديم |
| payments / cheques | `allowEditRvAfterChequeMature` | السماح بتعديل سند القبض بعد استحقاق الشيك | boolean | [CommonDTO L284](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:284>) | حفظ قديم |
| payments / cheques | `doNotAllowDuplicateChequeNumberInReceiptsAndPayments` | عدم السماح بتكرار رقم الشيك في الإيصالات والمدفوعات | boolean | [CommonDTO L214](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:214>) | حفظ قديم |
| payments / cheques | `allowDateSelectionOnPdcToCdcConversion` | السماح باختيار التاريخ عند تحويل الشيك المؤجل إلى حالي | boolean | [CommonDTO L285](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:285>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `allowSupplierPaymentOnScreenAllocationPartially` | الدفعات على الشاشة تخصيصًا جزئيًا | boolean | [CommonDTO L41](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:41>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `allowNonBankFinancingForAssetLoanBills` | السماح بالتمويل غير البنكي لفواتير قروض الأصول | boolean | [CommonDTO L286](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:286>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `multiSelectLoanEmiForPayments` | اختيار متعدد لأقساط القرض في المدفوعات | boolean | [CommonDTO L287](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:287>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `showLoanForGeneralBill` | عرض القرض في الفاتورة العامة | boolean | [CommonDTO L288](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:288>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `allowAssetLoanBillEdit` | السماح بتعديل فاتورة قرض الأصل | boolean | [CommonDTO L289](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:289>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `editEmiInterest` | تعديل فائدة الأقساط (EMI) | boolean | [CommonDTO L213](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:213>) | حفظ قديم |
| payments / supplierPaymentsAndLoans | `enterInterestAmountForAssetLoanPaymentPlan` | إدخال مبلغ الفائدة لخطة سداد قرض الأصل | boolean | [CommonDTO L290](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:290>) | حفظ قديم |
| purchasing / purchaseOrders | `createMultipleBillsOnPurchaseOrder` | إنشاء عدة فواتير على أمر الشراء | boolean | [CommonDTO L117](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:117>) | حفظ قديم |
| purchasing / purchaseOrders | `autoFetchUnitPriceInPoFromLastSupplierPurchaseBasedOnGrn` | جلب سعر الوحدة في أمر الشراء تلقائيًا من آخر شراء للمورد بناءً على إشعار الاستلام | boolean | [CommonDTO L124](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:124>) | حفظ قديم |
| purchasing / purchaseOrders | `purchaseAndSalesHistoryInPurchaseOrder` | عرض سجل المشتريات والمبيعات في أمر الشراء | boolean | [CommonDTO L125](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:125>) | حفظ قديم |
| purchasing / purchaseOrders | `grnAsFinancialVoucher` | اعتبار إشعار استلام البضاعة سندًا ماليًا | boolean | [CommonDTO L190](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:190>) | حفظ قديم |
| purchasing / purchaseOrders | `doNotAllowDiscountInPo` | عدم السماح بالخصم في أمر الشراء | boolean | [CommonDTO L215](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:215>) | حفظ قديم |
| purchasing / purchaseOrders | `isPoNoMandatoryForCompanyIn` | رقم أمر الشراء إلزامي لشركة | boolean | [CommonDTO L162](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:162>) | معلن |
| purchasing / purchaseOrders | `allowItemDetailsOnBarcode` | السماح بتفاصيل الصنف على الباركود | boolean | [CommonDTO L272](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:272>) | حفظ قديم |
| purchasing / purchaseOrders | `autoIssueOfItemsInJcFromGrn` | إصدار الأصناف في أمر العمل تلقائيًا من إشعار الاستلام | boolean | [CommonDTO L126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:126>) | حفظ قديم |
| purchasing / supplierBills | `autoApproveAllBillsExceptFineBills` | اعتماد جميع الفواتير تلقائيًا ما عدا فواتير الغرامات | boolean | [CommonDTO L122](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:122>) | حفظ قديم |
| purchasing / supplierBills | `importAndAttachPoInBill` | استيراد وإرفاق أمر الشراء في الفاتورة | boolean | [CommonDTO L185](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:185>) | حفظ قديم |
| purchasing / supplierBills | `generalBillQuantityPriceBasedOnPo` | كمية/سعر الفاتورة العامة بناءً على أمر الشراء | boolean | [CommonDTO L230](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:230>) | حفظ قديم |
| purchasing / supplierBills | `allowGeneralBillOnCustomer` | السماح بفاتورة عامة على العميل | boolean | [CommonDTO L216](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:216>) | حفظ قديم |
| purchasing / supplierBills | `setBillDateAsCurrentDate` | تعيين تاريخ الفاتورة كتاريخ اليوم | boolean | [CommonDTO L144](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:144>) | حفظ قديم |
| purchasing / supplierBills | `manuallyDateChangeInFineBillGeneration` | تغيير التاريخ يدويًا عند إنشاء فاتورة الغرامة | boolean | [CommonDTO L145](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:145>) | حفظ قديم |
| purchasing / supplierBills | `deleteFineBills` | حذف فواتير الغرامات | boolean | [CommonDTO L175](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:175>) | حفظ قديم |
| accounting / vouchers | `doNotAddDashInVoucherNo` | عدم إضافة شرطة في رقم السند | boolean | [CommonDTO L119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:119>) | حفظ قديم |
| accounting / vouchers | `allowPrintingOfVoidedVouchers` | السماح بطباعة السندات الملغاة | boolean | [CommonDTO L138](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:138>) | حفظ قديم |
| accounting / vouchers | `enableVoucherPrintingAfterApproval` | تفعيل طباعة السند بعد الاعتماد | boolean | [CommonDTO L169](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:169>) | حفظ قديم |
| accounting / vouchers | `autoAssignBranchFromVehicleInVoucherLines` | تعيين الفرع تلقائيًا من المركبة في سطور السند | boolean | [CommonDTO L293](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:293>) | حفظ قديم |
| accounting / vouchers | `attachAssetBranchWithVoucherLines` | ربط فرع الأصل بسطور السند | boolean | [CommonDTO L294](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:294>) | حفظ قديم |
| accounting / vouchers | `customizeRevenueLinkingForContactGroups` | تخصيص ربط الإيراد لمجموعات جهات الاتصال | boolean | [CommonDTO L155](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:155>) | حفظ قديم |
| accounting / vouchers | `allowAllContactGroupsInJvImportVoucherLines` | السماح بجميع مجموعات جهات الاتصال في سطور استيراد القيود | boolean | [CommonDTO L295](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:295>) | حفظ قديم |
| accounting / periodClosing | `requireFiscalYearForFinancialEntries` | إلزام السنة المالية للقيود المالية | boolean | [CommonDTO L291](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:291>) | حفظ قديم |
| accounting / periodClosing | `ignoreDebitCreditEquivalenceWhileClosingMonth` | تجاهل تساوي المدين والدائن عند إقفال الشهر | boolean | [CommonDTO L292](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:292>) | حفظ قديم |
| accounting / periodClosing | `dontCheckDepreciationAndAmortizationInFiscalMonthClosing` | لا يُتحقق من التكاليف والتكاليف في نهاية الشهر | boolean | [CommonDTO L60](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:60>) | حفظ قديم |
| reports / statements | `showAllDueVouchersStatementOfAccounts` | عرض جميع السندات المستحقة في كشف الحساب | boolean | [CommonDTO L180](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:180>) | حفظ قديم |
| reports / statements | `showAllocationsInStatementOfAccount` | عرض التخصيصات في كشف الحساب | boolean | [CommonDTO L181](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:181>) | حفظ قديم |
| reports / statements | `showAllocationsInCreditNote` | عرض التخصيصات في إشعار الخصم | boolean | [CommonDTO L182](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:182>) | حفظ قديم |
| reports / statements | `getSoaOfCurrentBranchCustomersOnly` | إظهار كشف الحساب لعملاء الفرع الحالي فقط | boolean | [CommonDTO L191](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:191>) | حفظ قديم |
| reports / statements | `showBookingReferenceNoInStatementOfAccountAndReceiptAllocation` | إظهار رقم مرجع الحجز في كشف الحساب وتخصيص الإيصالات | boolean | [CommonDTO L198](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:198>) | حفظ قديم |
| reports / statements | `showVoucherDetailedDescriptionInSoa` | إظهار وصف السند التفصيلي في كشف الحساب | boolean | [CommonDTO L199](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:199>) | حفظ قديم |
| reports / statements | `showVoucherDescriptionInSupplierOutstandingSoa` | إظهار وصف السند في كشف حساب الموردين غير المسدّد | boolean | [CommonDTO L200](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:200>) | حفظ قديم |
| reports / statements | `showPlateNoForWorkshopInvoiceInSoa` | إظهار رقم اللوحة في فاتورة الورشة داخل كشف الحساب | boolean | [CommonDTO L201](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:201>) | حفظ قديم |
| reports / statements | `showDescriptionForLimousineInvoiceInSoa` | إظهار الوصف في فاتورة الليموزين داخل كشف الحساب | boolean | [CommonDTO L202](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:202>) | حفظ قديم |
| reports / statements | `showFirstVehicleInBillSoa` | إظهار أول مركبة في كشف حساب الفاتورة | boolean | [CommonDTO L205](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:205>) | حفظ قديم |
| reports / statements | `showUnallocatedAmountInReceivableAgeAnalysis` | إظهار المبالغ غير المخصصة في تقرير أعمار الذمم المدينة | boolean | [CommonDTO L206](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:206>) | حفظ قديم |
| reports / statements | `showFineInvoiceDetailInCustomerSoa` | إظهار تفاصيل فاتورة الغرامات في كشف حساب العميل | boolean | [CommonDTO L226](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:226>) | حفظ قديم |
| reports / statements | `showAgreementNoInSoaFromVouchers` | عرض رقم العقد في كشف الحساب من السندات | boolean | [CommonDTO L298](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:298>) | حفظ قديم |
| reports / statements | `showOnlyDueVouchersBasedOnCreditPeriod` | إظهار السندات المستحقة فقط بناءً على فترة الائتمان | boolean | [CommonDTO L229](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:229>) | حفظ قديم |
| reports / statements | `doNotShowAgreementNoInSOAEmail` | إخفاء رقم الاتفاقية في بريد الإلكتروني | boolean | [CommonDTO L45](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:45>) | حفظ قديم |
| reports / operationalReports | `detailedUtilizationReportTime` | وقت اليوم لإنشاء تقرير الاستغلال التفصيلي | string | [CommonDTO L70](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:70>) | حفظ قديم |
| reports / operationalReports | `dueForSaleKMsThreshold` | — | number | [CommonDTO L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:67>) | قراءة قديمة |
| reports / operationalReports | `dueForSalePeriodYears` | الحد الادنى للمسافة | number | [CommonDTO L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:68>) | قراءة قديمة |
| reports / operationalReports | `includeBuyBack` | تضمين إعادة الشراء | boolean | [CommonDTO L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:69>) | قراءة قديمة |
| reports / operationalReports | `vehicleProfitLossExcludedAccounts` | أكواد الحسابات المستبعدة من أرباح وخسائر المركبات | string[] | [CommonDTO L46](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:46>) | قراءة قديمة |
| reports / operationalReports | `estimatedRevenueReportsGenerateBasedOnActualClosingCharges` | تقارير الإيراد التقديرية (تُولد بناءً على رسوم الإغلاق الفعلية) | boolean | [CommonDTO L139](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:139>) | حفظ قديم |
| reports / operationalReports | `includeFuelChargesInRevenueAnalysisReport` | تضمين رسوم الوقود في تقرير تحليل الإيرادات | boolean | [CommonDTO L153](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:153>) | حفظ قديم |
| reports / operationalReports | `excludeAssetDisposalFromReports` | استبعاد التخلص من الأصول من التقارير | boolean | [CommonDTO L299](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:299>) | حفظ قديم |
| reports / operationalReports | `showBranchColumnInTaxReturnReport` | عرض عمود الفرع في تقرير الإقرار الضريبي | boolean | [CommonDTO L300](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:300>) | حفظ قديم |
| reports / operationalReports | `showBillNoFromPaymentVoucherLineInTaxReturnReport` | عرض رقم الفاتورة من سطر سند الدفع في تقرير الإقرار الضريبي | boolean | [CommonDTO L301](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:301>) | حفظ قديم |
| reports / operationalReports | `hideSpecificColumnsInTripReportGlobalWings` | إخفاء أعمدة محددة في تقرير الرحلات (Global Wings) | boolean | [CommonDTO L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:105>) | حفظ قديم |
| reports / operationalReports | `getCloseAgreementsForDriverTimeSheet` | الإتفاقيات المغلقة لجدول زمني السائق | boolean | [CommonDTO L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:72>) | قراءة قديمة |
| reports / dashboard | `showBookedVehiclesInDashboard` | عرض المركبات المحجوزة في لوحة المتابعة | boolean | [CommonDTO L164](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:164>) | حفظ قديم |
| reports / dashboard | `applyPermissionOnDashboardWidgets` | تطبيق الصلاحيات على عناصر لوحة التحكم | boolean | [CommonDTO L296](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:296>) | حفظ قديم |
| reports / dashboard | `showLimoVehiclesInDashboard` | عرض مركبات الليموزين في لوحة المتابعة | boolean | [CommonDTO L165](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:165>) | حفظ قديم |
| reports / dashboard | `showReplacementTodayVehiclesInDashboard` | عرض مركبات الاستبدال الخاصة باليوم في لوحة المتابعة | boolean | [CommonDTO L166](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:166>) | حفظ قديم |
| reports / dashboard | `showLimitedFieldsForAgreementViewInAgreementDashboard` | عرض حقول محدودة لعرض العقد في لوحة العقود | boolean | [CommonDTO L167](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:167>) | حفظ قديم |
| reports / printAndExport | `showLogoInAppReportPrint` | عرض الشعار في طباعة تقارير التطبيق | boolean | [CommonDTO L187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:187>) | حفظ قديم |
| reports / printAndExport | `commercialRegistrationNumberInInvoiceReceiptPrint` | رقم السجل التجاري في طباعة الفاتورة/سند القبض | boolean | [CommonDTO L297](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:297>) | حفظ قديم |
| reports / printAndExport | `showTaxColumnInTollPrint` | عرض عمود الضريبة في طباعة الرسوم المرورية | boolean | [CommonDTO L303](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:303>) | حفظ قديم |
| reports / printAndExport | `showFineLogDetailInExportToExcel` | عرض تفاصيل سجل المخالفات عند التصدير إلى Excel | boolean | [CommonDTO L302](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:302>) | حفظ قديم |
| reports / printAndExport | `allowGatePassPrintWithoutReceipt` | السماح بطباعة تصريح البوابة بدون إيصال | boolean | [CommonDTO L188](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:188>) | حفظ قديم |
| customers / customers | `salesPersonDesignation` | تعيين مسؤول المبيعات | number | [CommonDTO L235](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:235>) | حفظ قديم |
| customers / customers | `selectCustomerFromList` | اختيار العميل من القائمة | boolean | [CommonDTO L50](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:50>) | حفظ قديم |
| customers / customers | `dontAllowToSaveCustomerWithExpiryDocument` | عدم السماح بحفظ العميل إذا كانت المستندات منتهية | boolean | [CommonDTO L146](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:146>) | حفظ قديم |
| customers / customers | `allowOnlyNumericNumberInMobilePhoneOnCustomer` | السماح بالأرقام فقط في رقم جوال العميل | boolean | [CommonDTO L209](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:209>) | حفظ قديم |
| customers / customers | `allowDuplicateCustomerNameWhileCreatingNewCustomer` | السماح بتكرار اسم العميل عند إنشاء عميل جديد | boolean | [CommonDTO L222](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:222>) | حفظ قديم |
| customers / contactsBranchesBroker | `autoSplitChargesForBroker` | تقسيم الرسوم تلقائيًا للوسيط | string[] | [CommonDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:16>) | حفظ قديم |
| customers / contactsBranchesBroker | `showOnlyStaffForUserContact` | إظهار الموظفين فقط في جهات اتصال المستخدم | boolean | [CommonDTO L207](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:207>) | حفظ قديم |
| customers / contactsBranchesBroker | `showAdvancePhoneNumberInputInContacts` | إظهار حقل رقم هاتف متقدّم في جهات الاتصال | boolean | [CommonDTO L208](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:208>) | حفظ قديم |
| customers / contactsBranchesBroker | `stateFieldMandatoryInBranch` | حقل الإمارة/الولاية إلزامي في الفرع | boolean | [CommonDTO L304](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:304>) | حفظ قديم |
| fleet / vehicleMaster | `warrantyType` | نوع الضمان | string &#124; null | [CommonDTO L307](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:307>) | حفظ قديم |
| fleet / vehicleMaster | `separateMakeAndModelInFleet` | فصل الماركة والموديل في الأسطول | boolean | [CommonDTO L210](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:210>) | حفظ قديم |
| fleet / vehicleMaster | `replacementOfMakeAndModelInGridForVehicles` | استبدال الماركة والموديل في شبكة المركبات | boolean | [CommonDTO L218](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:218>) | حفظ قديم |
| fleet / vehicleMaster | `vehicleSearchByChassisNoBesidesPlateNo` | البحث عن المركبة برقم الشاسيه بالإضافة إلى رقم اللوحة | boolean | [CommonDTO L163](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:163>) | حفظ قديم |
| fleet / vehicleMaster | `dontAllowChassisNoDuplicationInVehicle` | منع تكرار رقم الشاسيه في المركبات (النشطة والمخرجة من الأسطول) | boolean | [CommonDTO L305](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:305>) | حفظ قديم |
| fleet / vehicleMaster | `showExpiryDetailsForWarrantyOfVehicles` | إظهار تفاصيل انتهاء ضمان المركبات | boolean | [CommonDTO L232](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:232>) | حفظ قديم |
| fleet / vehicleMaster | `showMortgageInVehicle` | عرض الرهن في المركبة | boolean | [CommonDTO L306](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:306>) | حفظ قديم |
| fleet / vehicleMaster | `mergeEnglishAndArabicDescriptionAndLocationInDownloadingTamm` | دمج الوصف والموقع باللغتين العربية والإنجليزية عند تنزيل ملف تم | boolean | [CommonDTO L99](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:99>) | حفظ قديم |
| fleet / vehicleMaster | `linkCrsVehicleWithWorkshopVehicleOnChassisNo` | ربط مركبة نظام CRS بمركبة الورشة باستخدام رقم الشاسيه | boolean | [CommonDTO L98](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:98>) | حفظ قديم |
| fleet / vehicleMaster | `doNotIncludeReplacementVehicles` | عدم تضمين مركبات الاستبدال | boolean | [CommonDTO L161](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:161>) | حفظ قديم |
| fleet / vehicleAlerts | `mileageUpdateAlertAfterMonths` | الاشعارات بعد أشهر | number | [CommonDTO L57](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:57>) | قراءة قديمة |
| fleet / vehicleAlerts | `serviceAlertsPriorKms` | الاشعارات قبل الكيلومترات | number | [CommonDTO L51](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:51>) | قراءة قديمة |
| fleet / vehicleAlerts | `serviceAlertsPriorDays` | الاشعارات قبل الأيام | number | [CommonDTO L52](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:52>) | قراءة قديمة |
| fleet / vehicleAlerts | `alertsForExternalVehicle` | تنبيهات للمركبات الخارجية | boolean | [CommonDTO L156](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:156>) | حفظ قديم |
| fleet / vehicleAlerts | `alertsForMortgageVehicle` | تنبيهات للمركبات المرهونة | boolean | [CommonDTO L157](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:157>) | حفظ قديم |
| fleet / vehicleAlerts | `vehicleRegistrationExpiryAndServiceDuePopupOnAgreementMovementsSaving` | إظهار رسالة عند حفظ العقد/الحركة عند قرب انتهاء تسجيل المركبة أو موعد الصيانة | boolean | [CommonDTO L147](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:147>) | حفظ قديم |
| fleet / movements | `custodyMovementDueAmountLimit` | قيمة الحد الادنى للحركة | number | [CommonDTO L47](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:47>) | حفظ قديم |
| fleet / movements | `enableLocationDetailsInMovements` | تفعيل تفاصيل الموقع في الحركات | boolean | [CommonDTO L136](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:136>) | حفظ قديم |
| fleet / movements | `selectToBranchInNrtMovement` | اختيار الفرع في حركة NRT | boolean | [CommonDTO L224](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:224>) | حفظ قديم |
| fleet / movements | `showCustomFieldForCheckOutAndCheckInMovement` | إظهار الحقل المخصص في حركة الخروج والدخول | boolean | [CommonDTO L219](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:219>) | حفظ قديم |
| fleet / movements | `showCustomField3InMovement` | إظهار الحقل المخصص 3 في الحركة | boolean | [CommonDTO L220](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:220>) | حفظ قديم |
| fleet / movements | `showDriverMinutesInMovements` | عرض دقائق السائق في الحركات | boolean | [CommonDTO L254](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:254>) | حفظ قديم |
| fleet / movements | `showMileageInFuelInWithoutVehicleChange` | عرض عداد ووقود الدخول دون تغيير المركبة | boolean | [CommonDTO L256](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:256>) | حفظ قديم |
| fleet / movements | `allowMovementsForSaleVehicle` | السماح بالحركات للمركبة المعروضة للبيع | boolean | [CommonDTO L233](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:233>) | حفظ قديم |
| assets / valuation | `profitMarginPercentageOnAssetCostPrice` | الربح المئوي على سعر حساب الأصول | number | [CommonDTO L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:66>) | حفظ قديم |
| assets / valuation | `estimateOrSetAssetSalePrice` | تقدير أو تحديد سعر بيع الأصول | boolean | [CommonDTO L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:64>) | حفظ قديم |
| assets / valuation | `decliningDepreciationOnAssetLifeBookValue` | تقليل التكاليف على قيمة حساب الأصول | boolean | [CommonDTO L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:65>) | حفظ قديم |
| assets / valuation | `depreciationTillOfSaleDateInsteadOfDisposalDate` | احتساب الإهلاك حتى تاريخ البيع بدلًا من تاريخ التخلص من الأصل | boolean | [CommonDTO L148](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:148>) | حفظ قديم |
| assets / valuation | `doNotAllowAssetCreationIfVehicleDoesNotExist` | عدم السماح بإنشاء أصل إذا كانت المركبة غير موجودة | boolean | [CommonDTO L183](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:183>) | حفظ قديم |
| assets / disposalAndLoss | `assetDisposalPostingOption` | — | number | [CommonDTO L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:63>) | حفظ قديم |
| assets / disposalAndLoss | `taxInclusiveCalculationOnAssetDisposal` | احتساب شامل الضريبة عند التخلص من الأصل | boolean | [CommonDTO L308](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:308>) | حفظ قديم |
| assets / disposalAndLoss | `pendingDepreciationEditableOnAssetDisposal` | إمكانية تعديل الإهلاك المعلق عند التخلص من الأصل | boolean | [CommonDTO L309](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:309>) | حفظ قديم |
| assets / disposalAndLoss | `allowAssetSaleInvoiceCreationDateAsAssetDisposalDate` | اعتبار تاريخ إنشاء فاتورة بيع الأصل هو تاريخ التخلص من الأصل | boolean | [CommonDTO L115](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:115>) | حفظ قديم |
| assets / disposalAndLoss | `preventAssetDisposalForHiredVehicles` | منع التخلص من الأصل للمركبات المؤجرة | boolean | [CommonDTO L310](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:310>) | حفظ قديم |
| assets / disposalAndLoss | `enableTotalLossInAssets` | تمكين حالة الخسارة الكلية للأصول | boolean | [CommonDTO L106](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:106>) | حفظ قديم |
| assets / disposalAndLoss | `claimChargesInTotalLoss` | احتساب الرسوم ضمن حالة الخسارة الكلية | boolean | [CommonDTO L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:112>) | حفظ قديم |
| assets / disposalAndLoss | `addDamageChargesAndInvoiceableCheckboxOnAccidentModule` | إضافة رسوم الأضرار وخيار قابل للفوترة في وحدة الحوادث | boolean | [CommonDTO L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:109>) | حفظ قديم |
| assets / amortization | `calculateAmortizationForLastPeriodInsteadOfPassingPendingAmount` | احتساب الإهلاك للفترة الأخيرة بدلًا من تمرير الرصيد المعلّق | boolean | [CommonDTO L196](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:196>) | حفظ قديم |
| assets / amortization | `doNotClubPreviousMonthsIfAlreadyAmortized` | عدم دمج الأشهر السابقة إذا تم إطفاؤها | boolean | [CommonDTO L311](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:311>) | حفظ قديم |
| assets / amortization | `attachVehicleWithAccountToDebitInCustomAmortizationPlan` | ربط المركبة بحساب المدين في خطة الإطفاء المخصصة | boolean | [CommonDTO L312](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:312>) | حفظ قديم |
| assets / amortization | `attachVehicleWithAccountToCreditInCustomAmortizationPlan` | ربط المركبة بحساب الدائن في خطة الإطفاء المخصصة | boolean | [CommonDTO L313](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:313>) | حفظ قديم |
| assets / amortization | `markCustomAmortizationVoucherAsNonFinancial` | اعتبار سند الإطفاء المخصص غير مالي | boolean | [CommonDTO L314](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:314>) | حفظ قديم |
| assets / amortization | `postAmortizationByPlanDateInCustomVoucher` | ترحيل الإطفاء حسب تاريخ الخطة في السند المخصص | boolean | [CommonDTO L315](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:315>) | حفظ قديم |
| workshop / workshop | `poMandatoryForWorkshopMovement` | أمر الشراء إلزامي لحركة الورشة | boolean | [CommonDTO L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:133>) | حفظ قديم |
| workshop / workshop | `notesMandatoryForWorkshopMovement` | الملاحظات إلزامية لحركة الورشة | boolean | [CommonDTO L134](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:134>) | حفظ قديم |
| workshop / workshop | `allowWorkshopMovementForExternalVehicleInCrs` | السماح بحركة الورشة للمركبة الخارجية في النظام | boolean | [CommonDTO L176](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:176>) | حفظ قديم |
| workshop / workshop | `dontAllowWorkshopMovementWhenAlreadyVehicleStatusIsWorkshop` | عدم السماح بحركة الورشة إذا كانت حالة المركبة بالفعل ورشة | boolean | [CommonDTO L177](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:177>) | حفظ قديم |
| workshop / workshop | `showAllWorkshopMovementsInServiceLog` | إظهار جميع حركات الورشة في سجل الخدمة | boolean | [CommonDTO L225](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:225>) | قراءة قديمة |
| workshop / workshop | `allowWorkshopPo` | السماح بأمر شراء الورشة | boolean | [CommonDTO L255](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:255>) | حفظ قديم |
| workshop / workshop | `doNotGenerateJobClosingInvoiceForInternalCustomer` | عدم إنشاء فاتورة إقفال مهمة للعميل الداخلي | boolean | [CommonDTO L197](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:197>) | حفظ قديم |
| workshop / workshop | `showLastJobDetailOnJobPrint` | عرض آخر تفاصيل العمل في طباعة المهمة | boolean | [CommonDTO L184](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:184>) | حفظ قديم |
| workshop / workshop | `dontAllowPrintForUnApprovedJobEstimation` | عدم السماح بالطباعة لتقديرات الأعمال غير المعتمدة | boolean | [CommonDTO L186](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:186>) | حفظ قديم |
| workshop / fuelTollsFines | `currentFuelPrice` | سعر الوقود الحالي | number | [CommonDTO L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:76>) | حفظ قديم |
| workshop / fuelTollsFines | `percentageFuelSurchargeInvoice` | فاتورة نسبة رسوم الوقود الإضافية | number | [CommonDTO L75](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:75>) | حفظ قديم |
| workshop / fuelTollsFines | `fuelSurchargeInvoiceClubWithFuelInvoice` | تجميع فاتورة رسوم الوقود الإضافية مع فاتورة الوقود | boolean | [CommonDTO L73](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:73>) | حفظ قديم |
| workshop / fuelTollsFines | `fuelAverageUsingPettyCashPayment` | متوسط تكلفة الوقود باستخدام دفعات صندوق النثرية | boolean | [CommonDTO L74](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:74>) | حفظ قديم |
| workshop / fuelTollsFines | `disableTollsAndFinesDownloading` | إيقاف تنزيل رسوم الطرق والغرامات | boolean | [CommonDTO L178](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/common.ts:178>) | حفظ قديم |

<a id="keys-profile"></a>

## الهوية والطباعة · profile

[profile](SETTINGS_MASTER_MATRIX.md#set-profile) · 2 سجلًا · [مرجع](../PROFILE_SETTINGS_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| ProfileDTO | `letterHeadPath` | — | string &#124; null | [ProfileDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/profile.ts:3>) | معلن |
| ProfileDTO | `logoPath` | — | string &#124; null | [ProfileDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/profile.ts:4>) | معلن |

<a id="keys-documentnumber"></a>

## ترقيم المستندات · documentNumber

[documentNumber](SETTINGS_MASTER_MATRIX.md#set-documentnumber) · 183 سجلًا · [مرجع](../DOCUMENT_NUMBER_SETTINGS_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| DocumentNumberDTO | `agreementNoIsManual` | — | boolean | [DocumentNumberDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:5>) | معلن |
| DocumentNumberDTO | `agreementNoIncludeSaleOriginCode` | — | boolean | [DocumentNumberDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:6>) | معلن |
| DocumentNumberDTO | `agreementNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:7>) | معلن |
| DocumentNumberDTO | `agreementNoIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:8>) | معلن |
| DocumentNumberDTO | `agreementNoIncludeAgreementTypeCode` | — | boolean | [DocumentNumberDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:9>) | معلن |
| DocumentNumberDTO | `agreementNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:10>) | معلن |
| DocumentNumberDTO | `agreementNoNumericPartLength` | طول الجزء الرقمي في رقم العقد | number | [DocumentNumberDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:11>) | معلن |
| DocumentNumberDTO | `agreementNoExcludeBranchPrefixForLease` | إزالة رمز الفرع في رقم العقد | boolean | [DocumentNumberDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:12>) | معلن |
| DocumentNumberDTO | `agreementTypeHourlyCode` | كود الساعة | string | [DocumentNumberDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:13>) | معلن |
| DocumentNumberDTO | `agreementTypeDailyCode` | كود اليومي | string | [DocumentNumberDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:14>) | معلن |
| DocumentNumberDTO | `agreementTypeWeeklyCode` | كود الأسبوعي | string | [DocumentNumberDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:15>) | معلن |
| DocumentNumberDTO | `agreementTypeMonthlyCode` | كود الشهري | string | [DocumentNumberDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:16>) | معلن |
| DocumentNumberDTO | `salesAgreementIncludeBranchCode` | — | boolean | [DocumentNumberDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:17>) | معلن |
| DocumentNumberDTO | `salesAgreementIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:18>) | معلن |
| DocumentNumberDTO | `salesAgreementCodePrefix` | رقم الاتفاقية | string | [DocumentNumberDTO L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:19>) | معلن |
| DocumentNumberDTO | `salesAgreementIncludeYear` | — | boolean | [DocumentNumberDTO L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:20>) | معلن |
| DocumentNumberDTO | `salesAgreementIncludeMonth` | — | boolean | [DocumentNumberDTO L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:21>) | معلن |
| DocumentNumberDTO | `salesQuotationIncludeBranchCode` | — | boolean | [DocumentNumberDTO L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:22>) | معلن |
| DocumentNumberDTO | `salesQuotationIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:23>) | معلن |
| DocumentNumberDTO | `salesQuotationCodePrefix` | رمز العرض | string | [DocumentNumberDTO L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:24>) | معلن |
| DocumentNumberDTO | `salesQuotationIncludeYear` | — | boolean | [DocumentNumberDTO L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:25>) | معلن |
| DocumentNumberDTO | `salesQuotationIncludeMonth` | — | boolean | [DocumentNumberDTO L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:26>) | معلن |
| DocumentNumberDTO | `rentalQuotationIncludeBranchCode` | — | boolean | [DocumentNumberDTO L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:27>) | معلن |
| DocumentNumberDTO | `rentalQuotationCodePrefix` | رمز العرض | string | [DocumentNumberDTO L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:28>) | معلن |
| DocumentNumberDTO | `rentalQuotationIncludeYear` | — | boolean | [DocumentNumberDTO L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:29>) | معلن |
| DocumentNumberDTO | `rentalQuotationIncludeMonth` | — | boolean | [DocumentNumberDTO L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:30>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationIncludeBranchCode` | — | boolean | [DocumentNumberDTO L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:31>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:32>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationNumericPartLength` | طول الجزء الرقمي في رمز عرض أسعار تأجير المعدات | number | [DocumentNumberDTO L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:33>) | معلن |
| DocumentNumberDTO | `leaseQuotationIncludeBranchCode` | — | boolean | [DocumentNumberDTO L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:34>) | معلن |
| DocumentNumberDTO | `leaseQuotationIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L35](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:35>) | معلن |
| DocumentNumberDTO | `equipmentRentalMasterAgreementPrefix` | رمز الاتفاقية | string | [DocumentNumberDTO L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:36>) | معلن |
| DocumentNumberDTO | `equipmentRentalMasterAgreementUseYearMonth` | — | boolean | [DocumentNumberDTO L37](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:37>) | معلن |
| DocumentNumberDTO | `leaseMasterAgreementPrefix` | رمز الاتفاقية | string | [DocumentNumberDTO L38](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:38>) | معلن |
| DocumentNumberDTO | `leaseMasterAgreementIncludeYearMonth` | — | boolean | [DocumentNumberDTO L39](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:39>) | معلن |
| DocumentNumberDTO | `leaseMasterAgreementNumericPartLength` | طول الجزء الرقمي في رقم الاتفاقية | number | [DocumentNumberDTO L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:40>) | معلن |
| DocumentNumberDTO | `rentalMasterAgreementPrefix` | رمز الاتفاقية | string | [DocumentNumberDTO L41](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:41>) | معلن |
| DocumentNumberDTO | `rentalMasterAgreementIncludeYear` | — | boolean | [DocumentNumberDTO L42](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:42>) | معلن |
| DocumentNumberDTO | `rentalMasterAgreementIncludeMonth` | — | boolean | [DocumentNumberDTO L43](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:43>) | معلن |
| DocumentNumberDTO | `rentalMasterAgreementNumericPartLength` | طول الجزء الرقمي في رقم الاتفاقية | number | [DocumentNumberDTO L44](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:44>) | معلن |
| DocumentNumberDTO | `deliveryNoPrefix` | رمز الشحن | string | [DocumentNumberDTO L45](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:45>) | معلن |
| DocumentNumberDTO | `deliveryNoIncludeMasterAgreementNo` | إضافة رقم الاتفاقية في رقم الشحن | boolean | [DocumentNumberDTO L46](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:46>) | معلن |
| DocumentNumberDTO | `deliveryNoNumericPartLength` | طول الجزء الرقمي في رقم الشحن | number | [DocumentNumberDTO L47](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:47>) | معلن |
| DocumentNumberDTO | `bookingNoIncludeSaleOriginCode` | — | boolean | [DocumentNumberDTO L48](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:48>) | معلن |
| DocumentNumberDTO | `bookingNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L49](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:49>) | معلن |
| DocumentNumberDTO | `bookingNoIncludeBookingTypeCode` | — | boolean | [DocumentNumberDTO L50](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:50>) | معلن |
| DocumentNumberDTO | `bookingNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L51](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:51>) | معلن |
| DocumentNumberDTO | `bookingTypeDailyCode` | كود اليومي | string | [DocumentNumberDTO L52](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:52>) | معلن |
| DocumentNumberDTO | `bookingTypeWeeklyCode` | كود الأسبوعي | string | [DocumentNumberDTO L53](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:53>) | معلن |
| DocumentNumberDTO | `bookingTypeMonthlyCode` | كود الشهري | string | [DocumentNumberDTO L54](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:54>) | معلن |
| DocumentNumberDTO | `invoiceNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:55>) | معلن |
| DocumentNumberDTO | `invoiceNoIncludeInvoiceTypeCode` | إضافة رمز نوع الفاتورة في رقم الفاتورة | boolean | [DocumentNumberDTO L56](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:56>) | معلن |
| DocumentNumberDTO | `invoiceNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L57](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:57>) | معلن |
| DocumentNumberDTO | `invoiceNoNumericPartLength` | طول الجزء الرقمي في رقم الفاتورة | number | [DocumentNumberDTO L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:58>) | معلن |
| DocumentNumberDTO | `settingsDocumentNumberInvoiceTypes` | — | DocumentNumberInvoiceTypeDTO[] | [DocumentNumberDTO L59](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:59>) | معلن |
| DocumentNumberDTO | `creditNoteNoIsManual` | رقم ملاحظة الائتمان | boolean | [DocumentNumberDTO L60](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:60>) | معلن |
| DocumentNumberDTO | `creditNoteNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:61>) | معلن |
| DocumentNumberDTO | `creditNoteNoIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:62>) | معلن |
| DocumentNumberDTO | `creditNoteNoVoucherTypePrefix` | رمز ملاحظة الائتمان | string | [DocumentNumberDTO L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:63>) | معلن |
| DocumentNumberDTO | `creditNoteNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:64>) | معلن |
| DocumentNumberDTO | `creditNoteNoNumericPartLength` | — | number | [DocumentNumberDTO L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:65>) | معلن |
| DocumentNumberDTO | `debitNoteNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:66>) | معلن |
| DocumentNumberDTO | `debitNoteNoVoucherTypePrefix` | رمز ملاحظة الائتمان | string | [DocumentNumberDTO L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:67>) | معلن |
| DocumentNumberDTO | `debitNoteNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:68>) | معلن |
| DocumentNumberDTO | `debitNoteNoNumericPartLength` | — | number | [DocumentNumberDTO L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:69>) | معلن |
| DocumentNumberDTO | `receiptNoIsManual` | رقم الإيصال يدوي؟ | boolean | [DocumentNumberDTO L70](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:70>) | معلن |
| DocumentNumberDTO | `receiptNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:71>) | معلن |
| DocumentNumberDTO | `receiptNoVoucherTypePrefix` | رمز الإيصال | string | [DocumentNumberDTO L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:72>) | معلن |
| DocumentNumberDTO | `billNoIsManual` | رقم الفاتورة يدوي؟ | boolean | [DocumentNumberDTO L73](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:73>) | معلن |
| DocumentNumberDTO | `billNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L74](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:74>) | معلن |
| DocumentNumberDTO | `billNoVoucherTypePrefix` | رمز الفاتورة | string | [DocumentNumberDTO L75](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:75>) | معلن |
| DocumentNumberDTO | `billNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:76>) | معلن |
| DocumentNumberDTO | `billNoNumericPartLength` | — | number | [DocumentNumberDTO L77](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:77>) | معلن |
| DocumentNumberDTO | `purchaseOrderNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L78](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:78>) | معلن |
| DocumentNumberDTO | `purchaseOrderNoVoucherTypePrefix` | رمز طلب الشراء | string | [DocumentNumberDTO L79](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:79>) | معلن |
| DocumentNumberDTO | `purchaseOrderNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L80](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:80>) | معلن |
| DocumentNumberDTO | `purchaseOrderNoNumericPartLength` | — | number | [DocumentNumberDTO L81](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:81>) | معلن |
| DocumentNumberDTO | `purchaseRequestNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L82](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:82>) | معلن |
| DocumentNumberDTO | `purchaseRequestNoVoucherTypePrefix` | رمز طلب الشراء | string | [DocumentNumberDTO L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:83>) | معلن |
| DocumentNumberDTO | `purchaseRequestNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L84](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:84>) | معلن |
| DocumentNumberDTO | `purchaseRequestNoNumericPartLength` | — | number | [DocumentNumberDTO L85](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:85>) | معلن |
| DocumentNumberDTO | `provisionNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L86](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:86>) | معلن |
| DocumentNumberDTO | `provisionNoVoucherTypePrefix` | رمز طلب الشراء | string | [DocumentNumberDTO L87](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:87>) | معلن |
| DocumentNumberDTO | `provisionNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L88](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:88>) | معلن |
| DocumentNumberDTO | `provisionNoNumericPartLength` | — | number | [DocumentNumberDTO L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:89>) | معلن |
| DocumentNumberDTO | `paymentNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:90>) | معلن |
| DocumentNumberDTO | `paymentNoNumericPartLength` | — | number | [DocumentNumberDTO L91](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:91>) | معلن |
| DocumentNumberDTO | `paymentTypeCustomerCode` | عميل | string | [DocumentNumberDTO L92](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:92>) | معلن |
| DocumentNumberDTO | `paymentTypeSupplierCode` | مورد | string | [DocumentNumberDTO L93](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:93>) | معلن |
| DocumentNumberDTO | `paymentTypeStaffCode` | موظف | string | [DocumentNumberDTO L94](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:94>) | معلن |
| DocumentNumberDTO | `paymentTypePettyCashExpenseCode` | مصروفات العهدة | string | [DocumentNumberDTO L95](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:95>) | معلن |
| DocumentNumberDTO | `paymentTypeDepositRefundCode` | استرداد التأمين | string | [DocumentNumberDTO L96](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:96>) | معلن |
| DocumentNumberDTO | `paymentTypeGeneralCode` | عام | string | [DocumentNumberDTO L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:97>) | معلن |
| DocumentNumberDTO | `jvNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L98](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:98>) | معلن |
| DocumentNumberDTO | `jvNoVoucherTypePrefix` | رمز JV | string | [DocumentNumberDTO L99](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:99>) | معلن |
| DocumentNumberDTO | `jvNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L100](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:100>) | معلن |
| DocumentNumberDTO | `jvNoNumericPartLength` | — | number | [DocumentNumberDTO L101](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:101>) | معلن |
| DocumentNumberDTO | `amortizationNoVoucherTypePrefix` | رمز الاستهلاك | string | [DocumentNumberDTO L102](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:102>) | معلن |
| DocumentNumberDTO | `amortizationNoNumericPartLength` | — | number | [DocumentNumberDTO L103](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:103>) | معلن |
| DocumentNumberDTO | `customerDepositNoIncludeBranchCode` | — | boolean | [DocumentNumberDTO L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:104>) | معلن |
| DocumentNumberDTO | `customerDepositNoVoucherTypePrefix` | رمز ايداع العميل | string | [DocumentNumberDTO L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:105>) | معلن |
| DocumentNumberDTO | `customerDepositNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L106](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:106>) | معلن |
| DocumentNumberDTO | `customerDepositNoNumericPartLength` | — | number | [DocumentNumberDTO L107](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:107>) | معلن |
| DocumentNumberDTO | `cardTransactionsBankTransferNoVoucherTypePrefix` | بادئة نوع القسيمة | string | [DocumentNumberDTO L108](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:108>) | معلن |
| DocumentNumberDTO | `cardTransactionsBankTransferNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:109>) | معلن |
| DocumentNumberDTO | `cardTransactionsBankTransferNoNumericPartLength` | — | number | [DocumentNumberDTO L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:110>) | معلن |
| DocumentNumberDTO | `chartOfAccountsSubAccountLength` | دليل الحسابات - رقم الحساب | string | [DocumentNumberDTO L111](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:111>) | معلن |
| DocumentNumberDTO | `customersIsManual` | — | boolean | [DocumentNumberDTO L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:112>) | معلن |
| DocumentNumberDTO | `customersIncludeBranchCode` | — | boolean | [DocumentNumberDTO L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:113>) | معلن |
| DocumentNumberDTO | `customersIncludeBranchCode2` | — | boolean | [DocumentNumberDTO L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:114>) | معلن |
| DocumentNumberDTO | `customersIndividualCodePrefix` | بادئة كود الفرد | string | [DocumentNumberDTO L115](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:115>) | معلن |
| DocumentNumberDTO | `customersCompanyCodePrefix` | بادئة كود الشركة | string | [DocumentNumberDTO L116](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:116>) | معلن |
| DocumentNumberDTO | `customersNumericPartLength` | — | number | [DocumentNumberDTO L117](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:117>) | معلن |
| DocumentNumberDTO | `suppliersIsManual` | إدخال يدوي؟ | boolean | [DocumentNumberDTO L118](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:118>) | معلن |
| DocumentNumberDTO | `suppliersCodePrefix` | بادئة الكود | string | [DocumentNumberDTO L119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:119>) | معلن |
| DocumentNumberDTO | `suppliersNumericPartLength` | — | number | [DocumentNumberDTO L120](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:120>) | معلن |
| DocumentNumberDTO | `staffIsManual` | إدخال يدوي؟ | boolean | [DocumentNumberDTO L121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:121>) | معلن |
| DocumentNumberDTO | `staffCodePrefix` | بادئة الكود | string | [DocumentNumberDTO L122](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:122>) | معلن |
| DocumentNumberDTO | `staffNumericPartLength` | — | number | [DocumentNumberDTO L123](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:123>) | معلن |
| DocumentNumberDTO | `itemIsManual` | إدخال يدوي؟ | boolean | [DocumentNumberDTO L124](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:124>) | معلن |
| DocumentNumberDTO | `jobsPrefix` | بادئة الكود | string | [DocumentNumberDTO L125](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:125>) | معلن |
| DocumentNumberDTO | `jobsNumericPartLength` | — | number | [DocumentNumberDTO L126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:126>) | معلن |
| DocumentNumberDTO | `jobEstimationsPrefix` | بادئة الكود | string | [DocumentNumberDTO L127](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:127>) | معلن |
| DocumentNumberDTO | `jobEstimationsIncludeYearMonth` | — | boolean | [DocumentNumberDTO L128](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:128>) | معلن |
| DocumentNumberDTO | `jobEstimationsNumericPartLength` | — | number | [DocumentNumberDTO L129](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:129>) | معلن |
| DocumentNumberDTO | `depositUsedPrefix` | بادئة الكود | string | [DocumentNumberDTO L130](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:130>) | معلن |
| DocumentNumberDTO | `depositUsedNumericPartLength` | — | number | [DocumentNumberDTO L131](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:131>) | معلن |
| DocumentNumberDTO | `limoQuotationIncludeBranchCode` | — | boolean | [DocumentNumberDTO L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:132>) | معلن |
| DocumentNumberDTO | `limoQuotationCodePrefix` | — | string | [DocumentNumberDTO L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:133>) | معلن |
| DocumentNumberDTO | `limoQuotationNumericPartLength` | — | number | [DocumentNumberDTO L134](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:134>) | معلن |
| DocumentNumberDTO | `agreementTypeLeaseCode` | كود الإيجار | string | [DocumentNumberDTO L138](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:138>) | معلن |
| DocumentNumberDTO | `salesAgreementNumericPartLength` | طول الجزء الرقمي في رقم الاتفاقية | number | [DocumentNumberDTO L139](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:139>) | معلن |
| DocumentNumberDTO | `salesQuotationNumericPartLength` | طول الجزء الرقمي في رقم العرض | number | [DocumentNumberDTO L140](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:140>) | معلن |
| DocumentNumberDTO | `rentalQuotationNumericPartLength` | طول الجزء الرقمي في رمز العرض | number | [DocumentNumberDTO L141](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:141>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationCodePrefix` | رمز عرض أسعار تأجير المعدات | string | [DocumentNumberDTO L142](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:142>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationIncludeYear` | — | boolean | [DocumentNumberDTO L143](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:143>) | معلن |
| DocumentNumberDTO | `equipmentRentalQuotationIncludeMonth` | — | boolean | [DocumentNumberDTO L144](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:144>) | معلن |
| DocumentNumberDTO | `leaseQuotationCodePrefix` | رمز العرض | string | [DocumentNumberDTO L145](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:145>) | معلن |
| DocumentNumberDTO | `leaseQuotationIncludeYear` | — | boolean | [DocumentNumberDTO L146](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:146>) | معلن |
| DocumentNumberDTO | `leaseQuotationIncludeMonth` | — | boolean | [DocumentNumberDTO L147](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:147>) | معلن |
| DocumentNumberDTO | `leaseQuotationNumericPartLength` | طول الجزء الرقمي في رقم العرض | number | [DocumentNumberDTO L148](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:148>) | معلن |
| DocumentNumberDTO | `equipmentRentalMasterAgreementNumericPartLength` | طول الجزء الرقمي في رقم الاتفاقية | number | [DocumentNumberDTO L149](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:149>) | معلن |
| DocumentNumberDTO | `bookingNoNumericPartLength` | طول الجزء الرقمي في رقم الحجز | number | [DocumentNumberDTO L150](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:150>) | معلن |
| DocumentNumberDTO | `receiptNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L151](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:151>) | معلن |
| DocumentNumberDTO | `receiptNoNumericPartLength` | — | number | [DocumentNumberDTO L152](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:152>) | معلن |
| DocumentNumberDTO | `paymentNoIncludeTypeCode` | — | boolean | [DocumentNumberDTO L153](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:153>) | معلن |
| DocumentNumberDTO | `paymentNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:154>) | معلن |
| DocumentNumberDTO | `paymentNoIncludeMethodCode` | — | boolean | [DocumentNumberDTO L155](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:155>) | معلن |
| DocumentNumberDTO | `depreciationNoVoucherTypePrefix` | — | string | [DocumentNumberDTO L156](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:156>) | معلن |
| DocumentNumberDTO | `depreciationNoNumericPartLength` | — | number | [DocumentNumberDTO L157](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:157>) | معلن |
| DocumentNumberDTO | `matureChequePayableNoVoucherTypePrefix` | بادئة نوع القسيمة | string | [DocumentNumberDTO L158](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:158>) | معلن |
| DocumentNumberDTO | `matureChequePayableNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L159](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:159>) | معلن |
| DocumentNumberDTO | `matureChequePayableNoNumericPartLength` | — | number | [DocumentNumberDTO L160](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:160>) | معلن |
| DocumentNumberDTO | `cancelChequePayableNoVoucherTypePrefix` | بادئة نوع القسيمة | string | [DocumentNumberDTO L161](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:161>) | معلن |
| DocumentNumberDTO | `cancelChequePayableNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L162](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:162>) | معلن |
| DocumentNumberDTO | `cancelChequePayableNoNumericPartLength` | — | number | [DocumentNumberDTO L163](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:163>) | معلن |
| DocumentNumberDTO | `matureChequeReceivableNoVoucherTypePrefix` | بادئة نوع القسيمة لرقم الشيك المستحق عند الاستحقاق | string | [DocumentNumberDTO L164](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:164>) | معلن |
| DocumentNumberDTO | `matureChequeReceivableNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L165](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:165>) | معلن |
| DocumentNumberDTO | `matureChequeReceivableNoNumericPartLength` | — | number | [DocumentNumberDTO L166](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:166>) | معلن |
| DocumentNumberDTO | `returnChequeReceivableNoVoucherTypePrefix` | بادئة نوع القسيمة لرقم الشيك المرتجع | string | [DocumentNumberDTO L167](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:167>) | معلن |
| DocumentNumberDTO | `returnChequeReceivableNoIncludeYearMonth` | — | boolean | [DocumentNumberDTO L168](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:168>) | معلن |
| DocumentNumberDTO | `returnChequeReceivableNoNumericPartLength` | — | number | [DocumentNumberDTO L169](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:169>) | معلن |
| DocumentNumberDTO | `leaseInquiryCodePrefix` | بادئة الكود | string | [DocumentNumberDTO L170](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:170>) | معلن |
| DocumentNumberDTO | `leaseInquiryNumericPartLength` | — | number | [DocumentNumberDTO L171](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:171>) | معلن |
| DocumentNumberDTO | `jobsIncludeYearMonth` | — | boolean | [DocumentNumberDTO L172](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:172>) | معلن |
| DocumentNumberDTO | `receiptNoIncludeTypeCode` | إضافة رمز نوع القبض | boolean | [DocumentNumberDTO L173](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:173>) | معلن |
| DocumentNumberDTO | `receiptNoIncludeMethodCode` | إضافة رمز طريقة القبض | boolean | [DocumentNumberDTO L174](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:174>) | معلن |
| DocumentNumberDTO | `receiptTypeCustomerCode` | عميل | string | [DocumentNumberDTO L175](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:175>) | معلن |
| DocumentNumberDTO | `receiptTypeAdvanceCode` | مقدم | string | [DocumentNumberDTO L176](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:176>) | معلن |
| DocumentNumberDTO | `receiptTypeStaffCode` | موظف | string | [DocumentNumberDTO L177](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:177>) | معلن |
| DocumentNumberDTO | `receiptTypeAdvanceTaxCode` | ضريبة مقدمة | string | [DocumentNumberDTO L178](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:178>) | معلن |
| DocumentNumberDTO | `receiptTypeAssetSaleCode` | بيع أصل | string | [DocumentNumberDTO L179](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:179>) | معلن |
| DocumentNumberDTO | `receiptTypeGeneralCode` | عام | string | [DocumentNumberDTO L180](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:180>) | معلن |
| DocumentNumberDTO | `receiptTypeStaffAdvanceCode` | سلفة موظف | string | [DocumentNumberDTO L181](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:181>) | معلن |
| DocumentNumberDTO | `receiptTypeStaffLoanCode` | قرض موظف | string | [DocumentNumberDTO L182](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:182>) | معلن |
| DocumentNumberDTO | `paymentTypeAdvanceCode` | مقدم | string | [DocumentNumberDTO L183](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:183>) | معلن |
| DocumentNumberDTO | `paymentTypeStockPurchaseCode` | شراء مخزون | string | [DocumentNumberDTO L184](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:184>) | معلن |
| DocumentNumberDTO | `paymentTypeSalaryCode` | راتب | string | [DocumentNumberDTO L185](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:185>) | معلن |
| DocumentNumberDTO | `paymentTypeStaffAdvanceCode` | سلفة موظف | string | [DocumentNumberDTO L186](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:186>) | معلن |
| DocumentNumberDTO | `paymentTypeStaffLoanCode` | قرض موظف | string | [DocumentNumberDTO L187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:187>) | معلن |
| DocumentNumberDTO | `serviceBookingPrefix` | بادئة حجز الصيانة | string | [DocumentNumberDTO L188](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/document-number.ts:188>) | معلن |
| DocumentNumberInvoiceTypeDTO | `invoiceType` | — | number | [DocumentNumberInvoiceTypeDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/documents-number-invoice-type.ts:3>) | معلن |
| DocumentNumberInvoiceTypeDTO | `code` | — | string &#124; null | [DocumentNumberInvoiceTypeDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/documents-number-invoice-type.ts:4>) | معلن |

<a id="keys-usermanagement"></a>

## إدارة المستخدمين · userManagement

[userManagement](SETTINGS_MASTER_MATRIX.md#set-usermanagement) · 4 سجلًا · [مرجع](../USER_MANAGEMENT_SETTINGS_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| UserManagementDTO | `allowUserRegistration` | — | boolean | [UserManagementDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/user-management.ts:2>) | معلن |
| UserManagementDTO | `newUsersActiveByDefault` | — | boolean | [UserManagementDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/user-management.ts:3>) | معلن |
| UserManagementDTO | `useSecurityImageQuestion` | — | boolean | [UserManagementDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/user-management.ts:4>) | معلن |
| UserManagementDTO | `emailConfirmationRequiredForLogin` | — | boolean | [UserManagementDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/user-management.ts:5>) | معلن |

<a id="keys-esalik"></a>

## سالك · eSalik

[eSalik](SETTINGS_MASTER_MATRIX.md#set-esalik) · 19 سجلًا · [مرجع](../E_SALIK_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| MasterSalikSettingsDTO | `surchargeType` | — | SalikSurchargeType | [MasterSalikSettingsDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:9>) | معلن |
| MasterSalikSettingsDTO | `surchargeValue` | — | number | [MasterSalikSettingsDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:10>) | معلن |
| MasterSalikSettingsDTO | `invoice` | — | tollsInvoice | [MasterSalikSettingsDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:11>) | معلن |
| MasterSalikSettingsDTO | `cutOffDate` | — | string &#124; null | [MasterSalikSettingsDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:12>) | معلن |
| MasterSalikSettingsDTO | `enableCompanyCodeInSalikAccount` | — | boolean | [MasterSalikSettingsDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:13>) | معلن |
| MasterSalikSettingsDTO | `makeAllPostingGroupsOptional` | — | boolean | [MasterSalikSettingsDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:14>) | معلن |
| MasterSalikSettingsDTO | `dontCreateReceivableOnWorkshop` | — | boolean | [MasterSalikSettingsDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:15>) | معلن |
| MasterSalikSettingsDTO | `dateAsPostingDate` | — | boolean | [MasterSalikSettingsDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:16>) | معلن |
| MasterSalikSettingsDTO | `downloadSingleAccountAtATime` | — | boolean | [MasterSalikSettingsDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:17>) | معلن |
| MasterSalikSettingsDTO | `downloadUnchargedSalikTolls` | — | boolean | [MasterSalikSettingsDTO L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:18>) | معلن |
| MasterSalikSettingsDTO | `autoProcessAfterDownloading` | — | boolean | [MasterSalikSettingsDTO L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:19>) | معلن |
| MasterSalikSettingsDTO | `processSalikTollsInSpeedDataSharing` | — | boolean | [MasterSalikSettingsDTO L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-salik.ts:20>) | معلن |
| TollsAccountInput | `authority` | — | TollAuthorityEnum | [TollsAccountInput L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:4>) | معلن |
| TollsAccountInput | `userName` | — | string | [TollsAccountInput L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:5>) | معلن |
| TollsAccountInput | `lastDownloadDate` | — | string &#124; null | [TollsAccountInput L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:6>) | معلن |
| TollsAccountInput | `parkingLastDownloadDate` | — | string &#124; null | [TollsAccountInput L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:7>) | معلن |
| TollsAccountInput | `isRTA` | — | boolean | [TollsAccountInput L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:8>) | معلن |
| TollsAccountInput | `active` | — | boolean | [TollsAccountInput L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:9>) | معلن |
| TollsAccountCreate | `password` | — | string | [TollsAccountCreate L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/tolls-account.ts:17>) | معلن |

<a id="keys-edarb"></a>

## درب · eDarb

[eDarb](SETTINGS_MASTER_MATRIX.md#set-edarb) · 16 سجلًا · [مرجع](../E_DARB_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| MasterDarbSettingsDTO | `surchargeType` | — | SalikSurchargeType | [MasterDarbSettingsDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:5>) | معلن |
| MasterDarbSettingsDTO | `surcharge` | — | number | [MasterDarbSettingsDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:6>) | معلن |
| MasterDarbSettingsDTO | `invoice` | — | tollsInvoice | [MasterDarbSettingsDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:7>) | معلن |
| MasterDarbSettingsDTO | `cutOffDate` | — | string &#124; null | [MasterDarbSettingsDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:8>) | معلن |
| MasterDarbSettingsDTO | `dontCreateReceivableOnWorkshop` | — | boolean | [MasterDarbSettingsDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:9>) | معلن |
| MasterDarbSettingsDTO | `enableVehicleMappedApplicableDate` | — | boolean | [MasterDarbSettingsDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:10>) | معلن |
| MasterDarbSettingsDTO | `enableCompanyCodeInDarbAccount` | — | boolean | [MasterDarbSettingsDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:11>) | معلن |
| MasterDarbSettingsDTO | `dateAsPostingDate` | — | boolean | [MasterDarbSettingsDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:12>) | معلن |
| MasterDarbSettingsDTO | `processDarbTollsInSpeedDataSharing` | — | boolean | [MasterDarbSettingsDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:13>) | معلن |
| MasterDarbSettingsDTO | `makeAllPostingGroupsOptional` | — | boolean | [MasterDarbSettingsDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:14>) | معلن |
| MasterDarbSettingsDTO | `autoProcessAfterDownloading` | — | boolean | [MasterDarbSettingsDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb.ts:15>) | معلن |
| DarbAccountInput | `authority` | — | TollAuthorityEnum | [DarbAccountInput L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb-tolls-account.ts:4>) | معلن |
| DarbAccountInput | `userName` | — | string | [DarbAccountInput L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb-tolls-account.ts:5>) | معلن |
| DarbAccountInput | `lastDownloadDate` | — | string &#124; null | [DarbAccountInput L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb-tolls-account.ts:6>) | معلن |
| DarbAccountInput | `active` | — | boolean | [DarbAccountInput L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb-tolls-account.ts:7>) | معلن |
| DarbAccountCreate | `password` | — | string | [DarbAccountCreate L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/e-darb-tolls-account.ts:15>) | معلن |

<a id="keys-finessettings"></a>

## المخالفات · finesSettings

[finesSettings](SETTINGS_MASTER_MATRIX.md#set-finessettings) · 30 سجلًا · [مرجع](../FINES_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| FinesConfigurationValues | `finesDownloadingAuthority` | — | FinesDownloadingAuthority | [FinesConfigurationValues L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:6>) | معلن |
| FinesConfigurationValues | `surchargeType` | — | FinesSurchargeType | [FinesConfigurationValues L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:7>) | معلن |
| FinesConfigurationValues | `surcharge` | — | number | [FinesConfigurationValues L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:8>) | معلن |
| FinesConfigurationValues | `invoiceType` | — | FinesInvoiceType | [FinesConfigurationValues L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:9>) | معلن |
| FinesConfigurationValues | `cutOffDate` | — | string &#124; null | [FinesConfigurationValues L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:10>) | معلن |
| FinesConfigurationValues | `fineAuthoritySupplier` | — | number &#124; null | [FinesConfigurationValues L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:11>) | معلن |
| FinesConfigurationValues | `mawaqifFinesAuthorities` | — | string &#124; null | [FinesConfigurationValues L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:12>) | معلن |
| FinesConfigurationValues | `adjustKnowledgeFee` | — | boolean | [FinesConfigurationValues L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:13>) | معلن |
| FinesConfigurationValues | `downloadFinesOriginalAmountInsteadOfDiscounted` | — | boolean | [FinesConfigurationValues L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:14>) | معلن |
| FinesConfigurationValues | `dontPostIgnoredFines` | — | boolean | [FinesConfigurationValues L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:15>) | معلن |
| FinesConfigurationValues | `dontCreateReceivableOnStaffForOperationalNRMs` | — | boolean | [FinesConfigurationValues L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:16>) | معلن |
| FinesConfigurationValues | `dontCreateReceivableOnWorkshop` | — | boolean | [FinesConfigurationValues L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:17>) | معلن |
| FinesConfigurationValues | `dateAsPostingDate` | — | boolean | [FinesConfigurationValues L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:18>) | معلن |
| FinesConfigurationValues | `makeAllPostingGroupsOptional` | — | boolean | [FinesConfigurationValues L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:19>) | معلن |
| FinesConfigurationValues | `shareFinesPDFs` | — | boolean | [FinesConfigurationValues L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:20>) | معلن |
| FinesConfigurationValues | `reDownloadDiscountedAbuDhabiFines` | — | boolean | [FinesConfigurationValues L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:21>) | معلن |
| FinesConfigurationValues | `reDownloadLateChargesAbuDhabiFines` | — | boolean | [FinesConfigurationValues L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:22>) | معلن |
| FinesConfigurationValues | `processFinesInSpeedData` | — | boolean | [FinesConfigurationValues L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:23>) | معلن |
| FinesConfigurationValues | `autoProcessAfterDownloading` | — | boolean | [FinesConfigurationValues L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:24>) | معلن |
| FinesConfigurationValues | `downloadAbuDhabiFineDescriptionInEnglish` | — | boolean | [FinesConfigurationValues L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:25>) | معلن |
| FinesConfigurationValues | `downloadPayableBlackPointsFinesAsUnPayable` | — | boolean | [FinesConfigurationValues L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:26>) | معلن |
| FinesConfigurationValues | `enableCompanyCodeInTrafficFile` | — | boolean | [FinesConfigurationValues L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:27>) | معلن |
| FinesConfigurationValues | `downloadDubaiFinesDescriptionInEnglish` | — | boolean | [FinesConfigurationValues L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:28>) | معلن |
| FinesUserMappingInput | `userId` | — | number | [FinesUserMappingInput L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:67>) | معلن |
| FinesUserMappingInput | `uaePass` | — | string &#124; null | [FinesUserMappingInput L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines-configuration.ts:68>) | معلن |
| TrafficFileInput | `fileID` | — | string | [TrafficFileInput L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines.ts:17>) | معلن |
| TrafficFileInput | `state` | — | TrafficFileState | [TrafficFileInput L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines.ts:18>) | معلن |
| TrafficFileInput | `rtaUserName` | — | string &#124; null | [TrafficFileInput L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines.ts:19>) | معلن |
| TrafficFileInput | `rtaPassword` | — | string &#124; null | [TrafficFileInput L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines.ts:20>) | معلن |
| TrafficFileInput | `companyCode` | — | string | [TrafficFileInput L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fines.ts:21>) | معلن |

<a id="keys-chargesettings"></a>

## الرسوم · chargeSettings

[chargeSettings](SETTINGS_MASTER_MATRIX.md#set-chargesettings) · 7 سجلًا · [مرجع](../CHARGES_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| ChargeSettingDTO | `moduleType` | — | ModuleTypeEnum | [ChargeSettingDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:6>) | معلن |
| ChargeSettingDTO | `chargeType` | — | ChargeTypesEnum | [ChargeSettingDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:7>) | معلن |
| ChargeSettingDTO | `rateType` | — | RateTypeSettingsEnum | [ChargeSettingDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:8>) | معلن |
| ChargeSettingDTO | `onlyForClosing` | — | boolean | [ChargeSettingDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:9>) | معلن |
| ChargeSettingDTO | `mandatory` | — | boolean | [ChargeSettingDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:10>) | معلن |
| ChargeSettingDTO | `taxable` | — | boolean | [ChargeSettingDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:11>) | معلن |
| ChargeSettingDTO | `isActive` | — | boolean | [ChargeSettingDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/charges.ts:12>) | معلن |

<a id="keys-holidayssetting"></a>

## العطلات · holidaysSetting

[holidaysSetting](SETTINGS_MASTER_MATRIX.md#set-holidayssetting) · 2 سجلًا · [مرجع](../HOLIDAYS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| HolidaySettingDraft | `name` | — | string | [HolidaySettingDraft L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/holidays-setting.ts:2>) | معلن |
| HolidaySettingDraft | `date` | — | string | [HolidaySettingDraft L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/holidays-setting.ts:3>) | معلن |

<a id="keys-limousinesettings"></a>

## الليموزين · limousineSettings

[limousineSettings](SETTINGS_MASTER_MATRIX.md#set-limousinesettings) · 68 سجلًا · [مرجع](../LIMOUSINE_SETTINGS_COMPLETION_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| limousineSettingDTO | `userDefinedLocations` | — | boolean | [limousineSettingDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:3>) | معلن |
| limousineSettingDTO | `restrictLocationsToTariffLocations` | — | boolean | [limousineSettingDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:4>) | معلن |
| limousineSettingDTO | `customerSignatureOnFinish` | — | boolean | [limousineSettingDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:5>) | معلن |
| limousineSettingDTO | `cancelTripInvoicingCorporateCustomers` | — | boolean | [limousineSettingDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:6>) | معلن |
| limousineSettingDTO | `makeDropOffLocationOptionalIf` | — | boolean | [limousineSettingDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:7>) | معلن |
| limousineSettingDTO | `limoDiscount` | — | boolean | [limousineSettingDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:8>) | معلن |
| limousineSettingDTO | `limoCustomField1` | — | boolean | [limousineSettingDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:9>) | معلن |
| limousineSettingDTO | `selectOnlyAvailableVehicleInLimoTrip` | — | boolean | [limousineSettingDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:10>) | معلن |
| limousineSettingDTO | `createMultipleTripsFromLimoQuotation` | — | boolean | [limousineSettingDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:11>) | معلن |
| limousineSettingDTO | `assigningStepForLimoTripBeforeDispatching` | — | boolean | [limousineSettingDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:12>) | معلن |
| limousineSettingDTO | `bypassTimeOverlappingValidationDuringDispatching` | — | boolean | [limousineSettingDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:13>) | معلن |
| limousineSettingDTO | `showOpenStaffCarNRMVehicleInTrips` | — | boolean | [limousineSettingDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:14>) | معلن |
| limousineSettingDTO | `separateDateAndTimeIncludingTentativeProvision` | — | boolean | [limousineSettingDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:15>) | معلن |
| limousineSettingDTO | `stopAutoInvoicingForIndividualCustomer` | — | boolean | [limousineSettingDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:16>) | معلن |
| limousineSettingDTO | `customerExperienceInTripReport` | — | boolean | [limousineSettingDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:17>) | معلن |
| limousineSettingDTO | `allowTaxEditingInLimoTrip` | — | boolean | [limousineSettingDTO L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:18>) | معلن |
| limousineSettingDTO | `trackMileage` | — | boolean | [limousineSettingDTO L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:19>) | معلن |
| limousineSettingDTO | `showChargesInTripEditing` | — | boolean | [limousineSettingDTO L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:20>) | معلن |
| limousineSettingDTO | `allowStatusChangeInTripEditing` | — | boolean | [limousineSettingDTO L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:21>) | معلن |
| limousineSettingDTO | `showTripFinishNotesInMobileApp` | — | boolean | [limousineSettingDTO L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:22>) | معلن |
| limousineSettingDTO | `limoCustomField` | — | boolean | [limousineSettingDTO L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:23>) | معلن |
| limousineSettingDTO | `allowTripDispatchSubStatus` | — | boolean | [limousineSettingDTO L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:24>) | معلن |
| limousineSettingDTO | `allowQuantityAndRateColumnInLimoQuotationAndTrip` | — | boolean | [limousineSettingDTO L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:25>) | معلن |
| limousineSettingDTO | `canSaveLimoInvoiceWithZeroCharges` | — | boolean | [limousineSettingDTO L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:26>) | معلن |
| limousineSettingDTO | `showTripNoInEmailSubject` | — | boolean | [limousineSettingDTO L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:27>) | معلن |
| limousineSettingDTO | `manuallySetPickUpAndDropOffDateTime` | — | boolean | [limousineSettingDTO L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:28>) | معلن |
| limousineSettingDTO | `showOnlyManualTripNoInSOA` | — | boolean | [limousineSettingDTO L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:29>) | معلن |
| limousineSettingDTO | `descriptionColumnInChargesGrid` | — | boolean | [limousineSettingDTO L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:30>) | معلن |
| limousineSettingDTO | `sendEmailToContactPersonsFromTrip` | — | boolean | [limousineSettingDTO L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:31>) | معلن |
| limousineSettingDTO | `monthlyTripHistoryInLimoApp` | — | boolean | [limousineSettingDTO L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:32>) | معلن |
| LimousineConfiguration | `driverAppAction` | — | LimousineDriverAppAction | [LimousineConfiguration L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:132>) | معلن |
| LimousineConfiguration | `countryIds` | — | number[] | [LimousineConfiguration L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:133>) | معلن |
| LimousineConfiguration | `dispatchDesignationId` | — | number &#124; null | [LimousineConfiguration L134](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:134>) | معلن |
| LimousineConfiguration | `adminEmails` | — | string | [LimousineConfiguration L135](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:135>) | معلن |
| LimousineConfiguration | `bookingEmailNotification` | — | string | [LimousineConfiguration L136](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:136>) | معلن |
| LimousineConfiguration | `dailyTripLimit` | — | number | [LimousineConfiguration L137](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:137>) | معلن |
| LimousineConfiguration | `hourlyTripLimit` | — | number | [LimousineConfiguration L138](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:138>) | معلن |
| LimousineConfiguration | `customFields` | — | LimousineCustomFieldPreference[] | [LimousineConfiguration L139](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:139>) | معلن |
| LimousineConfiguration | `emailEvents` | — | LimousineEmailPreference[] | [LimousineConfiguration L140](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:140>) | معلن |
| LimousineConfiguration | `gridColumns` | — | LimousineGridColumnPreference[] | [LimousineConfiguration L141](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:141>) | معلن |
| LimousineConfigurationFlags | `showChargesInEmail` | — | boolean | [LimousineConfigurationFlags L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:109>) | معلن |
| LimousineConfigurationFlags | `hideExtraTripFields` | — | boolean | [LimousineConfigurationFlags L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:110>) | معلن |
| LimousineConfigurationFlags | `preventMobileFinishAfterWebStatusChange` | — | boolean | [LimousineConfigurationFlags L111](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:111>) | معلن |
| LimousineConfigurationFlags | `allowVehicleStatusChangeOnStartAndDispatch` | — | boolean | [LimousineConfigurationFlags L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:112>) | معلن |
| LimousineConfigurationFlags | `showActiveDriversOnly` | — | boolean | [LimousineConfigurationFlags L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:113>) | معلن |
| LimousineConfigurationFlags | `skipChargeRecalculationOnFinish` | — | boolean | [LimousineConfigurationFlags L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:114>) | معلن |
| LimousineConfigurationFlags | `manualTripNoEnabled` | — | boolean | [LimousineConfigurationFlags L115](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:115>) | معلن |
| LimousineConfigurationFlags | `additionalDriverEnabled` | — | boolean | [LimousineConfigurationFlags L116](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:116>) | معلن |
| LimousineConfigurationFlags | `flightDetailEnabled` | — | boolean | [LimousineConfigurationFlags L117](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:117>) | معلن |
| LimousineConfigurationFlags | `passengerCountEnabled` | — | boolean | [LimousineConfigurationFlags L118](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:118>) | معلن |
| LimousineConfigurationFlags | `pickUpAddressEnabled` | — | boolean | [LimousineConfigurationFlags L119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:119>) | معلن |
| LimousineConfigurationFlags | `dropOffAddressEnabled` | — | boolean | [LimousineConfigurationFlags L120](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:120>) | معلن |
| LimousineConfigurationFlags | `outOfCityPickUpEnabled` | — | boolean | [LimousineConfigurationFlags L121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:121>) | معلن |
| LimousineConfigurationFlags | `outOfCityDropOffEnabled` | — | boolean | [LimousineConfigurationFlags L122](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:122>) | معلن |
| LimousineConfigurationFlags | `hideCustomFieldsOnMobile` | — | boolean | [LimousineConfigurationFlags L123](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:123>) | معلن |
| LimousineConfigurationFlags | `requireCorporatePrepayment` | — | boolean | [LimousineConfigurationFlags L124](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:124>) | معلن |
| LimousineConfigurationFlags | `requireDriverAppPrepayment` | — | boolean | [LimousineConfigurationFlags L125](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:125>) | معلن |
| LimousineConfigurationFlags | `enableDriverCommission` | — | boolean | [LimousineConfigurationFlags L126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:126>) | معلن |
| LimousineEmailPreference | `event` | — | LimousineEmailEvent | [LimousineEmailPreference L78](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:78>) | معلن |
| LimousineEmailPreference | `enabled` | — | boolean | [LimousineEmailPreference L79](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:79>) | معلن |
| LimousineEmailPreference | `individual` | — | boolean | [LimousineEmailPreference L80](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:80>) | معلن |
| LimousineEmailPreference | `corporate` | — | boolean | [LimousineEmailPreference L81](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:81>) | معلن |
| LimousineEmailPreference | `guest` | — | boolean | [LimousineEmailPreference L82](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:82>) | معلن |
| LimousineEmailPreference | `admin` | — | boolean | [LimousineEmailPreference L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:83>) | معلن |
| LimousineGridColumnPreference | `column` | — | LimousineGridColumn | [LimousineGridColumnPreference L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:97>) | معلن |
| LimousineGridColumnPreference | `hidden` | — | boolean | [LimousineGridColumnPreference L98](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:98>) | معلن |
| LimousineCustomFieldPreference | `enabled` | — | boolean | [LimousineCustomFieldPreference L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:104>) | معلن |
| LimousineCustomFieldPreference | `type` | — | 1 &#124; 2 | [LimousineCustomFieldPreference L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/limousineSetting.ts:105>) | معلن |

<a id="keys-equipment"></a>

## المعدات · equipment

[equipment](SETTINGS_MASTER_MATRIX.md#set-equipment) · 1 سجلًا · [مرجع](../EQUIPMENT_RENTAL_CURRENT_STATE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| EquipmentDTO | `isTimeSheetMandatoryForRentalInvoicing` | — | boolean | [EquipmentDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/equipment.ts:2>) | معلن |

<a id="keys-costcenters"></a>

## مراكز التكلفة · costCenters

[costCenters](SETTINGS_MASTER_MATRIX.md#set-costcenters) · 4 سجلًا · [مرجع](../COST_CENTER_SETTINGS_COMPLETION_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| CostCentersModel | `isMandatory` | — | boolean | [CostCentersModel L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/costCenters.ts:3>) | معلن |
| CostCentersModel | `costCenterId` | — | number &#124; null | [CostCentersModel L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/costCenters.ts:4>) | معلن |
| CostCentersModel | `externalVehicleCostCenterGroupId` | — | number &#124; null | [CostCentersModel L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/costCenters.ts:5>) | معلن |
| CostCentersModel | `externalVehicleCostCenterId` | — | number &#124; null | [CostCentersModel L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/costCenters.ts:6>) | معلن |

<a id="keys-emailsmtp"></a>

## البريد الصادر · emailSmtp

[emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) · 9 سجلًا · [مرجع](../EMAIL_SMTP_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| EmailSmtpSettings | `fromEmailAddress` | — | string | [EmailSmtpSettings L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:2>) | معلن |
| EmailSmtpSettings | `fromDisplayName` | — | string | [EmailSmtpSettings L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:3>) | معلن |
| EmailSmtpSettings | `smtpHost` | — | string | [EmailSmtpSettings L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:4>) | معلن |
| EmailSmtpSettings | `smtpPort` | — | number | [EmailSmtpSettings L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:5>) | معلن |
| EmailSmtpSettings | `useSsl` | — | boolean | [EmailSmtpSettings L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:6>) | معلن |
| EmailSmtpSettings | `useDefaultCredentials` | — | boolean | [EmailSmtpSettings L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:7>) | معلن |
| EmailSmtpSettings | `domainName` | — | string | [EmailSmtpSettings L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:8>) | معلن |
| EmailSmtpSettings | `userName` | — | string | [EmailSmtpSettings L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:9>) | معلن |
| EmailSmtpSettingsSave | `password` | — | string | [EmailSmtpSettingsSave L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/email-smtp-settings.ts:18>) | معلن |

<a id="keys-fields"></a>

## خيارات الحقول · fields

[fields](SETTINGS_MASTER_MATRIX.md#set-fields) · 132 سجلًا · [مرجع](../FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| individualCustomerSettings | `firstNameMandatory` | — | boolean | [IndividualCustomerSettings L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:3>) | معلن |
| individualCustomerSettings | `middleNameMandatory` | — | boolean | [IndividualCustomerSettings L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:4>) | معلن |
| individualCustomerSettings | `lastNameMandatory` | — | boolean | [IndividualCustomerSettings L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:5>) | معلن |
| individualCustomerSettings | `genderMandatory` | — | boolean | [IndividualCustomerSettings L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:6>) | معلن |
| individualCustomerSettings | `emailMandatory` | — | boolean | [IndividualCustomerSettings L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:7>) | معلن |
| individualCustomerSettings | `nationalityMandatory` | — | boolean | [IndividualCustomerSettings L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:8>) | معلن |
| individualCustomerSettings | `companyMandatory` | — | boolean | [IndividualCustomerSettings L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:9>) | معلن |
| individualCustomerSettings | `nextOfKinNameMandatory` | — | boolean | [IndividualCustomerSettings L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:10>) | معلن |
| individualCustomerSettings | `nextOfKinContactNoMandatory` | — | boolean | [IndividualCustomerSettings L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:11>) | معلن |
| individualCustomerSettings | `mobileNoMandatory` | — | boolean | [IndividualCustomerSettings L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:12>) | معلن |
| individualCustomerSettings | `phoneHomeMandatory` | — | boolean | [IndividualCustomerSettings L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:13>) | معلن |
| individualCustomerSettings | `phoneWorkMandatory` | — | boolean | [IndividualCustomerSettings L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:14>) | معلن |
| individualCustomerSettings | `addressMandatory` | — | boolean | [IndividualCustomerSettings L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:15>) | معلن |
| individualCustomerSettings | `cityMandatory` | — | boolean | [IndividualCustomerSettings L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:16>) | معلن |
| individualCustomerSettings | `stateMandatory` | — | boolean | [IndividualCustomerSettings L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:17>) | معلن |
| individualCustomerSettings | `zipCodeMandatory` | — | boolean | [IndividualCustomerSettings L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:18>) | معلن |
| individualCustomerSettings | `countryMandatory` | — | boolean | [IndividualCustomerSettings L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:19>) | معلن |
| individualCustomerSettings | `drivingExperienceMandatory` | — | boolean | [IndividualCustomerSettings L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:20>) | معلن |
| individualCustomerSettings | `salesPersonMandatory` | — | boolean | [IndividualCustomerSettings L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:21>) | معلن |
| individualCustomerSettings | `nationalIdMandatory` | — | boolean | [IndividualCustomerSettings L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:22>) | معلن |
| individualCustomerSettings | `codeMandatory` | — | boolean | [IndividualCustomerSettings L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:23>) | معلن |
| individualCustomerSettings | `driverLicenseMandatory` | — | boolean | [IndividualCustomerSettings L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:24>) | معلن |
| individualCustomerSettings | `referralMandatory` | — | boolean | [IndividualCustomerSettings L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:25>) | معلن |
| individualCustomerSettings | `referralContactNoMandatory` | — | boolean | [IndividualCustomerSettings L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:26>) | معلن |
| individualCustomerSettings | `doNotAllowDuplicateNationalId` | عدم السماح بتكرار رقم الهوية | boolean | [IndividualCustomerSettings L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:27>) | معلن |
| individualCustomerSettings | `residenceStatusRequiredForCustomers` | حالة الإقامة مطلوبة للعملاء | boolean | [IndividualCustomerSettings L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:28>) | معلن |
| individualCustomerSettings | `dateOfBirthMandatory` | — | boolean | [IndividualCustomerSettings L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:29>) | معلن |
| individualCustomerSettings | `minimumAge` | الحد الأدنى للعمر | number | [IndividualCustomerSettings L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:30>) | معلن |
| individualCustomerSettings | `dateOfBirth` | تاريخ الميلاد | boolean | [IndividualCustomerSettings L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:31>) | معلن |
| individualCustomerSettings | `age` | العمر | boolean | [IndividualCustomerSettings L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:32>) | معلن |
| individualCustomerSettings | `vipCustomer` | عميل VIP | boolean | [IndividualCustomerSettings L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:33>) | معلن |
| individualCustomerSettings | `loyaltyNumber` | رقم الولاء | boolean | [IndividualCustomerSettings L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:34>) | معلن |
| individualCustomerSettings | `referral` | اسم المرجع | boolean | [IndividualCustomerSettings L35](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:35>) | معلن |
| individualCustomerSettings | `individualCustomerCustomField4` | حقل مخصص للعميل الفردي 4 | boolean | [IndividualCustomerSettings L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:36>) | معلن |
| individualCustomerSettings | `businessSourceBroker` | وسيط مصدر الأعمال | BusinessSourceBrokerType | [IndividualCustomerSettings L37](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:37>) | معلن |
| individualCustomerSettings | `creditCardLast4DigitsOnly` | آخر 4 أرقام من بطاقة الائتمان فقط | boolean | [IndividualCustomerSettings L38](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:38>) | معلن |
| individualCustomerSettings | `creditCardCvv` | رمز التحقق للبطاقة (CVV) | boolean | [IndividualCustomerSettings L39](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:39>) | معلن |
| individualCustomerSettings | `residenceStatus` | حالة الإقامة | boolean | [IndividualCustomerSettings L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:40>) | معلن |
| companyCustomerSettings | `salesPerson` | موظف المبيعات | boolean | [CompanyCustomerSettings L48](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:48>) | معلن |
| companyCustomerSettings | `tradeLicense` | الرخصة التجارية | boolean | [CompanyCustomerSettings L49](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:49>) | معلن |
| companyCustomerSettings | `trn` | الرقم الضريبي | boolean | [CompanyCustomerSettings L50](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:50>) | معلن |
| companyCustomerSettings | `companyCustomerCustomField4` | حقل مخصص لعميل الشركة 4 | boolean | [CompanyCustomerSettings L51](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:51>) | معلن |
| vehicleSettings | `branchMandatory` | — | boolean | [VehicleSettings L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:55>) | معلن |
| vehicleSettings | `yearMandatory` | — | boolean | [VehicleSettings L56](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:56>) | معلن |
| vehicleSettings | `chassisNoMandatory` | — | boolean | [VehicleSettings L57](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:57>) | معلن |
| vehicleSettings | `engineNoMandatory` | — | boolean | [VehicleSettings L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:58>) | معلن |
| vehicleSettings | `engineCapacityMandatory` | — | boolean | [VehicleSettings L59](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:59>) | معلن |
| vehicleSettings | `kMsMandatory` | — | boolean | [VehicleSettings L60](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:60>) | معلن |
| vehicleSettings | `interiorColorMandatory` | — | boolean | [VehicleSettings L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:61>) | معلن |
| vehicleSettings | `exteriorColorMandatory` | — | boolean | [VehicleSettings L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:62>) | معلن |
| vehicleSettings | `fuelTankCapacityMandatory` | — | boolean | [VehicleSettings L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:63>) | معلن |
| vehicleSettings | `eTagMandatory` | — | boolean | [VehicleSettings L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:64>) | معلن |
| vehicleSettings | `acrissCodeMandatory` | — | boolean | [VehicleSettings L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:65>) | معلن |
| vehicleSettings | `vehicleTypeMandatory` | — | boolean | [VehicleSettings L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:66>) | معلن |
| vehicleSettings | `fleetTypeMandatory` | — | boolean | [VehicleSettings L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:67>) | معلن |
| vehicleSettings | `ownershipMandatory` | — | boolean | [VehicleSettings L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:68>) | معلن |
| vehicleSettings | `returnDateMandatory` | — | boolean | [VehicleSettings L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:69>) | معلن |
| vehicleSettings | `purchaseDateMandatory` | — | boolean | [VehicleSettings L70](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:70>) | معلن |
| vehicleSettings | `registrationDateMandatory` | — | boolean | [VehicleSettings L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:71>) | معلن |
| vehicleSettings | `nextRegistrationDateMandatory` | — | boolean | [VehicleSettings L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:72>) | معلن |
| vehicleSettings | `insurancePolicyNoMandatory` | — | boolean | [VehicleSettings L73](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:73>) | معلن |
| vehicleSettings | `warrantyInKmsMandatory` | — | boolean | [VehicleSettings L74](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:74>) | معلن |
| vehicleSettings | `warrantyInMonthsMandatory` | — | boolean | [VehicleSettings L75](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:75>) | معلن |
| vehicleSettings | `customField1Mandatory` | — | boolean | [VehicleSettings L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:76>) | معلن |
| vehicleSettings | `customField2Mandatory` | — | boolean | [VehicleSettings L77](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:77>) | معلن |
| vehicleSettings | `customField3Mandatory` | — | boolean | [VehicleSettings L78](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:78>) | معلن |
| vehicleSettings | `nextVehicleCustomAlert1Mandatory` | — | boolean | [VehicleSettings L79](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:79>) | معلن |
| vehicleSettings | `nextVehicleCustomAlert2Mandatory` | — | boolean | [VehicleSettings L80](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:80>) | معلن |
| vehicleSettings | `notesMandatory` | — | boolean | [VehicleSettings L81](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:81>) | معلن |
| vehicleSettings | `insuranceDatesMandatory` | — | boolean | [VehicleSettings L82](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:82>) | معلن |
| vehicleSettings | `externalVehicleOwnerMandatory` | — | boolean | [VehicleSettings L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:83>) | معلن |
| vehicleSettings | `trafficFileIdForOwnVehicleMandatory` | — | boolean | [VehicleSettings L84](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:84>) | معلن |
| vehicleSettings | `customField1` | حقل مخصص 1 | boolean | [VehicleSettings L85](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:85>) | معلن |
| vehicleSettings | `vehicleCustomAlert2` | تنبيه مخصص للمركبة 2 | boolean | [VehicleSettings L86](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:86>) | معلن |
| vehicleSettings | `customField2` | حقل مخصص 2 | boolean | [VehicleSettings L87](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:87>) | معلن |
| vehicleSettings | `externalVehicleOwner` | مالك المركبة الخارجي | boolean | [VehicleSettings L88](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:88>) | معلن |
| vehicleSettings | `customField3` | حقل مخصص 3 | boolean | [VehicleSettings L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:89>) | معلن |
| vehicleSettings | `showOnlyFewerDetailForTheVehicleType` | عرض تفاصيل أقل لنوع المركبة | boolean | [VehicleSettings L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:90>) | معلن |
| vehicleSettings | `vehicleCustomAlert1` | تنبيه مخصص للمركبة 1 | boolean | [VehicleSettings L91](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:91>) | معلن |
| vehicleSettings | `showCustomField1AfterPlateNoGrid` | عرض الحقل المخصص 1 بعد شبكة رقم اللوحة | boolean | [VehicleSettings L92](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:92>) | معلن |
| vehicleSettings | `investor` | مستثمر | boolean | [VehicleSettings L93](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:93>) | معلن |
| vehicleSettings | `mortgage` | رهن | boolean | [VehicleSettings L94](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:94>) | معلن |
| vehicleSettings | `leaseToOwn` | إيجار منتهي بالتمليك | boolean | [VehicleSettings L95](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:95>) | معلن |
| agreementSettings | `advancePaymentIndividualCustomerMandatory` | — | boolean | [AgreementSettings L99](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:99>) | معلن |
| agreementSettings | `returnDateMandatory` | — | boolean | [AgreementSettings L100](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:100>) | معلن |
| agreementSettings | `depositIndividualCustomer` | التأمين (عميل فردي) | boolean | [AgreementSettings L101](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:101>) | معلن |
| agreementSettings | `insuranceCompanyAndClaimNo` | شركة التأمين ورقم المطالبة | boolean | [AgreementSettings L102](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:102>) | معلن |
| agreementSettings | `expectedEndDate` | تاريخ الانتهاء المتوقع | boolean | [AgreementSettings L103](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:103>) | معلن |
| agreementSettings | `securityDepositDefaultExpiryDays` | الأيام الافتراضية لانتهاء صلاحية التأمين | number &#124; null | [AgreementSettings L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:104>) | معلن |
| agreementSettings | `isClosed` | مغلق | boolean | [AgreementSettings L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:105>) | معلن |
| creditNoteSettings | `reason` | السبب | boolean | [CreditNoteSettings L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:109>) | معلن |
| creditNoteSettings | `reasonNotes` | ملاحظات السبب | boolean | [CreditNoteSettings L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:110>) | معلن |
| jvSettings | `employeeSelectionIsOptionalForControlAccounts` | اختيار الموظف اختياري لحسابات المراقبة | boolean | [JvSettings L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:114>) | معلن |
| jvSettings | `costCenterRequired` | مركز التكلفة مطلوب | boolean | [JvSettings L115](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:115>) | معلن |
| billSettings | `costCenterRequired` | مركز التكلفة مطلوب | boolean | [BillSettings L119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:119>) | معلن |
| billSettings | `customFieldOneIsMandatoryInBill` | الحقل المخصص الأول إلزامي في الفاتورة | boolean | [BillSettings L120](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:120>) | معلن |
| paymentSettings | `costCenterRequired` | مركز التكلفة مطلوب | boolean | [PaymentSettings L124](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:124>) | معلن |
| poSettings | `makePONotesUnique` | منع تكرار ملاحظات أمر الشراء | boolean | [PurchaseOrderSettings L128](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:128>) | معلن |
| poSettings | `paymentTerms` | شروط الدفع | boolean | [PurchaseOrderSettings L129](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:129>) | معلن |
| poSettings | `deliveryTerms` | شروط التسليم | boolean | [PurchaseOrderSettings L130](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:130>) | معلن |
| poSettings | `warrantyTerms` | شروط الضمان | boolean | [PurchaseOrderSettings L131](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:131>) | معلن |
| poSettings | `otherTerms` | شروط أخرى | boolean | [PurchaseOrderSettings L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:132>) | معلن |
| poSettings | `referenceDate` | تاريخ المرجع | boolean | [PurchaseOrderSettings L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:133>) | معلن |
| poSettings | `referenceNo` | رقم المرجع | boolean | [PurchaseOrderSettings L134](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:134>) | معلن |
| poSettings | `customFieldInPOVoucherLines` | حقل مخصص في بنود أمر الشراء | boolean | [PurchaseOrderSettings L135](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:135>) | معلن |
| poSettings | `contactPerson` | الشخص المسؤول | boolean | [PurchaseOrderSettings L136](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:136>) | معلن |
| poSettings | `paymentTermsNew` | شروط الدفع الجديدة | boolean | [PurchaseOrderSettings L137](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:137>) | معلن |
| supplierSettings | `showSupplierBank` | عرض تفاصيل بنك المورد | boolean | [SupplierSettings L141](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:141>) | معلن |
| supplierSettings | `contactPerson` | الشخص المسؤول | boolean | [SupplierSettings L142](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:142>) | معلن |
| supplierSettings | `creditPeriod` | فترة الائتمان | boolean | [SupplierSettings L143](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:143>) | معلن |
| staffSettings | `showExpiryDateOfDocumentsInStaffTable` | عرض تاريخ انتهاء المستندات في جدول الموظفين | boolean | [StaffSettings L147](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:147>) | معلن |
| invoiceSettings | `commission` | العمولة | boolean | [InvoiceSettings L151](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:151>) | معلن |
| invoiceSettings | `invoiceTermsAndConditionNotes` | ملاحظات الشروط والأحكام للفاتورة | boolean | [InvoiceSettings L152](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:152>) | معلن |
| itemSettings | `makeModelForParts` | الطراز/الموديل لقطع الغيار | boolean | [ItemSettings L156](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:156>) | معلن |
| accountSettings | `externalAccountCode` | كود الحساب الخارجي | boolean | [AccountSettings L160](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:160>) | معلن |
| jobSettings | `vehicleQualityCheckReportMandatoryForJobClosing` | تقرير فحص جودة المركبة إلزامي لإغلاق الوظيفة | boolean | [JobSettings L164](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:164>) | معلن |
| jobSettings | `addCategoriesInJob` | إضافة فئات في الوظيفة | boolean | [JobSettings L165](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:165>) | معلن |
| itemReturnSettings | `notesReturnReasonMandatoryForItemReturn` | الملاحظات/سبب الإرجاع إلزامي لإرجاع الصنف | boolean | [ItemReturnSettings L169](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:169>) | معلن |
| purchaseRequestSettings | `simplePurchaseRequest` | [طلب شراء بسيط] | boolean | [PurchaseRequestSettings L173](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:173>) | معلن |
| rentalQuotationSettings | `quotationValidity` | صلاحية عرض السعر | boolean | [RentalQuotationSettings L177](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:177>) | معلن |
| rentalQuotationSettings | `enquiryRef` | مرجع الاستفسار | boolean | [RentalQuotationSettings L178](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:178>) | معلن |
| rentalQuotationSettings | `projectName` | اسم المشروع | boolean | [RentalQuotationSettings L179](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:179>) | معلن |
| rentalQuotationSettings | `projectLocation` | موقع المشروع | boolean | [RentalQuotationSettings L180](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:180>) | معلن |
| rentalQuotationSettings | `enquiryDate` | تاريخ الاستفسار | boolean | [RentalQuotationSettings L181](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:181>) | معلن |
| rentalQuotationSettings | `onHireDate` | تاريخ بدء التأجير | boolean | [RentalQuotationSettings L182](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:182>) | معلن |
| rentalQuotationSettings | `offHireDate` | تاريخ انتهاء التأجير | boolean | [RentalQuotationSettings L183](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:183>) | معلن |
| leaseInquirySettings | `leaseInquiryCustomField1` | حقل مخصص لاستفسار التأجير 1 | boolean | [LeaseInquirySettings L187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:187>) | معلن |
| limoQuotationSettings | `contactPersonName` | اسم الشخص المسؤول | boolean | [LimoQuotationSettings L191](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:191>) | معلن |
| limoQuotationSettings | `paymentMethod` | طريقة الدفع | boolean | [LimoQuotationSettings L192](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:192>) | معلن |
| limoQuotationSettings | `paymentTerms` | شروط الدفع | boolean | [LimoQuotationSettings L193](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:193>) | معلن |
| limoQuotationSettings | `pickUpDateTime` | تاريخ ووقت الاستلام | boolean | [LimoQuotationSettings L194](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:194>) | معلن |
| limoQuotationSettings | `dropOffDateTime` | تاريخ ووقت التسليم | boolean | [LimoQuotationSettings L195](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/fields.ts:195>) | معلن |

<a id="keys-notificationssettingsmodel"></a>

## الإشعارات · notificationsSettingsModel

[notificationsSettingsModel](SETTINGS_MASTER_MATRIX.md#set-notificationssettingsmodel) · 12 سجلًا · [مرجع](../NOTIFICATIONS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| CheckCardSetting | `emailOnAgreementOpening` | — | boolean | [CheckCardSetting L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:11>) | معلن |
| CheckCardSetting | `emailOnAgreementClosing` | — | boolean | [CheckCardSetting L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:12>) | معلن |
| CheckCardSetting | `emailCheckCard` | — | boolean | [CheckCardSetting L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:13>) | معلن |
| CheckCardSetting | `emailAlerts` | — | boolean | [CheckCardSetting L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:14>) | معلن |
| RentalBookingNotification | `action` | — | BookingActionEnum | [RentalBookingNotification L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:18>) | معلن |
| RentalBookingNotification | `sendToCustomer` | — | boolean | [RentalBookingNotification L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:19>) | معلن |
| RentalBookingNotification | `sendToAdmin` | — | boolean | [RentalBookingNotification L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:20>) | معلن |
| RentalBookingNotification | `emailNotification` | — | boolean | [RentalBookingNotification L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:21>) | معلن |
| WhatsAppSetting | `whatsAppUtilityTemplates` | — | boolean | [WhatsAppSetting L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:25>) | معلن |
| NotificationRecipients | `checkCardCc` | — | string &#124; null | [NotificationRecipients L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:29>) | معلن |
| NotificationRecipients | `rentalBookingCcEmails` | — | string &#124; null | [NotificationRecipients L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:30>) | معلن |
| NotificationRecipients | `serviceBookingAdminEmails` | — | string &#124; null | [NotificationRecipients L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/notifications.ts:31>) | معلن |

<a id="keys-paymentgatewaysetting"></a>

## بوابة الدفع · paymentGatewaySetting

[paymentGatewaySetting](SETTINGS_MASTER_MATRIX.md#set-paymentgatewaysetting) · 4 سجلًا · [مرجع](../PAYMENT_GATEWAY_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| PaymentGatewaySettingsFields | `bookingPluginPaymentMethod` | — | string | [PaymentGatewaySettingsFields L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/payment-gateway-setting.ts:2>) | معلن |
| PaymentGatewaySettingsFields | `publicKey` | — | string | [PaymentGatewaySettingsFields L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/payment-gateway-setting.ts:3>) | معلن |
| PaymentGatewaySettingsFields | `paymentLink` | — | string | [PaymentGatewaySettingsFields L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/payment-gateway-setting.ts:4>) | معلن |
| PaymentGatewaySettingsSave | `secretKey` | — | string | [PaymentGatewaySettingsSave L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/payment-gateway-setting.ts:12>) | معلن |

<a id="keys-approvallevel"></a>

## سياسات الموافقة · approvalLevel

[approvalLevel](SETTINGS_MASTER_MATRIX.md#set-approvallevel) · 8 سجلًا · [مرجع](../ERP_APPROVAL_CURRENT_STATE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| ApprovalPolicySave | `enabled` | — | boolean | [ApprovalPolicySave L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:40>) | معلن |
| ApprovalPolicySave | `levels` | — | ApprovalPolicyLevel[] | [ApprovalPolicySave L42](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:42>) | معلن |
| ApprovalPolicyLevel | `order` | — | number | [ApprovalPolicyLevel L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:24>) | معلن |
| ApprovalPolicyLevel | `name` | — | string | [ApprovalPolicyLevel L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:25>) | معلن |
| ApprovalPolicyLevel | `userId` | — | number &#124; null | [ApprovalPolicyLevel L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:26>) | معلن |
| ApprovalPolicyLevel | `roleId` | — | number &#124; null | [ApprovalPolicyLevel L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:27>) | معلن |
| ApprovalPolicyLevel | `userIds` | — | number[] | [ApprovalPolicyLevel L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:28>) | معلن |
| ApprovalPolicyLevel | `roleIds` | — | number[] | [ApprovalPolicyLevel L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/models/document-approval-workflow.ts:29>) | معلن |

<a id="keys-formsandfields"></a>

## النماذج والحقول · formsAndFields

[formsAndFields](SETTINGS_MASTER_MATRIX.md#set-formsandfields) · 8 سجلًا · [مرجع](../FORMS_AND_FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| FormConfigurationChanges | `mandatoryFields` | — | Record<string, boolean> | [FormConfigurationChanges L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:28>) | معلن |
| FormConfigurationChanges | `additionalFields` | — | Record<string, boolean> | [FormConfigurationChanges L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:29>) | معلن |
| FormConfigurationChanges | `documents` | — | Record<string, boolean> | [FormConfigurationChanges L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:30>) | معلن |
| FormConfigurationChanges | `documentOrder` | — | string[] | [FormConfigurationChanges L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:32>) | معلن |
| FormFieldSetting | `fieldName` | — | string | [FormFieldSetting L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:10>) | معلن |
| FormFieldSetting | `isEnabled` | — | boolean | [FormFieldSetting L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:11>) | معلن |
| FormDocumentSetting | `documentType` | — | string | [FormDocumentSetting L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:16>) | معلن |
| FormDocumentSetting | `isRequired` | — | boolean | [FormDocumentSetting L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/services/forms-fields.service.ts:17>) | معلن |

<a id="keys-vehicleexpenses"></a>

## مصروفات المركبات · vehicleExpenses

[vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) · 1 سجلًا · [مرجع](../VEHICLE_EXPENSE_REPORT_ACCOUNT_SELECTION_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| VehicleExpenseSettingsSave | `accountIds` | — | number[] | [VehicleExpenseSettingsSave L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/vehicle-expense-settings.ts:8>) | معلن |

<a id="keys-workshopsetting"></a>

## الورشة · workshopSetting

[workshopSetting](SETTINGS_MASTER_MATRIX.md#set-workshopsetting) · 14 سجلًا · [مرجع](../WORKSHOP_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| WorkshopSettingDTO | `selectedJobTypes` | — | JobType[] | [WorkshopSettingDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:4>) | معلن |
| WorkshopSettingDTO | `insteadOfItemsSelectionAllowAnyItemName` | — | boolean | [WorkshopSettingDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:5>) | معلن |
| WorkshopSettingDTO | `externalWorkshopChargesInJC` | — | boolean | [WorkshopSettingDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:6>) | معلن |
| WorkshopSettingDTO | `allowClosedJobsInBillings` | — | boolean | [WorkshopSettingDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:7>) | معلن |
| WorkshopSettingDTO | `generateJobInvoiceInRoundedDecimal` | — | boolean | [WorkshopSettingDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:8>) | معلن |
| WorkshopSettingDTO | `insuranceInvoiceNumberInInsuranceJobDetailReport` | — | boolean | [WorkshopSettingDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:9>) | معلن |
| WorkshopSettingDTO | `allowEditJobType` | — | boolean | [WorkshopSettingDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:10>) | معلن |
| WorkshopSettingDTO | `forwardVehicleDetailsFromStockIRToPR` | — | boolean | [WorkshopSettingDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:11>) | معلن |
| WorkshopSettingDTO | `duplicateChassisNumberAlertOnJobCard` | — | boolean | [WorkshopSettingDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:12>) | معلن |
| WorkshopSettingDTO | `attachCostCenterInJournalAndWorkshopInvoiceOnJobClosing` | — | boolean | [WorkshopSettingDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:13>) | معلن |
| WorkshopSettingDTO | `itemPriceBasedOnLastPurchase` | — | boolean | [WorkshopSettingDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:14>) | معلن |
| WorkshopSettingDTO | `marginPercentage` | — | number | [WorkshopSettingDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:15>) | معلن |
| WorkshopSettingDTO | `reapplyUnitPriceInJobCardWhileIssuingItem` | — | boolean | [WorkshopSettingDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:16>) | معلن |
| WorkshopSettingDTO | `makeItemPriceEditable` | — | boolean | [WorkshopSettingDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/workshop.ts:17>) | معلن |

<a id="keys-brokersetting"></a>

## الوسيط · brokerSetting

[brokerSetting](SETTINGS_MASTER_MATRIX.md#set-brokersetting) · 3 سجلًا · [مرجع](../BROKER_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| BrokerDTO | `brokerContactGroupId` | — | number &#124; null | [BrokerDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/broker.ts:2>) | معلن |
| BrokerDTO | `showDriverNameAndDetailInsteadOfCustomer` | — | boolean | [BrokerDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/broker.ts:3>) | معلن |
| BrokerDTO | `hideRatesIfCustomerIsBroker` | — | boolean | [BrokerDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/broker.ts:4>) | معلن |

<a id="keys-nationidformat"></a>

## تنسيق الهوية · nationIDFormat

[nationIDFormat](SETTINGS_MASTER_MATRIX.md#set-nationidformat) · 2 سجلًا · [مرجع](../NATIONAL_ID_FORMAT_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| NationalIdFormatRow | `countryId` | — | number | [NationalIdFormatRow L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/nation-id-format.ts:2>) | معلن |
| NationalIdFormatRow | `format` | — | string | [NationalIdFormatRow L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/nation-id-format.ts:3>) | معلن |

<a id="keys-directdebitauthorizationsetting"></a>

## الخصم المباشر · directDebitAuthorizationSetting

[directDebitAuthorizationSetting](SETTINGS_MASTER_MATRIX.md#set-directdebitauthorizationsetting) · 8 سجلًا · [مرجع](../DDA_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| DdaDTO | `ddaNo` | — | string | [DdaDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:2>) | معلن |
| DdaDTO | `credit` | — | string | [DdaDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:3>) | معلن |
| DdaDTO | `date` | — | string | [DdaDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:4>) | معلن |
| DdaDTO | `description` | — | string | [DdaDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:5>) | معلن |
| DdaDTO | `ddaNoRequired` | — | boolean | [DdaDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:6>) | معلن |
| DdaDTO | `creditRequired` | — | boolean | [DdaDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:7>) | معلن |
| DdaDTO | `dateRequired` | — | boolean | [DdaDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:8>) | معلن |
| DdaDTO | `descriptionRequired` | — | boolean | [DdaDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/DDA.ts:9>) | معلن |

<a id="keys-apikeysetting"></a>

## مفاتيح الربط والبيانات التجريبية · apiKeySetting

[apiKeySetting](SETTINGS_MASTER_MATRIX.md#set-apikeysetting) · 5 سجلًا · [مرجع](../SETTINGS_CONSUMPTION_IMPACT_ANALYSIS.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| ApiKeyDTO | `googleMapApiKey` | — | string | [ApiKeyDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/apiKey.ts:2>) | معلن |
| MockDataSettings | `showButton` | — | boolean | [MockDataSettings L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/components/mock-data/mock-data.models.ts:23>) | معلن |
| MockDataSettings | `showPreview` | — | boolean | [MockDataSettings L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/components/mock-data/mock-data.models.ts:23>) | معلن |
| MockDataSettings | `showConfirmation` | — | boolean | [MockDataSettings L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/components/mock-data/mock-data.models.ts:23>) | معلن |
| MockData | `apiKey` | — | إدخال سري | [MockData L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/components/mock-data/deepseek-settings.component.html:25>) | معلن |

<a id="keys-enterprisedashboard"></a>

## لوحة الإدارة · enterpriseDashboard

[enterpriseDashboard](SETTINGS_MASTER_MATRIX.md#set-enterprisedashboard) · 5 سجلًا · [مرجع](../ENTERPRISE_DASHBOARD_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| EnterpriseDashboardSettings | `hideExpiredPreAuthDeposits` | — | boolean | [EnterpriseDashboardSettings L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/enterprise-dashboard-settings.ts:2>) | معلن |
| EnterpriseDashboardSettings | `useChargesCalculatorForGridDays` | — | boolean | [EnterpriseDashboardSettings L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/enterprise-dashboard-settings.ts:3>) | معلن |
| EnterpriseDashboardSettings | `showParkingChargesInAgreementDashboard` | — | boolean | [EnterpriseDashboardSettings L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/enterprise-dashboard-settings.ts:4>) | معلن |
| EnterpriseDashboardSettings | `showContactNumberInGrid` | — | boolean | [EnterpriseDashboardSettings L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/enterprise-dashboard-settings.ts:5>) | معلن |
| EnterpriseDashboardSettings | `showDriverInAgreementDashboard2` | — | boolean | [EnterpriseDashboardSettings L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/enterprise-dashboard-settings.ts:6>) | معلن |

<a id="keys-hrmsetting"></a>

## الموارد البشرية المختصرة · hrmSetting

[hrmSetting](SETTINGS_MASTER_MATRIX.md#set-hrmsetting) · 3 سجلًا · [مرجع](../HRM_CURRENT_STATE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| HrmDTO | `isBusinessUnitsWisePayrollProcess` | — | boolean | [HrmDTO L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/hrm.ts:2>) | راجع [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14) |
| HrmDTO | `isPreviousMonthSalesCommissionForPayrollProcess` | — | boolean | [HrmDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/hrm.ts:3>) | راجع [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14) |
| HrmDTO | `isPreviousMonthOvertimeForPayrollProcess` | — | boolean | [HrmDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/hrm.ts:4>) | معلن |

<a id="keys-agreementdocument"></a>

## مستندات العقود · agreementDocument

[agreementDocument](SETTINGS_MASTER_MATRIX.md#set-agreementdocument) · 3 سجلًا · [مرجع](../AGREEMENT_DOCUMENT_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| AgreementDocumentDTO | `name` | — | string | [AgreementDocumentDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/agreement-document.ts:3>) | معلن |
| AgreementDocumentDTO | `isRequired` | — | boolean | [AgreementDocumentDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/agreement-document.ts:4>) | معلن |
| AgreementDocumentDTO | `printWithInvoice` | — | boolean | [AgreementDocumentDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/models/agreement-document.ts:5>) | معلن |

<a id="keys-accountsetting"></a>

## تصنيف الحسابات · AccountSetting

[AccountSetting](SETTINGS_MASTER_MATRIX.md#set-accountsetting) · 11 سجلًا · [مرجع](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| AccountTypeDefinitionInput | `name` | — | string | [AccountTypeDefinitionInput L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-type-definition.ts:23>) | معلن |
| AccountTypeDefinitionInput | `nameLocalized` | — | string &#124; null | [AccountTypeDefinitionInput L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-type-definition.ts:24>) | معلن |
| AccountTypeDefinitionInput | `kind` | — | AccountTypeKind | [AccountTypeDefinitionInput L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-type-definition.ts:25>) | معلن |
| AccountTypeDefinitionInput | `accountSubGroupId` | — | number &#124; null | [AccountTypeDefinitionInput L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-type-definition.ts:26>) | معلن |
| AccountGroupInput | `name` | — | string | [AccountGroupInput L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:23>) | معلن |
| AccountGroupInput | `nameLocalized` | — | string &#124; null | [AccountGroupInput L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:24>) | معلن |
| AccountGroupInput | `category` | — | AccountCategory | [AccountGroupInput L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:25>) | معلن |
| AccountSubGroupInput | `name` | — | string | [AccountSubGroupInput L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:29>) | معلن |
| AccountSubGroupInput | `nameLocalized` | — | string &#124; null | [AccountSubGroupInput L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:30>) | معلن |
| AccountSubGroupInput | `accountGroupId` | — | number | [AccountSubGroupInput L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:31>) | معلن |
| AccountSubGroupInput | `reportSubGroup` | — | number | [AccountSubGroupInput L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/models/account-classification.ts:32>) | معلن |

<a id="keys-billsettings"></a>

## فواتير الموردين · BillSettings

[BillSettings](SETTINGS_MASTER_MATRIX.md#set-billsettings) · 2 سجلًا · [مرجع](../Authorization/BILL_SETTINGS_EDITOR_ACCESS_HANDOFF.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| BillSettingsCreateDTO | `costCenterRequired` | — | boolean | [BillSettingsCreateDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/models/create.ts:3>) | معلن |
| BillSettingsCreateDTO | `customFieldOneIsMandatoryInBill` | — | boolean | [BillSettingsCreateDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/models/create.ts:4>) | معلن |

<a id="keys-leasecostsetting"></a>

## تكلفة التأجير الطويل · LeaseCostSetting

[LeaseCostSetting](SETTINGS_MASTER_MATRIX.md#set-leasecostsetting) · 9 سجلًا · [مرجع](../LEASE_COST_SETTING_DISCOVERY_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| LeaseCostSettingCreateDTO | `makeAndModelId` | — | number | [LeaseCostSettingCreateDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:4>) | معلن |
| LeaseCostSettingCreateDTO | `markUpPercent` | — | number | [LeaseCostSettingCreateDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:5>) | معلن |
| LeaseCostSettingCreateDTO | `vehicleCost` | — | number | [LeaseCostSettingCreateDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:6>) | معلن |
| LeaseCostSettingCreateDTO | `leaseCostSettingItems` | — | LeaseCostSettingItemCreateDTO[] | [LeaseCostSettingCreateDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:7>) | معلن |
| LeaseCostSettingItemCreateDTO | `costParameterId` | — | number | [LeaseCostSettingItemCreateDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:11>) | معلن |
| LeaseCostSettingItemCreateDTO | `fromYear` | — | number | [LeaseCostSettingItemCreateDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:12>) | معلن |
| LeaseCostSettingItemCreateDTO | `toYear` | — | number | [LeaseCostSettingItemCreateDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:13>) | معلن |
| LeaseCostSettingItemCreateDTO | `rateType` | — | ChargeRateTypeEnum | [LeaseCostSettingItemCreateDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:14>) | معلن |
| LeaseCostSettingItemCreateDTO | `rate` | — | number | [LeaseCostSettingItemCreateDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/models/create.ts:15>) | معلن |

<a id="keys-linkaccounts"></a>

## ربط الحسابات · LinkAccounts

[LinkAccounts](SETTINGS_MASTER_MATRIX.md#set-linkaccounts) · 6 سجلًا · [مرجع](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| LinkAccountsUpsertDTO | `type` | — | number | [LinkAccountsUpsertDTO L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:67>) | معلن |
| LinkAccountsUpsertDTO | `value` | — | number &#124; null | [LinkAccountsUpsertDTO L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:68>) | معلن |
| LinkAccountsUpsertDTO | `accountId` | — | number &#124; null | [LinkAccountsUpsertDTO L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:69>) | معلن |
| LinkAccountsUpsertDTO | `subType` | — | number &#124; null | [LinkAccountsUpsertDTO L70](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:70>) | معلن |
| LinkAccountsUpsertDTO | `jobType` | — | number &#124; null | [LinkAccountsUpsertDTO L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:71>) | معلن |
| LinkAccountsUpsertDTO | `linkSection` | — | number | [LinkAccountsUpsertDTO L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/models/list.ts:72>) | معلن |

<a id="keys-financialreportsettings"></a>

## القوائم المالية · FinancialReportSettings

[FinancialReportSettings](SETTINGS_MASTER_MATRIX.md#set-financialreportsettings) · 20 سجلًا · [مرجع](../Accounts/FINANCIAL_REPORT_SETTINGS_FEATURE_REVIEW.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| FinancialStatementRowInput | `key` | — | string | [FinancialStatementRowInput L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:20>) | معلن |
| FinancialStatementRowInput | `name` | — | string | [FinancialStatementRowInput L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:21>) | معلن |
| FinancialStatementRowInput | `nameLocalized` | — | string &#124; null | [FinancialStatementRowInput L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:22>) | معلن |
| FinancialStatementRowInput | `category` | — | FinancialStatementCategory | [FinancialStatementRowInput L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:23>) | معلن |
| FinancialStatementRowInput | `sortOrder` | — | number | [FinancialStatementRowInput L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:24>) | معلن |
| FinancialStatementRowInput | `isEnabled` | — | boolean | [FinancialStatementRowInput L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:25>) | معلن |
| FinancialStatementRowInput | `groupIds` | — | number[] | [FinancialStatementRowInput L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:26>) | معلن |
| FinancialStatementRowInput | `subGroupIds` | — | number[] | [FinancialStatementRowInput L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:27>) | معلن |
| FinancialStatementRowInput | `typeIds` | — | number[] | [FinancialStatementRowInput L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:28>) | معلن |
| CashFlowReportRowInput | `key` | — | string | [CashFlowReportRowInput L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:61>) | معلن |
| CashFlowReportRowInput | `name` | — | string | [CashFlowReportRowInput L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:62>) | معلن |
| CashFlowReportRowInput | `nameLocalized` | — | string &#124; null | [CashFlowReportRowInput L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:63>) | معلن |
| CashFlowReportRowInput | `activity` | — | CashFlowActivity | [CashFlowReportRowInput L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:64>) | معلن |
| CashFlowReportRowInput | `method` | — | CashFlowCalculationMethod | [CashFlowReportRowInput L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:65>) | معلن |
| CashFlowReportRowInput | `sortOrder` | — | number | [CashFlowReportRowInput L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:66>) | معلن |
| CashFlowReportRowInput | `isEnabled` | — | boolean | [CashFlowReportRowInput L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:67>) | معلن |
| CashFlowReportRowInput | `allowedTypeIds` | — | number[] | [CashFlowReportRowInput L68](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:68>) | معلن |
| CashFlowReportRowInput | `accountIds` | — | number[] | [CashFlowReportRowInput L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:69>) | معلن |
| FinancialReportSettingsSave | `cashAccountIds` | — | number[] | [FinancialReportSettingsSave L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:72>) | معلن |
| FinancialReportSettingsSave | `rows` | — | CashFlowReportRowInput[] | [FinancialReportSettingsSave L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/models/settings.ts:72>) | معلن |

<a id="keys-emailtemplates"></a>

## قوالب الرسائل · EmailTemplates

[EmailTemplates](SETTINGS_MASTER_MATRIX.md#set-emailtemplates) · 5 سجلًا · [مرجع](../EMAIL_TEMPLATES_SETTINGS_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| EmailTemplatesDTO | `templateType` | — | number | [EmailTemplatesDTO L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/models/create.ts:3>) | معلن |
| EmailTemplatesDTO | `subject` | — | string | [EmailTemplatesDTO L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/models/create.ts:4>) | معلن |
| EmailTemplatesDTO | `cc` | — | string &#124; null | [EmailTemplatesDTO L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/models/create.ts:5>) | معلن |
| EmailTemplatesDTO | `bcc` | — | string &#124; null | [EmailTemplatesDTO L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/models/create.ts:6>) | معلن |
| EmailTemplatesDTO | `emailBody` | — | string | [EmailTemplatesDTO L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/models/create.ts:7>) | معلن |

<a id="keys-accountlinking"></a>

## ربط حسابات الموارد البشرية · AccountLinking

[AccountLinking](SETTINGS_MASTER_MATRIX.md#set-accountlinking) · 6 سجلًا · [مرجع](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_CONTRACT_FREEZE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| HrmAccountLinkUpsertDTO | `type` | — | number | [HrmAccountLinkUpsertDTO L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:30>) | معلن |
| HrmAccountLinkUpsertDTO | `value` | — | number | [HrmAccountLinkUpsertDTO L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:31>) | معلن |
| HrmAccountLinkUpsertDTO | `accountId` | — | number &#124; null | [HrmAccountLinkUpsertDTO L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:32>) | معلن |
| HrmAccountLinkUpsertDTO | `subType` | — | HrmLedgerRole | [HrmAccountLinkUpsertDTO L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:33>) | معلن |
| HrmAccountLinkUpsertDTO | `jobType` | — | null | [HrmAccountLinkUpsertDTO L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:34>) | معلن |
| HrmAccountLinkUpsertDTO | `linkSection` | — | number | [HrmAccountLinkUpsertDTO L35](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/models/list.ts:35>) | معلن |

<a id="keys-standalone-hrmsetting"></a>

## الموارد البشرية التفصيلية · HrmSetting

[HrmSetting](SETTINGS_MASTER_MATRIX.md#set-standalone-hrmsetting) · 23 سجلًا · [مرجع](../HRM_CURRENT_STATE.md)

| القسم أو النوع | المفتاح | دليل التسمية | النوع المعلن | المصدر | حالة أولية |
| --- | --- | --- | --- | --- | --- |
| HrmSettingSaveDTO | `employerMolPersonalNumber` | — | string &#124; null | [HrmSettingSaveDTO L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:8>) | معلن |
| HrmSettingSaveDTO | `employerBankRoutingCode` | — | string &#124; null | [HrmSettingSaveDTO L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:9>) | معلن |
| HrmSettingSaveDTO | `accountLinkingType` | — | number | [HrmSettingSaveDTO L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:10>) | معلن |
| HrmSettingSaveDTO | `monthDaysCalculationRule` | — | number | [HrmSettingSaveDTO L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:11>) | معلن |
| HrmSettingSaveDTO | `gratuityDaysFirstFiveYears` | — | number | [HrmSettingSaveDTO L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:12>) | معلن |
| HrmSettingSaveDTO | `gratuityDaysAfterFiveYears` | — | number | [HrmSettingSaveDTO L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:13>) | معلن |
| HrmSettingSaveDTO | `salaryItemsForLeaveSalaryCalculation` | — | number[] | [HrmSettingSaveDTO L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:14>) | معلن |
| HrmSettingSaveDTO | `isPreviousMonthOvertimeForPayrollProcess` | — | boolean | [HrmSettingSaveDTO L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:15>) | معلن |
| HrmSettingSaveDTO | `isPreviousMonthSalesCommissionForPayrollProcess` | — | boolean | [HrmSettingSaveDTO L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:16>) | راجع [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14) |
| HrmSettingSaveDTO | `isBusinessUnitsWisePayrollProcess` | — | boolean | [HrmSettingSaveDTO L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:17>) | راجع [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14) |
| HrmSettingSaveDTO | `isDepartmentwiseSalaryPaymentForPayroll` | — | boolean | [HrmSettingSaveDTO L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:18>) | معلن |
| HrmSettingSaveDTO | `isStaffPayrollJournalWithoutContactName` | — | boolean | [HrmSettingSaveDTO L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:19>) | معلن |
| HrmSettingSaveDTO | `isShowDeleteOptionForApprovedLeave` | — | boolean | [HrmSettingSaveDTO L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:20>) | معلن |
| HrmSettingSaveDTO | `isShowNormalHolidayOvertimeHoursInProcessedPayroll` | — | boolean | [HrmSettingSaveDTO L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:21>) | معلن |
| HrmSettingSaveDTO | `enableAttendanceDeductions` | — | boolean | [HrmSettingSaveDTO L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:22>) | معلن |
| HrmSettingSaveDTO | `maxRegularizationsPerMonth` | — | number &#124; null | [HrmSettingSaveDTO L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:23>) | معلن |
| HrmSettingSaveDTO | `lateArrivalGracePeriodMinutes` | — | number &#124; null | [HrmSettingSaveDTO L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:24>) | معلن |
| HrmSettingSaveDTO | `payrollCutoffDay` | — | number &#124; null | [HrmSettingSaveDTO L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:25>) | معلن |
| HrmSettingSaveDTO | `minimumOvertimeMinutesPerDay` | — | number &#124; null | [HrmSettingSaveDTO L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:26>) | معلن |
| HrmSettingSaveDTO | `payStructure` | — | HrmPayStructureItem[] | [HrmSettingSaveDTO L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:27>) | معلن |
| HrmPayStructureItem | `section` | — | number | [HrmPayStructureItem L2](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:2>) | معلن |
| HrmPayStructureItem | `salaryItemType` | — | number | [HrmPayStructureItem L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:3>) | معلن |
| HrmPayStructureItem | `formula` | — | string &#124; null | [HrmPayStructureItem L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/models/create.ts:4>) | معلن |
