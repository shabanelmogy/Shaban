# إعادة اختبارات التكلفة والمخزون

| Status | Owner verification pending |
| --- | --- |
| Draft | yes |

ترتبط الجولة بـ[SC01 إلى SC12](../../QA_EXECUTION_TRACKER.md#stock-costing). تقتصر النتيجة على السيناريو المنفذ تحت كل بند. لا تغيّر قرارات السياسة المحاسبية أو حالة الاعتماد. يحتوي [سجل الاختبارات](tests.csv) على الاسم الكامل والدفعة ومدة الحالة بالمللي ثانية.

شُغّل SQL محليًا في tempdb باستخدام جداول مؤقتة ذات أسماء فريدة واتصال مستقل عن التطبيق. احتوت دفعة reports على 90 حالة من StockMovementSqlTests. نجحت 85 وتجاوزت خمس المهلة في التصفح التفصيلي. أزيل تكرار الاستعلامات الفرعية لصافي الحركة والرصيد من استعلام الصفحة. يظل حساب الإجماليات على كامل النتيجة المفلترة، ثم تحسب القيم المشتقة للسطر في الصفحة. لم نغيّر مهلة SQL أو أسعار التكلفة أو ترتيب النتائج.

| الحالة | مثال يُبحث عنه في ملف النتائج | ما تحقق محليًا |
| --- | --- | --- |
| SC01 | DraftShortageExactDepletionAndReplayStayInTheSourceBranch | العجز والنفاد الدقيق وإعادة الطلب |
| SC02 | DestinationReaderSeesOnlyIncomingEffectAndCannotOpenTransfer | عزل الطرف المقابل مع ظهور أثر الوارد فقط |
| SC03 | CompetingIssuesCannotBothConsumeFourOfFive | لا ينجح صرفان متنافسان على الرصيد نفسه |
| SC04 | TransferReversalWaitsForDestinationConsumptionToBeUndone | منع العكس بعد استهلاك الوجهة |
| SC05 | CommonAutoIssueFlagAndReceiptChoiceAreIndependentAtApproval | استقلال إعداد الصرف التلقائي عن اختيار الاستلام. لا يثبت وجود إعداد للسالب |
| SC06 | BothReportsBlendPostedOpeningAndHigherPricedReceipt | تطابق متوسط الافتتاح والاستلام بين التقريرين |
| SC07 | RegisteredSupplierBillPostsDiscountAndInputTaxWithoutReceivingTwice | الخصم وضريبة المدخلات دون مضاعفة المخزون. لم يُثبت كل توزيع للتكاليف الإضافية |
| SC08 | FractionalOpeningCostPersistsThroughAPriceChangeAndPartialWorkshopReturn | تكلفة كسرية وتغير السعر ومرتجع جزئي |
| SC09 | TransferValuationAtHigherDestinationRatePreservesBranchSum | ثبات القيمة الكلية مع اختلاف أسعار الفرعين. تشمل الجولة سعرًا مساويًا ووجهة دون افتتاح |
| SC10 | ZeroBalanceThenNewReceiptRetainsQuantityAndCurrentCostBasis | النفاد ثم الاستلام. اختُبر أيضًا أثر الاستلام بأثر رجعي وحد منتصف الليل |
| SC11 | WorkshopStockThroughMonthAndFiscalYearClosing | تكلفة الورشة والإقفال الشهري والسنوي ضمن بيانات معزولة |
| SC12 | ReturnSourcesLegacyDeficitCannotBeCoveredByALaterIssue | عجز تاريخي لا يغطيه صرف لاحق. قارنت الجولة أيضًا 29 صنفًا في الديمو دون إعادة كتابة مستندات |

اجتازت الحالات الخمس التي فشلت أولًا دفعة remaining. نجحت كذلك اختبارات التصفح وقراءة التحويلات والمرتجعات وإعادة بناء عشرة آلاف حركة استلام. استغرق اختبار العشرة آلاف 16.22 ثانية في recheck شاملة التجهيز. قياسه يختلف عن زمن تصدير عشرة آلاف صف من المتصفح. لا يُستنتج اجتياز D12 من هذا الرقم.

لإعادة الفحص شغّل مشروع SiGma.BranchAccess.Tests بإعداد Release ومتغير SIGMA_STOCK_SQL_TEST بقيمة 1 ومرشح FullyQualifiedName~StockMovementSqlTests على SQL Express محلي. تُراجع النتائج على مستوى الدفعة لأن الإعادات تتداخل مع الجولة الأصلية.
