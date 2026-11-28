# فهرس حقول الإعدادات وأقسامها

تاريخ اللقطة المصدرية: ١ نوفمبر ٢٠٢٦. يُقرأ مع [شرح الاستخدام](README.md).
هذا جرد للحقول المعلنة ومجموعات العرض، وليس إثباتًا لتفعيلها في شاشات الأعمال.
الأسماء المعروضة من مفردات التطبيق الحالية؛ مفاتيح الأنواع والحقول ثابتة كما في المصدر.
تراجع المجالات الرقمية والمالية من أصحابها، ولا يصنف هذا الجرد كل رقم ككمية.

## صفحة الإعدادات العامة

المسار:

`/Settings/common`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/common/common.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| general | timeZone | المنطقة الزمنية | اختيار |
| general | dateFormat | تنسيق التاريخ | اختيار |
| general | tenantLoginTimeout | وقت انتهاء الجلسة | رقمي — يصنف حسب المجال |
| general | currencyCode | رمز العملة | نص/قيمة بحسب العقد |
| general | currencyName | العملة | نص/قيمة بحسب العقد |
| general | decimalCurrencyName | العملة العشرية | نص/قيمة بحسب العقد |
| general | autoCalculateAmountInWords | تحويل الرقم إلى كلمات | منطقي |
| general | currencyDecimals | عدد ارقام العملة | رقمي — يصنف حسب المجال |
| general | mergeEnglishAndArabicDescriptionAndLocationInDownloadingTamm | دمج الوصف والموقع باللغتين العربية والإنجليزية عند تنزيل ملف تم | منطقي |
| general | warningOnChangingBranch | إظهار تنبيه عند تغيير الفرع | منطقي |
| general | doNotAddDashInVoucherNo | عدم إضافة شرطة في رقم السند | منطقي |
| general | enableAdditionalNotesField | تفعيل حقل ملاحظات إضافية | منطقي |
| general | importVoucherLinesWithTax | استيراد بنود السندات مع الضريبة | منطقي |
| general | creditCardLast4Digits | آخر 4 أرقام من بطاقة الائتمان | منطقي |
| general | isPoNoMandatoryForComapnyIn | رقم أمر الشراء إلزامي لشركة | منطقي |
| general | enableCostCenterGroup2 | تفعيل مجموعة مركز التكلفة 2 | منطقي |
| general | disableTollsAndFinesDownloading | إيقاف تنزيل رسوم الطرق والغرامات | منطقي |
| general | allowZeroChargesInMisc | السماح برسوم صفرية في الفواتير المتنوعة | منطقي |
| general | showUnallocatedAmountInReceivableAgeAnalysis | إظهار المبالغ غير المخصصة في تقرير أعمار الذمم المدينة | منطقي |
| general | editEmiInterest | تعديل فائدة الأقساط (EMI) | منطقي |
| general | doNotAllowDiscountInPo | عدم السماح بالخصم في أمر الشراء | منطقي |
| general | autoFixedDecimalRounding | تقريب تلقائي للكسور العشرية الثابتة | منطقي |
| general | showYearFilterInDateRange | إظهار فلتر السنة في نطاق التاريخ | منطقي |
| general | showOnlyDueVouchersBasedOnCreditPeriod | إظهار السندات المستحقة فقط بناءً على فترة الائتمان | منطقي |
| tax | taxPercentage | نسبة الضريبة | رقمي — يصنف حسب المجال |
| tax | allPricesWithoutTax | إضافة الضريبة | منطقي |
| tax | taxInclusion | تضمين الضريبة | منطقي |
| tax | isTaxOptional | ضريبة اختيارية | منطقي |
| rental | dailyRateFromDays | من الأيام | رقمي — يصنف حسب المجال |
| rental | dailyRateToDays | إلى الأيام | رقمي — يصنف حسب المجال |
| rental | weeklyRateFromDays | من الأيام | رقمي — يصنف حسب المجال |
| rental | weeklyRateToDays | إلى الأيام | رقمي — يصنف حسب المجال |
| rental | youngDriverExperienceYears | سنوات الخبرة | رقمي — يصنف حسب المجال |
| rental | ageLessThanYears | العمر أقل من عدد سنوات محدد | رقمي — يصنف حسب المجال |
| rental | halfDaySlab1Fom | النصف اليوم 1 من | اختيار |
| rental | halfDaySlab1To | النصف اليوم 1 إلى | اختيار |
| rental | halfDaySlab2Fom | النصف اليوم 2 من | اختيار |
| rental | halfDaySlab2To | النصف اليوم 2 إلى | اختيار |
| rental | weekEndDay1 | النهايات الأسبوعية 1 | اختيار |
| rental | weekEndDay2 | النهايات الأسبوعية 2 | اختيار |
| rental | mixWeekEnds | مزيج نهايات الأسبوع | منطقي |
| rental | weekEndKMsLimit | حد مسافة نهاية الأسبوع | رقمي — يصنف حسب المجال |
| rental | isLeftHandDriving | القيادة من اليمين | منطقي |
| rental | showDamagesPicturesOnCheckCard | عرض صورة الأضرار على البطاقة | منطقي |
| rental | enableManualAgreementNoField | تمكين إدخال رقم العقد يدويًا | منطقي |
| rental | enablePickAndDropLocationInAgreement | تفعيل موقع الاستلام والتسليم في العقد | منطقي |
| rental | takeSignatureOnAgreementOpenedWebCreated | أخذ التوقيع عند فتح العقد المُنشأ من الويب | منطقي |
| rental | enableLocationDetailsInMovements | تفعيل تفاصيل الموقع في الحركات | منطقي |
| rental | enableFutureAgreementCheckOut | تفعيل خاصية إتمام عملية الشراء بموجب الاتفاقية المستقبلية | منطقي |
| rental | weeklyAgreementChargedMinimumOneWeek | العقد الأسبوعي يُحتسب بحد أدنى أسبوع واحد | منطقي |
| rental | doNotAllowAgreementCreationIfDocumentsAreExpired | عدم السماح بإنشاء عقد إذا كانت المستندات منتهية | منطقي |
| rental | doNotAllowRentalAgreementCreationIfNoDocumentsAttached | عدم السماح بإنشاء عقد إيجار إذا لم تُرفق المستندات | منطقي |
| rental | calculateAndShowAgreementChargesTillNow | حساب وعرض رسوم العقد حتى الآن | منطقي |
| rental | enableTermsAndConditionsOnAgreementCheckOut | تفعيل الشروط والأحكام عند إنهاء العقد | منطقي |
| rental | kmsConfirmationPopupOnCheckIn | نافذة تأكيد الكيلومترات عند تسجيل الدخول | منطقي |
| rental | createLeaseAgreementByWizard | إنشاء عقد تأجير عن طريق المعالج | منطقي |
| rental | dontAllowCheckInWithZeroKms | عدم السماح بتسجيل الدخول بكيلومترات صفر | منطقي |
| rental | disableKmInOutAndDriversInAgreement | إيقاف إدخال/إخراج الكيلومترات والسائقين في العقد | منطقي |
| rental | agreementAutoEndDate | تعيين تاريخ انتهاء العقد تلقائيًا | منطقي |
| rental | allowComplimentaryAgreement | السماح بعقد مجاني/مجاملة | منطقي |
| rental | showCustomFieldForCheckOutAndCheckInMovement | إظهار الحقل المخصص في حركة الخروج والدخول | منطقي |
| rental | showCustomField3InMovement | إظهار الحقل المخصص 3 في الحركة | منطقي |
| rental | selectToBranchInNrtMovement | اختيار الفرع في حركة NRT | منطقي |
| rental | displayExtendedAgreementDetailsInLogAndExportRentalLease | عرض تفاصيل العقد الموسعة في السجل والتصدير (إيجار/تأجير تمويلي) | منطقي |
| rental | custodyMovementDueAmountLimit | قيمة الحد الادنى للحركة | نص/قيمة بحسب العقد |
| rental | enableWeeklyMonthlyRental | إضافة الإيجار الأسبوعي/الشهري | منطقي |
| rental | rentalGracePeriodIndividualMinutes | فترة إجازة الإيجار الفردي | رقمي — يصنف حسب المجال |
| rental | rentalGracePeriodCompanyMinutes | فترة إجازة الإيجار الشركة | رقمي — يصنف حسب المجال |
| rental | enableHourlyRental | إضافة الإيجار الساعة | منطقي |
| rental | generateDailyInvoiceForDailyAgreement | إضافة إنشاء الفاتورة اليومية للإيجار اليومي | منطقي |
| rental | applyTaxOnTollFineParkingSurchargeForTaxExemptedCustomers | تطبيق الضريبة على رسوم التحصيلات والغرامة والشاحنات | منطقي |
| rental | allowInvoiceMergingOnToDate | إضافة إمكانية تطبيق الضريبة على رسوم التحصيلات والغرامة والشاحنات | منطقي |
| invoicing | monthlyInvoicesIndividualsRule | قاعدة الفواتير الشهرية للأفراد | اختيار |
| invoicing | monthlyInvoicesCompaniesRule | قاعدة الفواتير الشهرية للشركات | اختيار |
| invoicing | monthlyInvoicesIndividualsType | نوع الفواتير الشهرية للأفراد | اختيار |
| invoicing | monthlyInvoicesCompaniesType | نوع الفواتير الشهرية للشركات | اختيار |
| invoicing | leaseInvoicesIndividualsRule | قاعدة فواتير عقود الإيجار للأفراد | اختيار |
| invoicing | leaseInvoicesCompaniesRule | قاعدة فواتير عقود الإيجار للشركات | اختيار |
| invoicing | leaseInvoicesIndividualsType | نوع فواتير عقود الإيجار للأفراد | اختيار |
| invoicing | leaseInvoicesCompaniesType | نوع فواتير عقود الإيجار للشركات | اختيار |
| invoicing | generateWeeklyInvoicesForWeeklyAgreementsIndividuals | إضافة إنشاء الفاتورة الأسبوعية للإيجار الأسبوعي الفردي | منطقي |
| invoicing | generateWeeklyInvoicesForWeeklyAgreementsCompanies | إضافة إنشاء الفاتورة الأسبوعية للإيجار الأسبوعي الشركة | منطقي |
| invoicing | defaultInvoicingRuleForWeeklyInvoicesIndividuals | قاعدة الفوترة الافتراضية للفرد | اختيار |
| invoicing | defaultInvoicingRuleForWeeklyInvoicesCompanies | قاعدة الفوترة الافتراضية للشركات التي تصدر فواتير أسبوعية | اختيار |
| invoicing | enableCustomerWiseSettingForMonthlyInvoicing | تفعيل إعدادات العميل للفواتير الشهرية | منطقي |
| invoicing | receiptOnScreenAllocationWithTypesOfCharges | إيصال على الشاشة تخصيص مع أنواع الرسوم | منطقي |
| invoicing | receiptOnScreenAllocationWithReceivables | تخصيص الإيصالات على الشاشة مع التحصيلات | منطقي |
| invoicing | useRentalInvoicingRuleForWeeklyInvoicesIndividuals | استخدام قاعدة فواتير عقود الإيجار للأفراد | منطقي |
| invoicing | useRentalInvoicingRuleForWeeklyInvoicesCompanies | استخدام قاعدة فواتير عقود الإيجار للشركات | منطقي |
| invoicing | invoicingCutoffDate | تاريخ إغلاق الفاتورة | تاريخ/وقت |
| invoicing | ddaReceiptsPaymentMethods | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| invoicing | makeReceiptDepositOptionalInAdvanceTaxInvoice | جعل عربون الإيصال اختياريًا في فاتورة الضريبة المقدمة | منطقي |
| invoicing | showDescriptionForAtiAllocationInInvoice | عرض الوصف لتوزيع ATI في الفاتورة | منطقي |
| invoicing | addDamageChargesAndInvoiceableCheckboxOnAccidentModule | إضافة رسوم الأضرار وخيار قابل للفوترة في وحدة الحوادث | منطقي |
| invoicing | generateAdvanceTaxInvoiceFromAdvanceTaxReceipt | إنشاء فاتورة ضريبية مقدمة من إيصال الضريبة المقدمة | منطقي |
| invoicing | allowAssetSaleInvoiceCreationDateAsAssetDisposalDate | اعتبار تاريخ إنشاء فاتورة بيع الأصل هو تاريخ التخلص من الأصل | منطقي |
| invoicing | createMultipleBillsOnPurchaseOrder | إنشاء عدة فواتير على أمر الشراء | منطقي |
| invoicing | doNotGenerateInvoiceOnAgreementClosing | عدم إنشاء فاتورة عند إغلاق العقد | منطقي |
| invoicing | generateDailyInvoiceForAnyPeriod | إنشاء فاتورة يومية لأي فترة | منطقي |
| invoicing | agreementReceiptAllocateOnlyWithAgreementInvoices | تخصيص إيصال العقد مع فواتير العقد فقط | منطقي |
| invoicing | autoApproveAllBillsExceptFineBills | اعتماد جميع الفواتير تلقائيًا ما عدا فواتير الغرامات | منطقي |
| invoicing | autoFetchUnitPriceInPoFromLastSupplierPurchaseBasedOnGrn | جلب سعر الوحدة في أمر الشراء تلقائيًا من آخر شراء للمورد بناءً على إشعار الاستلام | منطقي |
| invoicing | purchaseAndSalesHistoryInPurchaseOrder | عرض سجل المشتريات والمبيعات في أمر الشراء | منطقي |
| invoicing | enableFutureInvoicing | تفعيل الفوترة المستقبلية | منطقي |
| invoicing | taxPercentageInBillAndJvImport | نسبة الضريبة في الفاتورة واستيراد قيود اليومية | منطقي |
| invoicing | setBillDateAsCurrentDate | تعيين تاريخ الفاتورة كتاريخ اليوم | منطقي |
| invoicing | manuallyDateChangeInFineBillGeneration | تغيير التاريخ يدويًا عند إنشاء فاتورة الغرامة | منطقي |
| invoicing | selectChargesTypeInMiscInvoice | اختيار نوع الرسوم في الفاتورة المتنوعة | منطقي |
| invoicing | deleteFineBills | حذف فواتير الغرامات | منطقي |
| invoicing | importAndAttachPoInBill | استيراد وإرفاق أمر الشراء في الفاتورة | منطقي |
| invoicing | grnAsFinancialVoucher | اعتبار إشعار استلام البضاعة سندًا ماليًا | منطقي |
| invoicing | branchWiseInvoicing | إصدار الفواتير على مستوى الفروع | منطقي |
| invoicing | allowQuantityAndRateColumnInMiscInvoice | السماح بعمود الكمية والسعر في الفاتورة المتنوعة | منطقي |
| invoicing | generalBillQuantityPriceBasedOnPo | كمية/سعر الفاتورة العامة بناءً على أمر الشراء | منطقي |
| payments | doNotShowUnapprovedPdc | عدم إظهار شيكات مؤجلة غير معتمدة | منطقي |
| payments | allowResubmitOnChequeReceivables | السماح بإعادة التقديم في شيكات العملاء | منطقي |
| payments | showAllTypeOfPaymentsInCashDeposits | إظهار جميع أنواع المدفوعات في الإيداعات النقدية | منطقي |
| payments | allowPartialRefund | السماح باسترداد جزئي | منطقي |
| payments | addPaymentInCreditCardBankTransfer | إضافة دفعة في تحويل بطاقة الائتمان/البنك | منطقي |
| payments | enableCurrentPreviousDatedChequeDirectlyToBank | تمكين تحويل الشيكات المؤرخة الحالية/السابقة مباشرة إلى البنك | منطقي |
| payments | enableCurrentPreviousDatedChequePayableDirectlyToBank | تمكين الشيكات الحالية/السابقة المستحقة مباشرة للبنك | منطقي |
| payments | doNotAllowReceiptCreationWithoutAgreement | لا يُسمح بإنشاء إيصال بدون اتفاقية | منطقي |
| payments | allowReceiptOnScreenAllocationPartially | الإيصالات على الشاشة تخصيصًا جزئيًا | منطقي |
| payments | allowSupplierPaymentOnScreenAllocationPartially | الدفعات على الشاشة تخصيصًا جزئيًا | منطقي |
| payments | allowOverAllocationForCreditNotesReceipts | السماح بتخصيص زائد لإشعارات وأذون الخصم | منطقي |
| payments | showAllocationsInCreditNote | عرض التخصيصات في إشعار الخصم | منطقي |
| payments | agreementStartDateAsAdvanceReceiptAndDepositDate | اعتبار تاريخ بداية العقد كتاريخ استلام وإيداع مقدّم | منطقي |
| payments | doNotAllowDuplicateChequeNumberInReceiptsAndPayments | عدم السماح بتكرار رقم الشيك في الإيصالات والمدفوعات | منطقي |
| payments | showAgreementInReceipt | إظهار رقم/بيانات العقد في الإيصال | منطقي |
| payments | autoSplitChargesForBroker | تقسيم الرسوم تلقائيًا للوسيط | قائمة |
| customers | selectCustomerFromList | اختيار العميل من القائمة | منطقي |
| customers | salesPersonMandatoryInCustomerWhileOpeningRentalAgreement | الموظف مطلوب في العميل أثناء فتح الاتفاقية | منطقي |
| customers | salesPersonSelectionInsteadOfSearching | اختيار مسؤول المبيعات بدلًا من البحث | منطقي |
| customers | takeSignatureOnAgreementOpeningInMobileApp | أخذ التوقيع عند فتح العقد في تطبيق الجوال | منطقي |
| customers | dontAllowToSaveCustomerWithExpiryDocument | عدم السماح بحفظ العميل إذا كانت المستندات منتهية | منطقي |
| customers | customizeRevenueLinkingForContactGroups | تخصيص ربط الإيراد لمجموعات جهات الاتصال | منطقي |
| customers | useCustomerBranchForVouchers | استخدام فرع العميل لفواتير الورق | منطقي |
| customers | showOnlyStaffForUserContact | إظهار الموظفين فقط في جهات اتصال المستخدم | منطقي |
| customers | showAdvancePhoneNumberInputInContacts | إظهار حقل رقم هاتف متقدّم في جهات الاتصال | منطقي |
| customers | allowOnlyNumericNumberInMobilePhoneOnCustomer | السماح بالأرقام فقط في رقم جوال العميل | منطقي |
| customers | allowGeneralBillOnCustomer | السماح بفاتورة عامة على العميل | منطقي |
| customers | showBlackListedCustomerInAgreement | عرض العملاء المحظورين في الاتفاقية | منطقي |
| customers | allowDuplicateCustomerNameWhileCreatingNewCustomer | السماح بتكرار اسم العميل عند إنشاء عميل جديد | منطقي |
| customers | agreementAndCustomerBalanceInRentalAgreement | رصيد العقد والعميل في عقد الإيجار | منطقي |
| customers | salesPersonDesignation | تعيين مسؤول المبيعات | اختيار |
| fleet | mileageUpdateAlertAfterMonths | الاشعارات بعد أشهر | رقمي — يصنف حسب المجال |
| fleet | invoiceDateAsGenerationDate | تاريخ الفاتورة كتاريخ الإصدار | منطقي |
| fleet | invoiceDateAsGenerationDateForAllInvoices | تاريخ الفاتورة كتاريخ الإصدار لجميع الفواتير | منطقي |
| fleet | dontCheckDepreciationAndAmortizationInFiscalMonthClosing | لا يُتحقق من التكاليف والتكاليف في نهاية الشهر | منطقي |
| fleet | tariffCardExplicitSelectionInBookingAgreement | اختيار البطاقة التسعيرية في الاتفاقية | منطقي |
| fleet | createNewBookingAlwaysAsConfirmed | إنشاء حجز جديد دائمًا كمؤكد | منطقي |
| fleet | assetDisposalPostingOption | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| fleet | estimateOrSetAssetSalePrice | تقدير أو تحديد سعر بيع الأصول | منطقي |
| fleet | decliningDepreciationOnAssetLifeBookValue | تقليل التكاليف على قيمة حساب الأصول | منطقي |
| fleet | profitMarginPercentageOnAssetCostPrice | الربح المئوي على سعر حساب الأصول | رقمي — يصنف حسب المجال |
| fleet | dueForSaleKMsThreshold | الحد الادنى للمسافة | رقمي — يصنف حسب المجال |
| fleet | dueForSalePeriodYears | الحد الادنى للمسافة | رقمي — يصنف حسب المجال |
| fleet | includeBuyBack | تضمين إعادة الشراء | منطقي |
| fleet | enableTotalLossInAssets | تمكين حالة الخسارة الكلية للأصول | منطقي |
| fleet | claimChargesInTotalLoss | احتساب الرسوم ضمن حالة الخسارة الكلية | منطقي |
| fleet | vehicleRegistrationExpiryAndServiceDuePopupOnAgreementMovementsSaving | إظهار رسالة عند حفظ العقد/الحركة عند قرب انتهاء تسجيل المركبة أو موعد الصيانة | منطقي |
| fleet | depreciationTillOfSaleDateInsteadOfDisposalDate | احتساب الإهلاك حتى تاريخ البيع بدلًا من تاريخ التخلص من الأصل | منطقي |
| fleet | doNotRentMultipleVehiclesOnSameDriverCheck | عدم تأجير عدة مركبات على نفس السائق | منطقي |
| fleet | alertsForExternalVehicle | تنبيهات للمركبات الخارجية | منطقي |
| fleet | alertsForMortgageVehicle | تنبيهات للمركبات المرهونة | منطقي |
| fleet | doNotIncludeReplacementVehicles | عدم تضمين مركبات الاستبدال | منطقي |
| fleet | vehicleSearchByChassisNoBesidesPlateNo | البحث عن المركبة برقم الشاسيه بالإضافة إلى رقم اللوحة | منطقي |
| fleet | doNotAllowAssetCreationIfVehicleDoesNotExist | عدم السماح بإنشاء أصل إذا كانت المركبة غير موجودة | منطقي |
| fleet | calculateAmortizationForLastPeriodInsteadOfPassingPendingAmount | احتساب الإهلاك للفترة الأخيرة بدلًا من تمرير الرصيد المعلّق | منطقي |
| fleet | separateMakeAndModelInFleet | فصل الماركة والموديل في الأسطول | منطقي |
| fleet | replacementOfMakeAndModelInGridForVehicles | استبدال الماركة والموديل في شبكة المركبات | منطقي |
| fleet | showExpiryDetailsForWarrantyOfVehicles | إظهار تفاصيل انتهاء ضمان المركبات | منطقي |
| fleet | allowMovementsForSaleVehicle | السماح بالحركات للمركبة المعروضة للبيع | منطقي |
| fleet | vehicleProfitLossExcludedAccounts | حسابات الخسائر والربح للمركبة | قائمة |
| workshop | serviceAlertsPriorKms | الاشعارات قبل الكيلومترات | نص/قيمة بحسب العقد |
| workshop | serviceAlertsPriorDays | الاشعارات قبل الأيام | نص/قيمة بحسب العقد |
| workshop | linkCrsVehicleWithWorkshopVehicleOnChassisNo | ربط مركبة نظام CRS بمركبة الورشة باستخدام رقم الشاسيه | منطقي |
| workshop | autoIssueOfItemsInJcFromGrn | إصدار الأصناف في أمر العمل تلقائيًا من إشعار الاستلام | منطقي |
| workshop | poMandatoryForWorkshopMovement | أمر الشراء إلزامي لحركة الورشة | منطقي |
| workshop | notesMandatoryForWorkshopMovement | الملاحظات إلزامية لحركة الورشة | منطقي |
| workshop | allowWorkshopMovementForExternalVehicleInCrs | السماح بحركة الورشة للمركبة الخارجية في النظام | منطقي |
| workshop | dontAllowWorkshopMovementWhenAlreadyVehicleStatusIsWorkshop | عدم السماح بحركة الورشة إذا كانت حالة المركبة بالفعل ورشة | منطقي |
| workshop | doNotGenerateJobClosingInvoiceForInternalCustomer | عدم إنشاء فاتورة إقفال مهمة للعميل الداخلي | منطقي |
| workshop | showAllWorkshopMovementsInServiceLog | إظهار جميع حركات الورشة في سجل الخدمة | منطقي |
| reports | detailedUtilizationReportTime | وقت اليوم لإنشاء تقرير الاستغلال التفصيلي | نص/قيمة بحسب العقد |
| reports | makeCreditCardInfoRequiredInReceipt | جعل معلومات بطاقة الائتمان مطلوبة في إيصال | منطقي |
| reports | getCloseAgreementsForDriverTimeSheet | الإتفاقيات المغلقة لجدول زمني السائق | منطقي |
| reports | hideSpecificColumnsInTripReportGlobalWings | إخفاء أعمدة محددة في تقرير الرحلات (Global Wings) | منطقي |
| reports | allowPrintingOfVoidedVouchers | السماح بطباعة السندات الملغاة | منطقي |
| reports | estimatedRevenueReportsGenerateBasedOnActualClosingCharges | تقارير الإيراد التقديرية (تُولد بناءً على رسوم الإغلاق الفعلية) | منطقي |
| reports | includeFuelChargesInRevenueAnalysisReport | تضمين رسوم الوقود في تقرير تحليل الإيرادات | منطقي |
| reports | showBookedVehiclesInDashboard | عرض المركبات المحجوزة في لوحة المتابعة | منطقي |
| reports | showLimoVehiclesInDashboard | عرض مركبات الليموزين في لوحة المتابعة | منطقي |
| reports | showReplacementTodayVehiclesInDashboard | عرض مركبات الاستبدال الخاصة باليوم في لوحة المتابعة | منطقي |
| reports | showLimitedFieldsForAgreementViewInAgreementDashboard | عرض حقول محدودة لعرض العقد في لوحة العقود | منطقي |
| reports | enableVoucherPrintingAfterApproval | تفعيل طباعة السند بعد الاعتماد | منطقي |
| reports | showAllDueVouchersStatementOfAccounts | عرض جميع السندات المستحقة في كشف الحساب | منطقي |
| reports | showAllocationsInStatementOfAccount | عرض التخصيصات في كشف الحساب | منطقي |
| reports | showLastJobDetailOnJobPrint | عرض آخر تفاصيل العمل في طباعة المهمة | منطقي |
| reports | dontAllowPrintForUnApprovedJobEstimation | عدم السماح بالطباعة لتقديرات الأعمال غير المعتمدة | منطقي |
| reports | showLogoInAppReportPrint | عرض الشعار في طباعة تقارير التطبيق | منطقي |
| reports | allowGatePassPrintWithoutReceipt | السماح بطباعة تصريح البوابة بدون إيصال | منطقي |
| reports | getSoaOfCurrentBranchCustomersOnly | إظهار كشف الحساب لعملاء الفرع الحالي فقط | منطقي |
| reports | showBookingReferenceNoInStatementOfAccountAndReceiptAllocation | إظهار رقم مرجع الحجز في كشف الحساب وتخصيص الإيصالات | منطقي |
| reports | showVoucherDetailedDescriptionInSoa | إظهار وصف السند التفصيلي في كشف الحساب | منطقي |
| reports | showVoucherDescriptionInSupplierOutstandingSoa | إظهار وصف السند في كشف حساب الموردين غير المسدّد | منطقي |
| reports | showPlateNoForWorkshopInvoiceInSoa | إظهار رقم اللوحة في فاتورة الورشة داخل كشف الحساب | منطقي |
| reports | showDescriptionForLimousineInvoiceInSoa | إظهار الوصف في فاتورة الليموزين داخل كشف الحساب | منطقي |
| reports | showFirstVehicleInBillSoa | إظهار أول مركبة في كشف حساب الفاتورة | منطقي |
| reports | allowPdcPrintingBeforeClearance | السماح بطباعة شيكات مؤجلة قبل التحصيل | منطقي |
| reports | showFineInvoiceDetailInCustomerSoa | إظهار تفاصيل فاتورة الغرامات في كشف حساب العميل | منطقي |
| reports | doNotShowAgreementNoInSOAEmail | إخفاء رقم الاتفاقية في بريد الإلكتروني | منطقي |
| booking | webBookingApiKey | مفتاح واجهة برمجة تطبيقات الحجز عبر الويب | نص/قيمة بحسب العقد |
| booking | rateCardForWebBookingPlugin | قائمة نوع الرسوم | اختيار |
| booking | showGroupWithAvailableVehicle | عرض المجموعات مع المركبات المتاحة | منطقي |
| booking | googleApiKey | مفتاح API Google | نص/قيمة بحسب العقد |
| booking | rentalQuotationsValidityDays | مدة صلاحية عروض الإيجار | رقمي — يصنف حسب المجال |
| booking | vehicleTypeOptionalInBooking | جعل نوع المركبة اختياريًا عند الحجز | منطقي |
| booking | setVehicleOptionalInBookingConfirmation | جعل اختيار المركبة اختياريًا عند تأكيد الحجز | منطقي |
| booking | allowDepositInBookingWithoutReceivingAmount | السماح بإضافة عربون في الحجز دون استلام المبلغ | منطقي |
| booking | generateAdvanceAsAtrAndGenerateAtiBookingAgreement | إنشاء الدفعة المقدمة كـ ATR وإنشاء ATI عند عقد الحجز | منطقي |
| booking | enableManualBookingNoField | تفعيل حقل رقم الحجز اليدوي | منطقي |
| booking | manuallyConfirmBooking | تأكيد الحجز يدويًا | منطقي |
| booking | quotationIsMandatoryForAllIndividualCustomersForWeeklyAndMonthly | العرض السعري إلزامي لجميع العملاء الأفراد للعقود الأسبوعية والشهرية | منطقي |
| booking | onBookingConfirmationVehicleSubstatusToBeChangedToPendingCustomerDelivery | عند تأكيد الحجز يتم تغيير حالة المركبة إلى في انتظار تسليم العميل | منطقي |
| fuel | fuelSurchargeInvoiceClubWithFuelInvoice | تجميع فاتورة رسوم الوقود الإضافية مع فاتورة الوقود | منطقي |
| fuel | fuelAverageUsingPettyCashPayment | متوسط تكلفة الوقود باستخدام دفعات صندوق النثرية | منطقي |
| fuel | percentageFuelSurchargeInvoice | فاتورة نسبة رسوم الوقود الإضافية | رقمي — يصنف حسب المجال |
| fuel | currentFuelPrice | سعر الوقود الحالي | رقمي — يصنف حسب المجال |
| fuel | invoiceFuelChargesOnReplacement | فوتر رسوم الوقود على سيارة الاستبدال | منطقي |
| fuel | showFuelPercentageInsteadOfFraction | إظهار نسبة الوقود بدلًا من الكسر | منطقي |
| fuel | considerExtraFuelInWhileFuelChargesCalculation | أخذ الوقود الإضافي في الاعتبار عند احتساب رسوم الوقود | منطقي |

## صفحة الملف الشخصي

المسار:

`/Settings/profile`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/profile/profile.component.html>).

See [Profile settings by screen](PROFILE_SETTINGS_BY_SCREEN.md) for Letter Head,
Logo, and their print consumers.

## صفحة رقم المستند

المسار:

`/Settings/documentNumber`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/document-number/document-number.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| agreements | agreementNoIsManual | ؟رقم العقد يُدخل يدويًا | منطقي |
| agreements | agreementNoIncludeSaleOriginCode | إضافة رمز المبيعات في رقم العقد | منطقي |
| agreements | agreementNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| agreements | agreementNoIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| agreements | agreementNoIncludeAgreementTypeCode | إضافة رمز نوع العقد في رقم العقد | منطقي |
| agreements | agreementNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| agreements | agreementNoNumericPartLength | طول الجزء الرقمي في رقم العقد | رقمي — يصنف حسب المجال |
| agreements | agreementNoExcludeBranchPrefixForLease | إزالة رمز الفرع في رقم العقد | منطقي |
| agreements | agreementTypeHourlyCode | كود الساعة | نص/قيمة بحسب العقد |
| agreements | agreementTypeDailyCode | كود اليومي | نص/قيمة بحسب العقد |
| agreements | agreementTypeWeeklyCode | كود الأسبوعي | نص/قيمة بحسب العقد |
| agreements | agreementTypeMonthlyCode | كود الشهري | نص/قيمة بحسب العقد |
| agreements | agreementTypeLeaseCode | كود الإيجار | نص/قيمة بحسب العقد |
| agreements | salesAgreementIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| agreements | salesAgreementIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| agreements | salesAgreementIncludeYear | السنة (YY) | منطقي |
| agreements | salesAgreementIncludeMonth | الشهر (MM) | منطقي |
| agreements | salesAgreementCodePrefix | رقم الاتفاقية | نص/قيمة بحسب العقد |
| agreements | salesAgreementNumericPartLength | طول الجزء الرقمي في رقم الاتفاقية | رقمي — يصنف حسب المجال |
| agreements | equipmentRentalMasterAgreementPrefix | رمز الاتفاقية | نص/قيمة بحسب العقد |
| agreements | equipmentRentalMasterAgreementNumericPartLength | طول الجزء الرقمي في رقم الاتفاقية | رقمي — يصنف حسب المجال |
| agreements | equipmentRentalMasterAgreementUseYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| agreements | leaseMasterAgreementPrefix | رمز الاتفاقية | نص/قيمة بحسب العقد |
| agreements | leaseMasterAgreementNumericPartLength | طول الجزء الرقمي في رقم الاتفاقية | رقمي — يصنف حسب المجال |
| agreements | leaseMasterAgreementIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| agreements | rentalMasterAgreementPrefix | رمز الاتفاقية | نص/قيمة بحسب العقد |
| agreements | rentalMasterAgreementNumericPartLength | طول الجزء الرقمي في رقم الاتفاقية | رقمي — يصنف حسب المجال |
| agreements | rentalMasterAgreementIncludeYear | السنة (YY) | منطقي |
| agreements | rentalMasterAgreementIncludeMonth | الشهر (MM) | منطقي |
| agreements | deliveryNoPrefix | رمز الشحن | نص/قيمة بحسب العقد |
| agreements | deliveryNoNumericPartLength | طول الجزء الرقمي في رقم الشحن | رقمي — يصنف حسب المجال |
| agreements | deliveryNoIncludeMasterAgreementNo | إضافة رقم الاتفاقية في رقم الشحن | منطقي |
| quotations | salesQuotationIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| quotations | salesQuotationIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| quotations | salesQuotationIncludeYear | السنة (YY) | منطقي |
| quotations | salesQuotationIncludeMonth | الشهر (MM) | منطقي |
| quotations | salesQuotationCodePrefix | رمز العرض | نص/قيمة بحسب العقد |
| quotations | salesQuotationNumericPartLength | طول الجزء الرقمي في رقم العرض | رقمي — يصنف حسب المجال |
| quotations | rentalQuotationIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| quotations | rentalQuotationIncludeYear | السنة (YY) | منطقي |
| quotations | rentalQuotationIncludeMonth | الشهر (MM) | منطقي |
| quotations | rentalQuotationCodePrefix | رمز العرض | نص/قيمة بحسب العقد |
| quotations | rentalQuotationNumericPartLength | طول الجزء الرقمي في رمز العرض | رقمي — يصنف حسب المجال |
| quotations | equipmentRentalQuotationIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| quotations | equipmentRentalQuotationIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| quotations | equipmentRentalQuotationIncludeYear | السنة (YY) | منطقي |
| quotations | equipmentRentalQuotationIncludeMonth | الشهر (MM) | منطقي |
| quotations | equipmentRentalQuotationCodePrefix | رمز عرض أسعار تأجير المعدات | نص/قيمة بحسب العقد |
| quotations | equipmentRentalQuotationNumericPartLength | طول الجزء الرقمي في رمز عرض أسعار تأجير المعدات | رقمي — يصنف حسب المجال |
| quotations | leaseQuotationIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| quotations | leaseQuotationIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| quotations | leaseQuotationIncludeYear | السنة (YY) | منطقي |
| quotations | leaseQuotationIncludeMonth | الشهر (MM) | منطقي |
| quotations | leaseQuotationCodePrefix | رمز العرض | نص/قيمة بحسب العقد |
| quotations | leaseQuotationNumericPartLength | طول الجزء الرقمي في رقم العرض | رقمي — يصنف حسب المجال |
| quotations | leaseInquiryCodePrefix | بادئة الكود | نص/قيمة بحسب العقد |
| quotations | leaseInquiryNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| quotations | limoQuotationIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| quotations | limoQuotationCodePrefix | بادئة الكود | نص/قيمة بحسب العقد |
| quotations | limoQuotationNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| bookings | bookingNoIncludeSaleOriginCode | إضافة رمز المبيعات في رقم العقد | منطقي |
| bookings | bookingNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| bookings | bookingNoIncludeBookingTypeCode | تضمين رمز نوع الحجز | منطقي |
| bookings | bookingNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| bookings | bookingNoNumericPartLength | طول الجزء الرقمي في رقم الحجز | رقمي — يصنف حسب المجال |
| bookings | bookingTypeDailyCode | كود اليومي | نص/قيمة بحسب العقد |
| bookings | bookingTypeWeeklyCode | كود الأسبوعي | نص/قيمة بحسب العقد |
| bookings | bookingTypeMonthlyCode | كود الشهري | نص/قيمة بحسب العقد |
| invoices | invoiceNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| invoices | invoiceNoIncludeInvoiceTypeCode | إضافة رمز نوع الفاتورة في رقم الفاتورة | منطقي |
| invoices | invoiceNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| invoices | invoiceNoNumericPartLength | طول الجزء الرقمي في رقم الفاتورة | رقمي — يصنف حسب المجال |
| invoices | code | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| invoices | creditNoteNoIsManual | رقم ملاحظة الائتمان | منطقي |
| invoices | creditNoteNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| invoices | creditNoteNoIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| invoices | creditNoteNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| invoices | creditNoteNoVoucherTypePrefix | رمز ملاحظة الائتمان | نص/قيمة بحسب العقد |
| invoices | creditNoteNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| invoices | debitNoteNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| invoices | debitNoteNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| invoices | debitNoteNoVoucherTypePrefix | رمز ملاحظة الائتمان | نص/قيمة بحسب العقد |
| invoices | debitNoteNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| cheques | matureChequePayableNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| cheques | matureChequePayableNoVoucherTypePrefix | بادئة نوع القسيمة | نص/قيمة بحسب العقد |
| cheques | matureChequePayableNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| cheques | cancelChequePayableNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| cheques | cancelChequePayableNoVoucherTypePrefix | بادئة نوع القسيمة | نص/قيمة بحسب العقد |
| cheques | cancelChequePayableNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| cheques | matureChequeReceivableNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| cheques | matureChequeReceivableNoVoucherTypePrefix | بادئة نوع القسيمة لرقم الشيك المستحق عند الاستحقاق | نص/قيمة بحسب العقد |
| cheques | matureChequeReceivableNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| cheques | returnChequeReceivableNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| cheques | returnChequeReceivableNoVoucherTypePrefix | بادئة نوع القسيمة لرقم الشيك المرتجع | نص/قيمة بحسب العقد |
| cheques | returnChequeReceivableNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| cheques | cardTransactionsBankTransferNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| cheques | cardTransactionsBankTransferNoVoucherTypePrefix | بادئة نوع القسيمة | نص/قيمة بحسب العقد |
| cheques | cardTransactionsBankTransferNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | receiptNoIsManual | رقم الإيصال يدوي؟ | منطقي |
| vouchers | receiptNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | receiptNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | receiptNoVoucherTypePrefix | رمز الإيصال | نص/قيمة بحسب العقد |
| vouchers | receiptNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | billNoIsManual | رقم الفاتورة يدوي؟ | منطقي |
| vouchers | billNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | billNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | billNoVoucherTypePrefix | رمز الفاتورة | نص/قيمة بحسب العقد |
| vouchers | billNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | purchaseOrderNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | purchaseOrderNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | purchaseOrderNoVoucherTypePrefix | رمز طلب الشراء | نص/قيمة بحسب العقد |
| vouchers | purchaseOrderNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | purchaseRequestNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | purchaseRequestNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | purchaseRequestNoVoucherTypePrefix | رمز طلب الشراء | نص/قيمة بحسب العقد |
| vouchers | purchaseRequestNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | provisionNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | provisionNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | provisionNoVoucherTypePrefix | رمز طلب الشراء | نص/قيمة بحسب العقد |
| vouchers | provisionNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | paymentNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | paymentNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | paymentNoIncludeTypeCode | إضافة رمز نوع الدفع في رقم الدفع | منطقي |
| vouchers | paymentNoIncludeMethodCode | رمز طريقة الدفع غير المضمن | منطقي |
| vouchers | paymentNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | paymentTypeCustomerCode | عميل | نص/قيمة بحسب العقد |
| vouchers | paymentTypeSupplierCode | مورد | نص/قيمة بحسب العقد |
| vouchers | paymentTypeStaffCode | موظف | نص/قيمة بحسب العقد |
| vouchers | paymentTypePettyCashExpenseCode | مصروفات العهدة | نص/قيمة بحسب العقد |
| vouchers | paymentTypeDepositRefundCode | استرداد التأمين | نص/قيمة بحسب العقد |
| vouchers | paymentTypeGeneralCode | عام | نص/قيمة بحسب العقد |
| vouchers | jvNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | jvNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | jvNoVoucherTypePrefix | رمز JV | نص/قيمة بحسب العقد |
| vouchers | jvNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | amortizationNoVoucherTypePrefix | رمز الاستهلاك | نص/قيمة بحسب العقد |
| vouchers | amortizationNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | customerDepositNoIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| vouchers | customerDepositNoIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| vouchers | customerDepositNoVoucherTypePrefix | رمز ايداع العميل | نص/قيمة بحسب العقد |
| vouchers | customerDepositNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | depreciationNoVoucherTypePrefix | Voucher Type Prefix | نص/قيمة بحسب العقد |
| vouchers | depreciationNoNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| vouchers | depositUsedPrefix | بادئة الكود | نص/قيمة بحسب العقد |
| vouchers | depositUsedNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| workshop | jobsIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| workshop | jobsPrefix | بادئة الكود | نص/قيمة بحسب العقد |
| workshop | jobsNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| workshop | jobEstimationsIncludeYearMonth | إضافة السنة والشهر في رقم العقد | منطقي |
| workshop | jobEstimationsPrefix | بادئة الكود | نص/قيمة بحسب العقد |
| workshop | jobEstimationsNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| catalogs | chartOfAccountsSubAccountLength | عدد خانات الحساب الفرعي | رقمي — يصنف حسب المجال |
| catalogs | customersIncludeBranchCode | إضافة رمز الفرع في رقم العقد | منطقي |
| catalogs | customersIncludeBranchCode2 | إضافة رمز الفرع الثاني في رقم العقد | منطقي |
| catalogs | customersIndividualCodePrefix | بادئة كود الفرد | نص/قيمة بحسب العقد |
| catalogs | customersCompanyCodePrefix | بادئة كود الشركة | نص/قيمة بحسب العقد |
| catalogs | customersNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| catalogs | suppliersIsManual | ؟رقم العقد يُدخل يدويًا | منطقي |
| catalogs | suppliersCodePrefix | بادئة الكود | نص/قيمة بحسب العقد |
| catalogs | suppliersNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| catalogs | staffIsManual | ؟رقم العقد يُدخل يدويًا | منطقي |
| catalogs | staffCodePrefix | بادئة الكود | نص/قيمة بحسب العقد |
| catalogs | staffNumericPartLength | طول الجزء الرقمي | رقمي — يصنف حسب المجال |
| catalogs | itemIsManual | إدخال يدوي؟ | منطقي |

See the [document numbering reader register](DOCUMENT_NUMBER_SETTINGS_BY_SCREEN.md)
for the stored invoice-type keys, receipt types, added payment subtypes and
service-booking prefix, and the screen that consumes each setting.

## صفحة إدارة المستخدم

المسار:

`/Settings/userManagement`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/user-management/user-management.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| التسجيل وتسجيل الدخول | allowUserRegistration | السماح للمستخدمين بالتسجيل الذاتي | منطقي |
| التسجيل وتسجيل الدخول | newUsersActiveByDefault | تفعيل الحسابات المسجّلة ذاتيًا بشكل افتراضي | منطقي |
| التسجيل وتسجيل الدخول | useSecurityImageQuestion | طلب التحقق بكابتشا أثناء التسجيل | منطقي |
| التسجيل وتسجيل الدخول | emailConfirmationRequiredForLogin | اشتراط تأكيد البريد الإلكتروني لتسجيل الدخول | منطقي |

حالة الحفظ والاستهلاك في [مرجع كل شاشة](USER_MANAGEMENT_SETTINGS_BY_SCREEN.md).

## صفحة E-Salik

المسار:

`/Settings/eSalik`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/e-salik/e-salik.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | surchargeType | نوع الرسم الإضافي، ثابت أو نسبة مئوية | اختيار |
| الصفحة | surchargeValue | قيمة الرسم الإضافي، وتقبل الصفر | رقم عشري |
| الصفحة | invoice | نوع الفاتورة | اختيار |
| الصفحة | cutOffDate | تاريخ إغلاق الفاتورة | تاريخ اختياري |
| الصفحة | enableCompanyCodeInSalikAccount | تفعيل كود الشركة في حساب سالك | منطقي |
| الصفحة | dontCreateReceivableOnWorkshop | عدم إنشاء ذمم مدينة على الورشة | منطقي |
| الصفحة | dateAsPostingDate | التاريخ كتاريخ الترحيل | منطقي |
| الصفحة | makeAllPostingGroupsOptional | جعل جميع مجموعات الترحيل اختيارية | منطقي |
| الصفحة | downloadSingleAccountAtATime | تحميل/تسوية الرسوم لحساب واحد في كل مرة | منطقي |
| الصفحة | processSalikTollsInSpeedDataSharing | معالجة رسوم سالك في مكون مشاركة البيانات السريع | منطقي |
| الصفحة | downloadUnchargedSalikTolls | تحميل رسوم سالك غير المحملة | منطقي |
| الصفحة | autoProcessAfterDownloading | المعالجة التلقائية بعد التحميل | منطقي |
| الحساب | authority | الجهة، دبي عند الإنشاء | اختيار |
| الحساب | userName | اسم المستخدم | نص إلزامي |
| الحساب | password | كلمة المرور، إلزامية عند الإنشاء، وعند التعديل اتركها فارغة للإبقاء عليها | حقل كتابة فقط |
| الحساب | lastDownloadDate | تاريخ آخر تنزيل | تاريخ اختياري |
| الحساب | parkingLastDownloadDate | تاريخ آخر تنزيل للمواقف | تاريخ اختياري |
| الحساب | isRTA | هيئة الطرق والمواصلات، غير مفعّل عند الإنشاء | منطقي |
| الحساب | active | نشط، مفعّل عند الإنشاء | منطقي |

يفتح تبويب حسابات سالك أولًا. يجمع تبويب إعدادات سالك قسم الرسوم والفوترة
وقسم خيارات المعالجة. تظهر حقول الرسوم والفوترة الأربعة في صف واحد عندما
يتّسع التبويب لها. تظل التعديلات في المسودة عند الانتقال إلى الحسابات،
ويحفظ زر الحفظ أسفل تبويب الإعدادات القسمين معًا.

من جدول الحسابات اختر عرض أو تعديل أو حذف الحساب من قائمة إجراءاته. يتطلب
الحذف تأكيدًا، ويحفظ زر النافذة سجل الحساب مباشرة. يحفظ زر أسفل الصفحة رسوم
سالك وخيارات الفوترة والمعالجة للاشتراك الحالي في سجل واحد. تبدأ القيم قبل
أول حفظ برسم ثابت قيمته صفر، والدمج مع الإيجار، وتاريخ إغلاق فارغ، وكل الخيارات
غير مفعّلة. يتاح التبويب وإدارة الحسابات لمدير الاشتراك.

يخزن هذا التبويب الإعدادات. تكامل تنزيل الرسوم وربطها بالعقود والفوترة
والترحيل موثق كعمل لاحق في [خطة تكامل سالك ودرب والمخالفات](../../workspace/reviews/FINES_TOLLS_INTEGRATION_MAINTENANCE_EVOLUTION_PLAN.md).

## صفحة E-Darb

المسار:

`/Settings/eDarb`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/e-darb/e-darb.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| إعدادات درب | surchargeType | نوع الرسم الإضافي | اختيار ثابت أو نسبة مئوية |
| إعدادات درب | surcharge | قيمة الرسم الإضافي | رقمي — يقبل صفرًا |
| إعدادات درب | invoice | نوع الفاتورة | اختيار |
| إعدادات درب | cutOffDate | تاريخ القطع | تاريخ اختياري |
| إعدادات درب | dontCreateReceivableOnWorkshop | عدم إنشاء ذمم مدينة على الورشة | منطقي |
| إعدادات درب | dateAsPostingDate | التاريخ كتاريخ الترحيل | منطقي |
| إعدادات درب | makeAllPostingGroupsOptional | جعل جميع مجموعات الترحيل اختيارية | منطقي |
| إعدادات درب | enableVehicleMappedApplicableDate | مشاركة التعيينات: تفعيل تاريخ التطبيق عند ربط المركبة | منطقي |
| إعدادات درب | processDarbTollsInSpeedDataSharing | معالجة رسوم درب ضمن مكون مشاركة البيانات السريعة | منطقي |
| إعدادات درب | autoProcessAfterDownloading | المعالجة التلقائية بعد التحميل | منطقي |
| إعدادات درب | enableCompanyCodeInDarbAccount | تفعيل كود الشركة في حساب دارب | منطقي |
| حوار الحساب | authority | الجهة | اختيار |
| حوار الحساب | userName | اسم المستخدم | نص/قيمة بحسب العقد |
| حوار الحساب | password | كلمة المرور | إلزامية عند الإنشاء، وتركها فارغة عند التعديل يحتفظ بالقيمة الحالية |
| حوار الحساب | lastDownloadDate | تاريخ آخر تنزيل | تاريخ اختياري |
| حوار الحساب | active | نشط | منطقي |

## صفحة DDA

المسار:

`/Settings/directDebitAuthorizationSetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/dda/dda.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | ddaNo | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | ddaNoRequired | راجع التسمية في القالب | منطقي |
| الصفحة | credit | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | creditRequired | راجع التسمية في القالب | منطقي |
| الصفحة | date | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | date | راجع التسمية في القالب | منطقي |
| الصفحة | description | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | descriptionRequired | راجع التسمية في القالب | منطقي |

## صفحة الليموزين

المسار:

`/Settings/limousineSettings`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/limousine/limousine.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الرحلات / المواقع | userDefinedLocations | مواقع معرفة من قبل المستخدم | منطقي |
| الرحلات / المواقع | restrictLocationsToTariffLocations | تقييد المواقع بمواقع التعريفة | منطقي |
| الرحلات / المواقع | makeDropOffLocationOptionalIf | جعل موقع النزول اختيارياً | منطقي |
| الرحلات / إجراءات الرحلة | customerSignatureOnFinish | توقيع العميل عند إنهاء الرحلة | منطقي |
| الرحلات / إجراءات الرحلة | trackMileage | تتبع المسافة المقطوعة | منطقي |
| الرحلات / إجراءات الرحلة | allowStatusChangeInTripEditing | السماح بتغيير الحالة أثناء تعديل الرحلة | منطقي |
| الرحلات / إجراءات الرحلة | separateDateAndTimeIncludingTentativeProvision | فصل التاريخ والوقت مع تضمين الحالة المبدئية | منطقي |
| الرحلات / إجراءات الرحلة | manuallySetPickUpAndDropOffDateTime | تعيين تاريخ ووقت الاستلام والتسليم يدوياً | منطقي |
| الرحلات / إجراءات الرحلة | createMultipleTripsFromLimoQuotation | إنشاء عدة رحلات من عرض سعر الليموزين | منطقي |
| الرحلات / إجراءات الرحلة | customerExperienceInTripReport | تجربة العميل في تقرير الرحلة | منطقي |
| التوزيع / التعيين والتوزيع | assigningStepForLimoTripBeforeDispatching | خطوة التعيين لرحلة الليموزين قبل الإرسال | منطقي |
| التوزيع / التعيين والتوزيع | bypassTimeOverlappingValidationDuringDispatching | تجاوز التحقق من تداخل الأوقات أثناء الإرسال | منطقي |
| التوزيع / التعيين والتوزيع | allowTripDispatchSubStatus | السماح بحالات فرعية لإرسال الرحلة | منطقي |
| التوزيع / توافر المركبات | selectOnlyAvailableVehicleInLimoTrip | اختيار المركبات المتاحة فقط في رحلة الليموزين | منطقي |
| التوزيع / توافر المركبات | showOpenStaffCarNRMVehicleInTrips | عرض مركبات الموظفين/السيارات المفتوحة في الرحلات | منطقي |
| الفوترة / الفوترة وكشوف الحساب | cancelTripInvoicingCorporateCustomers | إلغاء فوترة الرحلات لعملاء الشركات | منطقي |
| الفوترة / الفوترة وكشوف الحساب | stopAutoInvoicingForIndividualCustomer | إيقاف الفوترة التلقائية للعملاء الأفراد | منطقي |
| الفوترة / الفوترة وكشوف الحساب | canSaveLimoInvoiceWithZeroCharges | السماح بحفظ فاتورة الليموزين بدون رسوم | منطقي |
| الفوترة / الفوترة وكشوف الحساب | showOnlyManualTripNoInSOA | عرض رقم الرحلة اليدوي فقط في كشف الحساب | منطقي |
| الفوترة / الرسوم والضريبة | limoDiscount | خصم الليموزين | منطقي |
| الفوترة / الرسوم والضريبة | allowTaxEditingInLimoTrip | السماح بتعديل الضريبة في رحلة الليموزين | منطقي |
| الفوترة / الرسوم والضريبة | showChargesInTripEditing | عرض الرسوم أثناء تعديل الرحلة | منطقي |
| الفوترة / الرسوم والضريبة | allowQuantityAndRateColumnInLimoQuotationAndTrip | السماح بأعمدة الكمية والسعر في عرض السعر والرحلة | منطقي |
| الفوترة / الرسوم والضريبة | descriptionColumnInChargesGrid | عمود الوصف في جدول الرسوم | منطقي |
| التواصل / بريد الرحلات | showTripNoInEmailSubject | عرض رقم الرحلة في عنوان البريد الإلكتروني | منطقي |
| التواصل / بريد الرحلات | sendEmailToContactPersonsFromTrip | إرسال بريد إلكتروني لجهات الاتصال من الرحلة | منطقي |
| التواصل / تطبيق السائق | showTripFinishNotesInMobileApp | عرض ملاحظات إنهاء الرحلة في تطبيق الجوال | منطقي |
| التواصل / تطبيق السائق | monthlyTripHistoryInLimoApp | سجل الرحلات الشهري في تطبيق الليموزين | منطقي |
| الحقول الإضافية / الحقول المخصصة | limoCustomField | حقل مخصص لليموزين | منطقي |
| الحقول الإضافية / الحقول المخصصة | limoCustomField1 | حقل مخصص لليموزين 1 | منطقي |

The five groups save together through `LimousineSettings/Mine`. See the [screen review and contract](../../workspace/reviews/LIMOUSINE_SETTINGS_SCREEN_CONTRACT_FREEZE.md) for the screenshot capabilities and their support status.

## صفحة الإشعارات

المسار:

`/Settings/notificationsSettingsModel`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/notifications/notifications.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| Check Card & WhatsApp / Check Card | checkCardCc | Check Card CC Email | Optional address |
| Check Card & WhatsApp / Check Card | emailOnAgreementOpening | Email on Agreement Opening | Boolean |
| Check Card & WhatsApp / Check Card | emailOnAgreementClosing | Email on Agreement Closing | Boolean |
| Check Card & WhatsApp / Check Card | emailCheckCard | Email Check Card | Boolean |
| Check Card & WhatsApp / Check Card | emailAlerts | Email Alerts | Boolean |
| Check Card & WhatsApp / WhatsApp | whatsAppUtilityTemplates | WhatsApp Utility Templates | Boolean |
| Bookings / Rental Bookings | emailNotification | Email Notifications | Boolean per event |
| Bookings / Rental Bookings | sendToCustomer | Send to Customer | Boolean per enabled event |
| Bookings / Rental Bookings | sendToAdmin | Send to Admin | Boolean per enabled event |
| Bookings / Service Bookings | serviceBookingAdminEmails | Service Booking Admin Emails | Comma-separated addresses |
| Bookings / Below Service Bookings | rentalBookingCcEmails | Rental Booking CC Emails | Comma-separated addresses |

See the [Notifications settings review](../../workspace/reviews/NOTIFICATIONS_SETTINGS_SCREEN_CONTRACT_FREEZE.md) for the aggregate save, address validation and delivery boundary.

## صفحة بوابة الدفع

المسار:

`/Settings/paymentGatewaySetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/payment-gateway-setting/payment-gateway-setting.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| Payment Gateway | `bookingPluginPaymentMethod` | Booking Plugin Payment Method | Optional tenant payment method. Save sends its decimal ID as a string. The server checks that the choice is still available. |
| Payment Gateway | `publicKey` | Public Key | Optional text. |
| Payment Gateway | `secretKey` | Secret Key | Masked replacement input. Read exposes `hasSecretKey`. Blank input keeps the saved key. |
| Payment Gateway | `paymentLink` | Payment Link | Optional configuration text. |

The tab reads and saves one row for the current subscription through
`GET /PaymentGateway/Mine` and `PUT /PaymentGateway/Mine`. The payment-method
lookup uses `PaymentMethod/GetSelect`. Payment execution and confirmation require
an operational integration. See the [screen contract](../../workspace/reviews/PAYMENT_GATEWAY_SETTINGS_SCREEN_CONTRACT_FREEZE.md).

## صفحة الاعتمادات

المسار:

`/Settings/approvalLevel`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/approvals/approvals.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | voucherType | نوع القيد | اختيار |
| الصفحة | levelName | اسم المستوى | نص/قيمة بحسب العقد |
| الصفحة | user | المستخدم | نص/قيمة بحسب العقد |

## صفحة الورشة

المسار:

`/Settings/workshopSetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/workshop/workshop.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| Job Card | `selectedJobTypes` | Show Selected Job Types | Multiselect of existing Sigma JobType IDs |
| Job Card | `insteadOfItemsSelectionAllowAnyItemName` | Allow Any Item Name Instead of Item Selection | Boolean |
| Job Card | `externalWorkshopChargesInJC` | External Workshop Charges in Job Card | Boolean |
| Job Card | `allowClosedJobsInBillings` | Allow Closed Jobs in Billings | Boolean |
| Job Card | `generateJobInvoiceInRoundedDecimal` | Generate Job Invoice with Rounded Decimal | Boolean |
| Job Card | `insuranceInvoiceNumberInInsuranceJobDetailReport` | Insurance Invoice Number in Insurance Job Detail Report | Boolean |
| Job Card | `allowEditJobType` | Allow Edit Job Type | Boolean |
| Job Card | `forwardVehicleDetailsFromStockIRToPR` | Forward Vehicle Details from Stock IR to PR | Boolean |
| Job Card | `duplicateChassisNumberAlertOnJobCard` | Duplicate Chassis Number Alert on Job Card | Boolean |
| Job Card | `attachCostCenterInJournalAndWorkshopInvoiceOnJobClosing` | Attach Cost Center to Journal Voucher and Workshop Invoice on Job Closing | Boolean |
| Item Price for Job | `itemPriceBasedOnLastPurchase` | Item Price Based on Last Purchase | Boolean |
| Item Price for Job | `marginPercentage` | Margin Percentage | 0–100, up to two decimal places |
| Item Price for Job | `reapplyUnitPriceInJobCardWhileIssuingItem` | Re-apply Unit Price in Job Card When Issuing an Item | Boolean |
| Item Price for Job | `makeItemPriceEditable` | Make Item Price Editable | Boolean |

The tenant administrator saves both groups together through `WorkshopSetting/Mine`.
Operational use of the saved preferences is tracked in the
[Workshop settings contract](../../workspace/reviews/WORKSHOP_SETTINGS_SCREEN_CONTRACT_FREEZE.md).

## صفحة المخالفات

المسار:

`/Settings/finesSettings`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/fines/fines.component.html>).

| Area | Control or stored option | UI behavior |
|---|---|---|
| Traffic Files | `fileID`, `state`, `rtaUserName`, `rtaPassword`, `companyCode` | File ID and the four-state selection are required. Dubai alone presents RTA sign-in. Company code follows the saved setting. The list shows File ID, State, RTA Username, and conditionally Company Code. Each row supports View, Edit, and confirmed Delete. |
| Downloading → Download Settings → Download Authorities | `finesDownloadingAuthority`, `mawaqifFinesAuthorities` | EVG or TAMM and Mawaqif authority names. |
| Downloading → Download Settings → Download Rules | `reDownloadDiscountedAbuDhabiFines`, `reDownloadLateChargesAbuDhabiFines`, `downloadAbuDhabiFineDescriptionInEnglish`, `downloadDubaiFinesDescriptionInEnglish`, `downloadFinesOriginalAmountInsteadOfDiscounted`, `downloadPayableBlackPointsFinesAsUnPayable` | Redownloads, English descriptions, original amounts and payable status. |
| Downloading → TAMM User Mappings | `userMappings` | Select in the side menu to add or remove mappings. Saved UAE Pass values are write-only. |
| Billing and Posting → Surcharge and Invoicing | `surchargeType`, `surcharge`, `invoiceType`, `cutOffDate`, `fineAuthoritySupplier`, `adjustKnowledgeFee` | Billing choices, optional cutoff and supplier, and knowledge-fee handling. |
| Billing and Posting → Month-End Posting | `dontPostIgnoredFines`, `dontCreateReceivableOnStaffForOperationalNRMs`, `dontCreateReceivableOnWorkshop`, `dateAsPostingDate`, `makeAllPostingGroupsOptional` | Saved posting preferences. |
| Processing Options | `autoProcessAfterDownloading`, `processFinesInSpeedData`, `shareFinesPDFs`, `enableCompanyCodeInTrafficFile` | Saved automation, sharing and traffic-file display options. |

The configuration sections have one tenant-level Save. The traffic-file editor
has its own save. External download, data sharing, and posting execution have
separate contracts. See the [Fines settings screen contract](../../workspace/reviews/FINES_SETTINGS_SCREEN_CONTRACT_FREEZE.md).

## صفحة إعدادات الرسوم

المسار:

`/Settings/chargeSettings`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/charges/charges.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | moduleType | نوع الوحدة | اختيار |
| الصفحة | chargeType | راجع التسمية في القالب | اختيار |
| الصفحة | rateType | راجع التسمية في القالب | اختيار |
| الصفحة | onlyForClosing | للإغلاق فقط | منطقي |
| الصفحة | mandatory | إلزامي | منطقي |
| الصفحة | taxable | خاضع للضريبة | منطقي |
| الصفحة | isActive | نشط | منطقي |

Rental opens first. The module selector lists Rental, Lease, Limousine,
Transportation, Equipment and Sales first, followed by the remaining Sigma
modules. Use the row actions to change the order, then save the complete
tenant settings snapshot. See the [Charges settings contract](../../workspace/reviews/CHARGES_SETTINGS_SCREEN_CONTRACT_FREEZE.md).

## صفحة وسيط

المسار:

`/Settings/brokerSetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/broker/broker.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | brokerContactGroupId | مجموعة جهات اتصال الوسيط | اختيار |
| الصفحة | showDriverNameAndDetailInsteadOfCustomer | عرض اسم السائق وتفاصيله بدلًا من العميل (الوسيط) | منطقي |
| الصفحة | hideRatesIfCustomerIsBroker | إخفاء الأسعار إذا كان العميل وسيطاً | منطقي |

Broker settings load the active customer contact groups for the current tenant.
The group is optional. The two display preferences are stored with the
selection. Their application to agreement printouts is pending.

## صفحة تنسيق رقم الهوية الوطنية

المسار:

`/Settings/nationIDFormat`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/nation-id-format/nation-idformat.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | country | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | format | راجع التسمية في القالب | نص/قيمة بحسب العقد |

## صفحة الموارد البشرية

المسار:

`/Settings/hrmSetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/hrm/hrm.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | isPreviousMonthOvertimeForPayrollProcess | إدراج العمل الإضافي للشهر السابق في عملية الرواتب | منطقي |
| الصفحة | isPreviousMonthSalesCommissionForPayrollProcess | إدراج عمولات المبيعات للشهر السابق في عملية الرواتب | منطقي |
| الصفحة | isBusinessUnitsWisePayrollProcess | معالجة الرواتب حسب وحدات الأعمال | منطقي |

## صفحة API مفتاح 

المسار:

`/Settings/apiKeySetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/api-key/api-key.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | googleMapApiKey | مفتاح واجهة برمجة تطبيقات خرائط جوجل | نص/قيمة بحسب العقد |

## صفحة مستندات العقود

المسار:

`/Settings/agreementDocument`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/agreement-document/agreement-document.component.html>).

### Agreement Documents review, 2026-11-24

| Control | Meaning | Default |
|---|---|---|
| Name | Required document name, trimmed on save, maximum 250 characters | Empty for a new row |
| Required | Saved requirement preference for the definition | Off |
| Print with Invoice | Saved printing preference for the definition | Off |
| Row order | Move a document with the up and down arrows. The saved positions also order the rental and lease document lists. | Unordered definitions sort by name and then ID |
| Remove | Stage an explicit removal. Definitions with linked uploads stay available to the agreements that use them. | — |

The screen reads and saves the signed-in subscription's definitions through
`AgreementDocument/Mine`. Save commits the ordered draft and its explicit
removals as one operation. Read failures offer Retry and save failures keep
the draft. The Required and Print with Invoice flags are stored here. Their
agreement validation and invoice output effects require their consuming
workflows.
[Agreement Documents contract](../../workspace/reviews/AGREEMENT_DOCUMENT_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

## صفحة النماذج والحقول

المسار:

`/Settings/formsAndFields`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/forms-and-fields/forms-and-fields.component.html>).

### Forms & Fields review, 2026-11-23

The Form selector opens Individual Customer first. Each read and save is
scoped to the selected form and the signed-in subscription. The first read
returns editable settings without inserting a row. Save submits changed
values and explicit document removal keys. Switching forms or leaving with
unsaved changes prompts for confirmation.

| Form | Documents | Mandatory settings | Additional and other settings |
|---|---|---|---|
| Individual Customer | Passport, National ID, Driving License, Other, Visa, Other Documents 2–4 | — | Check Duplicate Driving License |
| Company Customer | Trade License, Passport, National ID, Other, Visa, Credit Application, Other Documents 2–4 | Company Name and Code are always required in the configuration. Email, VAT, Website, Phone 1, Phone 2, Address, City, State, Zip Code, Country, Sales Person, Contact Group, Manual Code, External Code and Other Details are configurable. Enabled company additional fields can also be made required. | Industry, Referral Name, Referral Contact No., Custom Fields 1–3 (Input), and Check Duplicate Trade License. Required contact designations come from Sigma’s company contact choices: Manager, Assistant Manager, Senior Executive, Executive and Trainee. |
| Supplier | Trade License, Passport, National ID, Other, Visa, Credit Application, Other Documents 2–4 | — | — |
| Company Driver | Passport, National ID, Driving License, Other, Visa, Other Documents 2–4 | First Name is always required in the configuration. Middle Name, Last Name, Gender, Email, Nationality, Mobile No., Home Phone, Work Phone, Address, City, State, Zip Code, Country, Date of Birth and Notes are configurable. | — |
| Vehicle | — | Each of its five additional fields can be required while enabled. | Tyre Size, Spare Key No., Spare Key Location, Insurance Company and Chassis Type |
| Job | — | — | Fields 1–3 |

Documents start optional. Add inserts a row for a document type outside the
current list. The Required switch and explicit removal take effect on the
next successful save. Use the row arrows to set the document order. The
catalogue order applies when the form has no saved positions. Extra field
switches and duplicate-check flags default to off. Disabling a field also
clears its linked required switch.

Read uses `GET FormConfiguration/GetByType/{type}`. Save uses tenant-admin
`PUT FormConfiguration/Mine/{type}`. The save accepts only keys allowed for
that form and retains omitted settings. The workspace owns configuration
storage. Use the consuming editor's contract to verify business validation
or display effects. A document order save covers the active set after
additions and removals. If the set changed in another session, reload before
saving the new order.

Reference evidence is screenshots 1–7, Speed S070 and the 2026-10-28
Administration → Settings capture (R0103, C0431).
[Forms & Fields contract](../../workspace/reviews/FORMS_AND_FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)

## صفحة الحقول

المسار:

`/Settings/fields`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/fields/fields.component.html>).

### Fields review, 2026-11-23

`GET FieldsSettings` returns the subscription's saved section or an editable
default when there is no row. Opening the tab performs no insert. Save submits
only modified sections through `POST FieldsSettings`. The settings service
upserts each supplied section and commits once. Saved options and business
screen enforcement are tracked separately.

| Evidence | Coverage in Sigma |
|---|---|
| Fields1, Individual Customers and Company Customer | Existing individual required and additional settings and the four company fields are represented below. Minimum Age now belongs to Mandatory. Date of Birth and Age are one choice. Business Source/Broker exposes the persisted `Input` enum. The separate broker enable switch and the creation-date column for both customer lists need a saved flag and a consuming screen contract. |
| Fields2, Vehicle and Agreement | Existing mandatory and additional options are represented below. Vehicle Cost, Accident Images, Fewer Details for Vehicle, Mark Sale Vehicle as Legal and Purchase Price have no matching Fields settings property. Fewer Details for Vehicle Type is a separate existing option. Fleet Manager Mail needs an owner for address storage and notification routing. |
| Fields3, Credit Notes, JV, Bill, Payment, PO, Supplier, Staff, Invoice | Current options are represented below. PO now exposes ten stored options. Agreement/manual agreement number in JV, General Bill, and General/Petty Cash Payments, Paid To in Bills and Payments, and PO Hide Description and Add Custom Fields need separate field/consumer contracts. |
| Fields4, Other, Item, Account, Jobs, Item Return, Purchase Request, Rental Quotation, Lease Inquiry, Limo Quotation, Cheques | Current groups are represented below, including the seven persisted Rental Quotation switches. Expected Return Date has no confirmed section owner and differs from Agreement Expected End Date. Payable and receivable cheque batch-number display and requiredness need independent owner contracts. |
| Fields5, Receipt, Deposits, Booking | Bank transfer commission needs an approved financial rule. Payment-method details in the deposits Excel export needs an export contract. Duplicate manual booking numbers need a numbering/uniqueness decision. |

The checked boxes, the displayed age of 18 and the empty expiry and email
inputs are captured values. New subscriptions use Sigma defaults. The
opening-balance deposit service applies its existing 30-day fallback when the
expiry setting is unset. This tab does not collect card details. The saved
CVV and last-four options are configuration flags.

Reference evidence is Speed S070 (2026-10-27) and the 2026-10-28
Administration → Settings capture (R0103, C0431), plus Fields1–Fields5.
See the [Fields contract](../../workspace/reviews/FIELDS_SETTINGS_SCREEN_CONTRACT_FREEZE.md)
for the scope and acceptance checks.

### مجموعة إعدادات العملاء الأفراد

المفتاح:

`individualCustomerSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `firstNameMandatory` | الاسم الأول — إلزام الحقل | اختيار منطقي |
| `middleNameMandatory` | الاسم الأوسط — إلزام الحقل | اختيار منطقي |
| `lastNameMandatory` | الاسم الأخير — إلزام الحقل | اختيار منطقي |
| `genderMandatory` | الجنس — إلزام الحقل | اختيار منطقي |
| `emailMandatory` | البريد الإلكتروني — إلزام الحقل | اختيار منطقي |
| `nationalityMandatory` | الجنسية — إلزام الحقل | اختيار منطقي |
| `companyMandatory` | الشركة — إلزام الحقل | اختيار منطقي |
| `nextOfKinNameMandatory` | اسم القريب — إلزام الحقل | اختيار منطقي |
| `nextOfKinContactNoMandatory` | رقم اتصال القريب — إلزام الحقل | اختيار منطقي |
| `mobileNoMandatory` | رقم الجوال — إلزام الحقل | اختيار منطقي |
| `phoneHomeMandatory` | هاتف المنزل — إلزام الحقل | اختيار منطقي |
| `phoneWorkMandatory` | هاتف العمل — إلزام الحقل | اختيار منطقي |
| `addressMandatory` | العنوان — إلزام الحقل | اختيار منطقي |
| `cityMandatory` | المدينة — إلزام الحقل | اختيار منطقي |
| `stateMandatory` | المنطقة — إلزام الحقل | اختيار منطقي |
| `zipCodeMandatory` | الرمز البريدي — إلزام الحقل | اختيار منطقي |
| `countryMandatory` | الدولة — إلزام الحقل | اختيار منطقي |
| `drivingExperienceMandatory` | خبرة القيادة — إلزام الحقل | اختيار منطقي |
| `salesPersonMandatory` | موظف المبيعات — إلزام الحقل | اختيار منطقي |
| `nationalIdMandatory` | رقم الهوية — إلزام الحقل | اختيار منطقي |
| `codeMandatory` | الكود — إلزام الحقل | اختيار منطقي |
| `driverLicenseMandatory` | رخصة القيادة — إلزام الحقل | اختيار منطقي |
| `referralMandatory` | اسم المرجع — إلزام الحقل | اختيار منطقي |
| `referralContactNoMandatory` | رقم اتصال المرجع — إلزام الحقل | اختيار منطقي |
| `doNotAllowDuplicateNationalId` | عدم السماح بتكرار رقم الهوية | اختيار منطقي |
| `residenceStatusRequiredForCustomers` | حالة الإقامة مطلوبة للعملاء | اختيار منطقي |
| `dateOfBirthMandatory` | تاريخ الميلاد — إلزام الحقل | اختيار منطقي |
| `minimumAge` | الحد الأدنى للعمر | Non-negative integer in years. Zero is the unset default. |
| `dateOfBirth` | تاريخ الميلاد | Date of Birth/Age radio, backed by the two Boolean flags |
| `age` | العمر | Date of Birth/Age radio, backed by the two Boolean flags |
| `vipCustomer` | عميل VIP | اختيار منطقي |
| `loyaltyNumber` | رقم الولاء | اختيار منطقي |
| `referral` | اسم المرجع | اختيار منطقي |
| `individualCustomerCustomField4` | حقل مخصص للعميل الفردي 4 | اختيار منطقي |
| `businessSourceBroker` | وسيط مصدر الأعمال | `CustomFieldType.Input = 0` |
| `creditCardLast4DigitsOnly` | آخر 4 أرقام من بطاقة الائتمان فقط | اختيار منطقي |
| `creditCardCvv` | رمز التحقق للبطاقة (CVV) | اختيار منطقي |
| `residenceStatus` | حالة الإقامة | اختيار منطقي |

### مجموعة إعدادات العملاء الشركات

المفتاح:

`companyCustomerSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `salesPerson` | موظف المبيعات | اختيار منطقي |
| `tradeLicense` | الرخصة التجارية | اختيار منطقي |
| `trn` | الرقم الضريبي | اختيار منطقي |
| `companyCustomerCustomField4` | حقل مخصص لعميل الشركة 4 | اختيار منطقي |

### مجموعة إعدادات المركبات

المفتاح:

`vehicleSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `branchMandatory` | الفرع — إلزام الحقل | اختيار منطقي |
| `yearMandatory` | السنة — إلزام الحقل | اختيار منطقي |
| `chassisNoMandatory` | رقم الشاسيه — إلزام الحقل | اختيار منطقي |
| `engineNoMandatory` | رقم المحرك — إلزام الحقل | اختيار منطقي |
| `engineCapacityMandatory` | سعة المحرك — إلزام الحقل | اختيار منطقي |
| `kMsMandatory` | الكيلومترات — إلزام الحقل | اختيار منطقي |
| `interiorColorMandatory` | اللون الداخلي — إلزام الحقل | اختيار منطقي |
| `exteriorColorMandatory` | اللون الخارجي — إلزام الحقل | اختيار منطقي |
| `fuelTankCapacityMandatory` | سعة خزان الوقود — إلزام الحقل | اختيار منطقي |
| `eTagMandatory` | ETag — إلزام الحقل | اختيار منطقي |
| `acrissCodeMandatory` | كود ACRISS — إلزام الحقل | اختيار منطقي |
| `vehicleTypeMandatory` | نوع المركبة — إلزام الحقل | اختيار منطقي |
| `fleetTypeMandatory` | نوع الأسطول — إلزام الحقل | اختيار منطقي |
| `ownershipMandatory` | المالكية — إلزام الحقل | اختيار منطقي |
| `returnDateMandatory` | تاريخ الإرجاع — إلزام الحقل | اختيار منطقي |
| `purchaseDateMandatory` | تاريخ الشراء — إلزام الحقل | اختيار منطقي |
| `registrationDateMandatory` | تاريخ التسجيل — إلزام الحقل | اختيار منطقي |
| `nextRegistrationDateMandatory` | تاريخ التسجيل القادم — إلزام الحقل | اختيار منطقي |
| `insurancePolicyNoMandatory` | رقم بوليصة التأمين — إلزام الحقل | اختيار منطقي |
| `warrantyInKmsMandatory` | الضمان بالكيلومترات — إلزام الحقل | اختيار منطقي |
| `warrantyInMonthsMandatory` | الضمان بالأشهر — إلزام الحقل | اختيار منطقي |
| `customField1Mandatory` | حقل مخصص 1 — إلزام الحقل | اختيار منطقي |
| `customField2Mandatory` | حقل مخصص 2 — إلزام الحقل | اختيار منطقي |
| `customField3Mandatory` | حقل مخصص 3 — إلزام الحقل | اختيار منطقي |
| `nextVehicleCustomAlert1Mandatory` | تنبيه مخصص للمركبة القادمة 1 — إلزام الحقل | اختيار منطقي |
| `nextVehicleCustomAlert2Mandatory` | تنبيه مخصص للمركبة القادمة 2 — إلزام الحقل | اختيار منطقي |
| `notesMandatory` | ملاحظات — إلزام الحقل | اختيار منطقي |
| `insuranceDatesMandatory` | تواريخ التأمين — إلزام الحقل | اختيار منطقي |
| `externalVehicleOwnerMandatory` | مالك المركبة الخارجي — إلزام الحقل | اختيار منطقي |
| `trafficFileIdForOwnVehicleMandatory` | رقم ملف المرور للمركبة الخاصة — إلزام الحقل | اختيار منطقي |
| `customField1` | حقل مخصص 1 | اختيار منطقي |
| `vehicleCustomAlert2` | تنبيه مخصص للمركبة 2 | اختيار منطقي |
| `customField2` | حقل مخصص 2 | اختيار منطقي |
| `externalVehicleOwner` | مالك المركبة الخارجي | اختيار منطقي |
| `customField3` | حقل مخصص 3 | اختيار منطقي |
| `showOnlyFewerDetailForTheVehicleType` | عرض تفاصيل أقل لنوع المركبة | اختيار منطقي |
| `vehicleCustomAlert1` | تنبيه مخصص للمركبة 1 | اختيار منطقي |
| `showCustomField1AfterPlateNoGrid` | عرض الحقل المخصص 1 بعد شبكة رقم اللوحة | اختيار منطقي |
| `investor` | مستثمر | اختيار منطقي |
| `mortgage` | رهن | اختيار منطقي |
| `leaseToOwn` | إيجار منتهي بالتمليك | اختيار منطقي |

### مجموعة إعدادات الاتفاقيات

المفتاح:

`agreementSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `advancePaymentIndividualCustomerMandatory` | الدفع المقدم للعميل الفردي — إلزام الحقل | اختيار منطقي |
| `returnDateMandatory` | تاريخ الإرجاع — إلزام الحقل | اختيار منطقي |
| `depositIndividualCustomer` | التأمين (عميل فردي) | اختيار منطقي |
| `insuranceCompanyAndClaimNo` | شركة التأمين ورقم المطالبة | اختيار منطقي |
| `expectedEndDate` | تاريخ الانتهاء المتوقع | اختيار منطقي |
| `securityDepositDefaultExpiryDays` | الأيام الافتراضية لانتهاء صلاحية التأمين | Nullable non-negative integer days |
| `isClosed` | مغلق | اختيار منطقي |

### مجموعة إعدادات الإشعار الدائن

المفتاح:

`creditNoteSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `reason` | السبب | اختيار منطقي |
| `reasonNotes` | ملاحظات السبب | اختيار منطقي |

### مجموعة إعدادات قيود اليومية

المفتاح:

`jvSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `employeeSelectionIsOptionalForControlAccounts` | اختيار الموظف اختياري لحسابات المراقبة | اختيار منطقي |
| `costCenterRequired` | مركز التكلفة مطلوب | اختيار منطقي |

### مجموعة إعدادات الفواتير

المفتاح:

`billSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `costCenterRequired` | مركز التكلفة مطلوب | اختيار منطقي |
| `customFieldOneIsMandatoryInBill` | الحقل المخصص الأول إلزامي في الفاتورة | اختيار منطقي |

### مجموعة إعدادات الدفع

المفتاح:

`paymentSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `costCenterRequired` | مركز التكلفة مطلوب | اختيار منطقي |

### Purchase Order settings

Section key `poSettings`. These options are saved in `POSettings`.

| Property | Setting | Type |
|---|---|---|
| `makePONotesUnique` | Make PO Notes Unique | Boolean |
| `paymentTerms` | Payment Terms | Boolean |
| `deliveryTerms` | Delivery Terms | Boolean |
| `warrantyTerms` | Warranty Terms | Boolean |
| `otherTerms` | Other Terms | Boolean |
| `referenceDate` | Reference Date | Boolean |
| `referenceNo` | Reference No | Boolean |
| `contactPerson` | Contact Person | Boolean |
| `paymentTermsNew` | Payment Terms New | Boolean |
| `customFieldInPOVoucherLines` | Custom Field in PO Voucher Lines | Boolean |

### مجموعة إعدادات الموردين

المفتاح:

`supplierSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `showSupplierBank` | عرض تفاصيل بنك المورد | اختيار منطقي |
| `contactPerson` | الشخص المسؤول | اختيار منطقي |
| `creditPeriod` | فترة الائتمان | اختيار منطقي |

### مجموعة إعدادات الموظفين

المفتاح:

`staffSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `showExpiryDateOfDocumentsInStaffTable` | عرض تاريخ انتهاء المستندات في جدول الموظفين | اختيار منطقي |

### مجموعة إعدادات الفواتير

المفتاح:

`invoiceSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `commission` | العمولة | اختيار منطقي |
| `invoiceTermsAndConditionNotes` | ملاحظات الشروط والأحكام للفاتورة | اختيار منطقي |

### مجموعة إعدادات الأصناف

المفتاح:

`itemSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `makeModelForParts` | الطراز/الموديل لقطع الغيار | اختيار منطقي |

### مجموعة إعدادات الحسابات

المفتاح:

`accountSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `externalAccountCode` | كود الحساب الخارجي | اختيار منطقي |

### مجموعة إعدادات الوظائف

المفتاح:

`jobSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `vehicleQualityCheckReportMandatoryForJobClosing` | تقرير فحص جودة المركبة إلزامي لإغلاق الوظيفة | اختيار منطقي |
| `addCategoriesInJob` | إضافة فئات في الوظيفة | اختيار منطقي |

### مجموعة إعدادات إرجاع الأصناف

المفتاح:

`itemReturnSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `notesReturnReasonMandatoryForItemReturn` | الملاحظات/سبب الإرجاع إلزامي لإرجاع الصنف | اختيار منطقي |

### مجموعة إعدادات طلب الشراء

المفتاح:

`purchaseRequestSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `simplePurchaseRequest` | [طلب شراء بسيط] | اختيار منطقي |

### Rental Quotation settings

Section key `rentalQuotationSettings`. The workspace maps the stored
`QuotaionValidity` property to `quotationValidity`. The number of default
validity days belongs to [Common settings](COMMON_SETTINGS_BY_SCREEN.md).

| Property | Setting | Type |
|---|---|---|
| `quotationValidity` | Quotation Validity | Boolean |
| `enquiryRef` | Enquiry Ref. | Boolean |
| `projectName` | Project Name | Boolean |
| `projectLocation` | Project Location | Boolean |
| `enquiryDate` | Enquiry Date | Boolean |
| `onHireDate` | On Hire Date | Boolean |
| `offHireDate` | Off Hire Date | Boolean |

### مجموعة إعدادات استفسار التأجير

المفتاح:

`leaseInquirySettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `leaseInquiryCustomField1` | حقل مخصص لاستفسار التأجير 1 | اختيار منطقي |

### مجموعة إعدادات عروض أسعار الليموزين

المفتاح:

`limoQuotationSettings`

| الخاصية | الشرح المعروض | المجال المعلن |
|---|---|---|
| `contactPersonName` | اسم الشخص المسؤول | اختيار منطقي |
| `paymentMethod` | طريقة الدفع | اختيار منطقي |
| `paymentTerms` | شروط الدفع | اختيار منطقي |
| `pickUpDateTime` | تاريخ ووقت الاستلام | اختيار منطقي |
| `dropOffDateTime` | تاريخ ووقت التسليم | اختيار منطقي |

## صفحة مراكز التكلفة

المسار:

`/Settings/costCenters`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/cost-centers/cost-centers.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | isMandatory | مطلوب للحسابات المالية (P&L/Prepaid) | منطقي |
| الصفحة | costCenterId | مركز التكلفة الافتراضي (مجموعة 1) | اختيار |

## صفحة المعدات

المسار:

`/Settings/equipment`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/equipment/equipment.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | isTimeSheetMandatoryForRentalInvoicing | هل سجل الوقت إلزامي لفوترة الإيجار | منطقي |

## صفحة العطلات

المسار:

`/Settings/holidaysSetting`

المصدر: [قالب الصفحة](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/holidays-setting/holidays-setting.component.html>).

| القسم | مفتاح التحكم | الوصف المعروض | نوع الواجهة |
|---|---|---|---|
| الصفحة | keyword | راجع التسمية في القالب | نص/قيمة بحسب العقد |
| الصفحة | name | اسم  | نص/قيمة بحسب العقد |
| الصفحة | date | تاريخ  | نص/قيمة بحسب العقد |

