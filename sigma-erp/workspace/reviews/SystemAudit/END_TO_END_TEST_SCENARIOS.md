# سيناريوهات القبول المتكاملة

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

[تغطية المسح](DATA_RESET_COVERAGE.md) · [سجل التنفيذ](QA_EXECUTION_TRACKER.md) · [العيوب](DEFECT_REGISTER.md) · [المحاسبة](ACCOUNTING_VALIDATION_MATRIX.md) · [التكامل](INTEGRATION_TEST_MATRIX.md) · [التجاوب](RESPONSIVE_UI_QA_MATRIX.md) · [اختبارات منع التراجع](REGRESSION_TEST_MATRIX.md) · [القبول](QA_ACCEPTANCE_CRITERIA.md)

هذه خطة اختبار، لم يُنفّذ أي سيناريو هنا. تبدأ بحسابات اختبار منفصلة ومبالغ اصطناعية وفترة مفتوحة وأخرى مغلقة. سجّل الشركة والفرع والدور والإصدار والتاريخ والعملة وطريقة التقريب قبل المقارنة. حالات الأعطال تستخدم محاكاة مخصّصة. لا إرسال خارجي أو مسح أو ترحيل مالي على قواعد حية.

لكل صف نفّذ المسار العادي وحالة الحد والخطأ وإعادة المحاولة حيث تنطبق. أعد الحالة إلى نقطة بداية معلومة قبل السيناريو التالي، ووثّق المتوقع والفعلي ومعرّف المستند ومرجع القيد والدليل المنقح ومسؤول التحقق. عند غياب قرار، سجّل الحجب بدل افتراض النتيجة.

## Execution instructions

Use [one start checklist](EXECUTION_READINESS.md#start), [cycle scope](QA_EXECUTION_TRACKER.md#scope) and the [cycle dashboard](QA_PROGRESS_DASHBOARD.md). Add the [platform ledger](PLATFORM_QA_MATRIX.md) for I02–I11 where applicable. Include [compatibility](PERFORMANCE_AND_RECOVERY.md#history) and [recovery](PERFORMANCE_AND_RECOVERY.md#recovery) on changed reads and writes.

Use the [case index](QA_EXECUTION_TRACKER.md) for current status. The original T01–T28 result lines describe the planning baseline. Record each attempt once in the ledger, including links to related matrix checks. T15 covers Receipt and T29 covers Payment. T13 covers the eligible approval paths in the [current approval register](../ERP_APPROVAL_CURRENT_STATE.md). Separate unsupported actions from failed actions.

<a id="boundaries"></a>

## Execution boundaries

Use [K001–K200](QA_EXECUTION_TRACKER.md#variants) alongside the applicable T journey. If no journey covers the action, record the K variant independently. Add a control with a different branch or state, a denied action, a retry where applicable and the downstream comparison. Keep the operation open if a required owner or expected rule is missing.

| Source review | What can be checked | Evidence still needed |
| --- | --- | --- |
| [K066](IMPACT_FLEET_AND_OPERATIONS.md#detail-066) · [K067](IMPACT_FLEET_AND_OPERATIONS.md#detail-067) · [K068](IMPACT_FLEET_AND_OPERATIONS.md#detail-068) | Fines, Salik and Darb expose unavailable download and processing paths. Check the notice and unchanged destination counts. | Separate import result, row rejection, repeat handling and downstream charge by provider. |
| [K154](IMPACT_IMPORTS_AND_CONTROLS.md#detail-154) · [K155](IMPACT_IMPORTS_AND_CONTROLS.md#detail-155) · [K156](IMPACT_IMPORTS_AND_CONTROLS.md#detail-156) · [K161](IMPACT_IMPORTS_AND_CONTROLS.md#detail-161) | The CSV wrappers supply columns. The shared submit gate requires prepare and submit bindings. Verify mapping and absence of a committed batch. | A connected handler, accepted and rejected row counts, destination IDs and duplicate policy. Keep typed imports separate. |
| [K061](IMPACT_FLEET_AND_OPERATIONS.md#detail-061) · [K070](IMPACT_FLEET_AND_OPERATIONS.md#detail-070) | Fleet reminders invoke email delivery. Require an isolated stub for this variant. Lease SMS exposes a simulation path. | Independent delivery evidence if delivery is part of the approved scope. No external delivery in these checks. |
| [K170](IMPACT_IMPORTS_AND_CONTROLS.md#detail-170) | Voucher number change exposes an unavailable state. Compare identifiers before and after the UI check. | Approved numbering contract and a real change record before claiming renumbering. |
| [K190](IMPACT_IMPORTS_AND_CONTROLS.md#detail-190) | Review availability, preview and counts only. | Reconcile scope and retention in [data ownership](DATA_RESET_COVERAGE.md#impact-ownership). No reset is part of this variant. |
| [K193](IMPACT_IMPORTS_AND_CONTROLS.md#detail-193)–[K195](IMPACT_IMPORTS_AND_CONTROLS.md#detail-195) | Three routes share one loan report component. Compare the selected report mode, query and filtered output. | Source bill, vehicle, finance bank, principal, interest and effective installment population for each mode. |

<a id="t01"></a>

### T01 · عميل أجله 0 ثم 15 يومًا. ولّد بتاريخ 20 ديسمبر

استحقاق فوري ثم 4 يناير التالي على المسار الدوري. عدّل الأجل بعد الترحيل وطابق الاستحقاق القديم وكشف العميل.

المرجع — [X01](CROSS_SCREEN_IMPACT_REGISTER.md#x01). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t02"></a>

### T02 · عميل بتعرض 100 وحدّ 100 ثم 99 ثم 0

تتغير علامة التجاوز عند تجاوزه فقط. الصفر بلا سقف حسب عقد الإيجار. افحص تغير التعرض بعد المعاينة وأثره على إعادة التحقق.

المرجع — [X02](CROSS_SCREEN_IMPACT_REGISTER.md#x02). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t03"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T03 · جهتان في عقد واحد وسائق مستقل ضريبيًا. جرّب رقم فوترة ثم فراغه

طابق التصنيف ونسبة كل مستفيد والرقم البديل للشركة وتوازن القيد. يبقى الفرق بين الصفري والمعفى في البيانات والمخرجات.

المرجع — [X03](CROSS_SCREEN_IMPACT_REGISTER.md#x03). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t04"></a>

### T04 · قاعدة شهرية وعقد يقطع نهاية فبراير مع قاعدة Lease خاصة ثم غائبة

اثبت أسبقية الخاص ثم العام في Lease وحماية الفترات المستهلكة. قارن المقدم واللاحق دون فجوة أو تكرار.

المرجع — [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t05"></a>

### T05 · عميل بلا عملة ثم بعملة أساسية ثم أجنبية. أنشئ Miscellaneous وقارن بالإيجار

يتبع [تنفيذ المرحلة 3.7](PHASE_THREE_SEVEN_CURRENCY.md) الرصيد من سعر الاعتراف حتى التقييم والتخصيص والعكس. اختبر التحصيل والسداد الجزئي والكامل دون تجاوز منع الترحيل الحالي.

افحص منع العملة الأجنبية في مسار الإنشاء الحالي دون قيد جزئي، ورفض تبديل العميل لعملة مختلفة عند التعديل، وتوليد الإيجار بالأساسية.

المرجع — [X05](CROSS_SCREEN_IMPACT_REGISTER.md#x05). النتيجة — تنفيذ جزئي على سندات القبض والصرف فقط بواسطة Codex يوم 14 ديسمبر 2026. [اختبار العملة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variant-follow-up). [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t06"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T06 · خصم عميل 10% مع سعر 100 وبدون خصم يدوي ثم بخصم يدوي موجب

تحقق من تطبيق افتراضي العميل مرة واحدة عند توافر شروطه. افصل قيمة الخصم اليدوي عن نسبة العميل وتحقق من بنود الفاتورة.

المرجع — [X06](CROSS_SCREEN_IMPACT_REGISTER.md#x06). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t07"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T07 · مخالفة وعبور سالك ودرب لكل مستفيد، مرجع مكرر ورسم ثابت أو نسبي

لا يتكرر الحدث. تأكد من قيمة الرسم المحفوظة والطريقة المستقلة أو المجمعة بعد تغيير البطاقة وراجع قيود العكس.

المرجع — [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t08"></a>

### T08 · إرسال موقوف ثم مفعّل مع وسيلة إرسال وهمية فقط

افحص إنشاء طلب البريد عند الطلب مرة واحدة والوجهة المحفوظة ومصير المحاولة الفاشلة. لا ترسل لعميل فعلي.

المرجع — [X08](CROSS_SCREEN_IMPACT_REGISTER.md#x08). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t09"></a>

### T09 · ثلاثة عقود لشركة في مشروعين وفرعين ثم عقد بلا مشروع

تحقق من مفتاح التجميع في نفس الفرع ومن الفصل باختلاف الفرع أو المشروع، والرجوع إلى العقد عند غياب المشروع.

المرجع — [X09](CROSS_SCREEN_IMPACT_REGISTER.md#x09). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t10"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T10 · غيّر تجميع الرسوم مع الحفاظ على البنود نفسها

تحقق من حفظ الخيار ومنع دمج قيم متعارضة. اعتمد المالك [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03) بالإبقاء على العرض والتجميع والقيود الحالية. [توثيق القرار](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07).

المرجع — [X10](CROSS_SCREEN_IMPACT_REGISTER.md#x10). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t11"></a>

### T11 · عدّل التعرفة والحظر بين العرض والحجز والتسليم

طبّق [D04](BUSINESS_RULES_DECISION_REGISTER.md#d04). راقب التحذير في العرض ومنع الحجز الجديد والتسليم والتمديد والسماح بالعودة والتسوية. قارن سعر الحجز المؤكد بحجز جديد بعد تعديل التعرفة.

المرجع — [X11](CROSS_SCREEN_IMPACT_REGISTER.md#x11). بدأ [الاختبار الجزئي](QA_EXECUTION_TRACKER.md#wave-three-01) يوم ١٦ ديسمبر ٢٠٢٦. الحالة مفتوحة.

<a id="t12"></a>

### T12 · عقد ينقصه مرفق مطلوب ثم أضف المرفق وغيّر ترتيب المستندات

طبّق [D05](BUSINESS_RULES_DECISION_REGISTER.md#d05). احفظ مسودة بلا ملفات، واختبر منع التسليم ثم نجاحه بعد استكمال المستندات مع إعادة فحص التوافر. قارِن ترتيب القائمة في الإيجار وLease. تغيير الطباعة مؤجل.

المرجع — [X12](CROSS_SCREEN_IMPACT_REGISTER.md#x12). بدأ [الاختبار الجزئي](QA_EXECUTION_TRACKER.md#wave-three-01) يوم ١٦ ديسمبر ٢٠٢٦. الحالة مفتوحة.

<a id="t13"></a>

### T13 · مستند مؤهل بلا مستويات ثم بمستوى ثم بدورة قائمة. كرر بربط حساب ناقص

الاعتماد المباشر أو النهائي للمستند المربوط ينتج قيدًا واحدًا. فشل الترحيل لا يترك قرارًا مكتملًا. راجع رفض غير المخول وحالة الفرع.

المرجع — [X13](CROSS_SCREEN_IMPACT_REGISTER.md#x13). النتيجة — تنفيذ جزئي بواسطة Codex يوم 14 ديسمبر 2026. [مستويات الاعتماد وإعادة الاعتماد](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests).

For [D11](BUSINESS_RULES_DECISION_REGISTER.md#d11) check the approval task list with an assigned operator, a view-only branch and an operator with no assignment. Compare direct navigation, visibility and the server decision with [the approval register](../ERP_APPROVAL_CURRENT_STATE.md). Record unsupported scopes separately.

For T13 apply the [lifecycle matrix](DOCUMENT_LIFECYCLE_MATRIX.md) and compare the [four direct approval exclusions](DOCUMENT_LIFECYCLE_MATRIX.md#exceptions) with one eligible control.

<a id="t14"></a>

### T14 · غيّر إعدادًا في كل من شاشتي HR ثم افتح الأخرى وشغّل احتسابًا معزولًا

لا تُفقد الحقول الأخرى. يرفض المحرك الخيارين غير المدعومين وفق المصدر الحالي ولا يكوّن مسيرًا جزئيًا.

المرجع — [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14). فشل [الحفظ الأول](PHASE_FIVE_HRM_AUDIT_RESULTS.md#settings) ثم نجحت [إعادة الفحص المحلية](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-02). ما زال الحفظ عبر HTTP مطلوبًا. 20 ديسمبر 2026 · Codex.

<a id="t15"></a>

### T15 · سند قبض نقدي ثم بنكي، فرع ثانٍ وربط ناقص ثم إعادة محاولة

طابق المصدر وحساب الطرف وحساب البنك أو الوسيلة بالعملة والفرع. عند تعذر الربط لا يتبقى قيد ناقص.

المرجع — [X15](CROSS_SCREEN_IMPACT_REGISTER.md#x15). النتيجة — تنفيذ جزئي في بيئة محلية معزولة يوم 14 ديسمبر 2026 بواسطة Codex. [القبض واستعادة الربط](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#controls).

Extend T15 through [receipt controls](VOUCHER_QA_VARIANTS.md#vq15), including supplier, staff, general, deposit and Advance Tax Receipt.

<a id="t16"></a>

### T16 · تأمين مرتبط بسند ثم تأمين غير مرتبط ثم فرع غير مسموح

يظهر المستند الصحيح لصاحب الصلاحية فقط. لا يُنشأ اعتماد للتأمين فوق اعتماد السند. راجع تسوية الشيك وإلغاء السند.

المرجع — [X16](CROSS_SCREEN_IMPACT_REGISTER.md#x16). النتيجة — تنفيذ جزئي في بيئة محلية معزولة يوم 14 ديسمبر 2026 بواسطة Codex. [اختبارات إتاحة التأمين فقط](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#automation).

<a id="t17"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T17 · فاتورة مقدم مستقلة بمبلغ 100. حصّل 40 ثم 60 ورحّل، خصص 70 ثم حاول 31

قبل اكتمال التحصيل لا حفظ، والمتبقي بعد التخصيص 30. لا تخصيص زائد أو مزدوج. اختبر العكس ومصدر السند كحالتين مستقلتين.

المرجع — [X17](CROSS_SCREEN_IMPACT_REGISTER.md#x17). النتيجة — تنفيذ جزئي بواسطة Codex يوم 14 ديسمبر 2026. [إعادة طلب تخصيص دفعة مقدمة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex. · [Z2-06](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06)

<a id="t18"></a>

### T18 · موظف له يوم عطلة وإضافي وخصم. احتسب مسيرًا ثم اعتمادًا وصرفًا تجريبيًا

طابق مكونات الراتب حسب العقد وقيد الاستحقاق والصرف والأستاذ. يمنع الصرف المكرر أو اختلاط الفروع.

المرجع — [X18](CROSS_SCREEN_IMPACT_REGISTER.md#x18). نجحت [عينة الاحتساب والحفظ](PHASE_FIVE_HRM_AUDIT_RESULTS.md#payroll) محليًا. نجحت [عينة الصرف المعزولة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-03) من مسير مجهّز مسبقًا. تبقى الدورة المتصلة من الواجهة. 20 ديسمبر 2026 · Codex.

<a id="t19"></a>

### T19 · قارن مركز تكلفة مفقودًا ومركزًا غير نشط بين فاتورة شراء وسند دفع

تحقق من مصدر الإلزام في كل عملية. ينتظر التعارض D06. طابق المركز بالقيد وتقرير المصروف.

المرجع — [X19](CROSS_SCREEN_IMPACT_REGISTER.md#x19). النتيجة — لم يُنفذ. الدليل والمسؤول والتاريخ — بانتظار التحقق.

<a id="t20"></a>

### T20 · مستخدمان وفرعان وشركتان. غيّر إعدادًا من نافذة بينما توجد مسودة في الأخرى

لا تنتقل قيمة بين الشركات ولا تفقد المسودة. ميّز غياب الإعداد عن فشل القراءة وصلاحية الإعداد عن صلاحية استعماله.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). النتيجة — نجح اختبار المسودة في نافذتين وعزل إعداد الترقيم بين شركتين محليًا. [دليل التشغيل](PHASE_ZERO_AUDIT_RESULTS.md#local-followup) · Codex · 14 ديسمبر 2026.

<a id="t21"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T21 · طلب شراء ثم استلام جزئي وفاتورة مورد ومرتجع وسداد

طابق الكميات والمخزون والتكلفة والضريبة والذمم والقيد. تحقّق من منع تكرار المصدر بعد إعادة المحاولة.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). النتيجة — تنفيذ جزئي. [التجربة الأولى](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [النتائج وحدود التحقق](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 16 ديسمبر 2026 · Codex.

<a id="t22"></a>

### T22 · حجز ثم تسليم وتمديد وإرجاع وتسوية وفاتورة وإشعار دائن وتحصيل

طابق جاهزية المركبة وسجل العقد وذمة المستفيد وانعكاس التسوية دون تكرار الفوترة الدورية. راجع إشعارًا بعد إقفال الفترة.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). بدأ [الاختبار الجزئي](QA_EXECUTION_TRACKER.md#wave-three-01) يوم ١٦ ديسمبر ٢٠٢٦. الحالة مفتوحة.

<a id="t23"></a>

### T23 · أضف في نموذج اختبار افتراضي جدول إعداد وجدول حركة وطفلًا بلا تصنيف

مستهدف لفحص التغطية المقترح. يرصد عدم التصنيف وفرق تغير الاسم واعتماديات الجداول دون حذف أي صف.

المرجع — [قرار المسح](DATA_RESET_COVERAGE.md). النتيجة — تحقق جزئي في [جولة 21 ديسمبر](FINAL_ACCEPTANCE_REVIEW.md). ما زال اعتماد مالك البيانات مطلوبًا.

<a id="t24"></a>

### T24 · قارن توقعات النطاقات لشركتين في نموذج معزول مع أصل مشترك وافتتاح وحركة عادية

المعاينة تفسر الاختيار والاستثناء. لا تشمل بيانات الشركة الأخرى أو تمس المحمي. التراجع الفعلي يحتاج تفويضًا ونسخة معزولة.

المرجع — [قرار المسح](DATA_RESET_COVERAGE.md). النتيجة — تحقق جزئي في [جولة 21 ديسمبر](FINAL_ACCEPTANCE_REVIEW.md). ما زال اعتماد مالك البيانات مطلوبًا.

For [D11](BUSINESS_RULES_DECISION_REGISTER.md#d11) verify the Data Reset entry against the tenant administrator policy and environment switch using a simulated authorization check. Denied users must not reach a protected preview. Do not issue a reset.

<a id="t25"></a>

### T25 · قارن كشف الحساب وميزان المراجعة وقائمة الدخل بعد قبض وعكس وإقفال

تتساوى مجاميع المدين والدائن في العملة الأساسية ويطابق الختامي الافتتاح والحركات. قارن التصفية والطباعة والتصدير والقيم المدوّرة.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). النتيجة — تنفيذ جزئي في بيئة محلية معزولة يوم 14 ديسمبر 2026 بواسطة Codex. [الأستاذ وميزان المراجعة](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#reports).

<a id="t26"></a>

### T26 · بدّل حالة الاشتراك في بيئة محاكاة إلى صالحة ومنتهية وخدمة تحقق متعذرة

تُميّز نتيجة التحقق غير المتاحة عن الاشتراك المنتهي. لا تنقل سياق الشركة إلى شركة أخرى. اختبر الدخول واستئناف العمل بعد التعافي.

المرجع — [مرجع](../SUBSCRIPTION_ERP_PLAN_ACCESS_CONTRACT_FREEZE.md). النتيجة — نجح التحقق محليًا عند صلاحية الاشتراك وانتهائه وتعطّل خدمة التحقق والتعافي. [دليل التشغيل](PHASE_ZERO_AUDIT_RESULTS.md#sessions) · Codex · 14 ديسمبر 2026.

<a id="t27"></a>

### T27 · نفذ عمليتي حفظ متزامنتين في فرعين ثم أعد طلبًا سبق نجاحه

تحقق من قاعدة تسلسل الرقم ونطاق الفرع ومنع تكرار الأثر. قارن المفتاح وإعادة المحاولة والرسالة ووقت الاستجابة.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). النتيجة — لم يُنفذ. الدليل والمسؤول والتاريخ — بانتظار التحقق.

<a id="t28"></a>

### T28 · قارن شاشة قائمة وتحرير وحوار وتقرير بالعربية والإنجليزية وعلى عرض ضيق

تظل الإجراءات والتنقل ولوحة المفاتيح والأرقام والتاريخ والطباعة قابلة للاستخدام. لا يُفقد سياق الفلاتر أو تعديل غير محفوظ.

المرجع — [الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves). النتيجة — لم يُنفذ. الدليل والمسؤول والتاريخ — بانتظار التحقق.

## Additional business scenarios

Start from an isolated known balance, compare the stored and displayed outcome, retry the same operation, then check a denied role or branch. Capture the source ID, dependent record, totals before and after and any eligible cancellation. Confirm the expected rule before using synthetic amounts. Record each variant separately.

<a id="t29"></a>

### T29 · Payment method and source → disbursement → ledger

Resolve the branch, funding account and counterparty at approval. Compare cash, bank and transfer with a missing link. Preserve posted currency and balance on retry.

[X20](CROSS_SCREEN_IMPACT_REGISTER.md#x20) · [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) · [Attempt status](QA_EXECUTION_TRACKER.md#qt29)

Extend T29 through the [voucher variants](VOUCHER_QA_VARIANTS.md) including separate draft and posted allocation, advance, source-owned refunds and the direct job versus stock distinction.

<a id="t30"></a>

### T30 · Invoice → allocated credit note → receivable

Allocate part of a taxable invoice, then the remainder. Reconcile the original basis, tax share and remaining capacity. A duplicate must not consume capacity twice.

[X21](CROSS_SCREEN_IMPACT_REGISTER.md#x21) · [A05](ACCOUNTING_VALIDATION_MATRIX.md#a05) · [Attempt status](QA_EXECUTION_TRACKER.md#qt30)

<a id="t31"></a>

### T31 · Source document → debit note → counterparty

Identify the approved note type and source side before selecting accounts. Reconcile the signed variance, tax and outstanding balance for that side only.

[X22](CROSS_SCREEN_IMPACT_REGISTER.md#x22) · [A06](ACCOUNTING_VALIDATION_MATRIX.md#a06) · [Attempt status](QA_EXECUTION_TRACKER.md#qt31)

<a id="t32"></a>

### T32 · Cheque receipt → maturity or return → bank

Capture the instrument, account and branch at receipt. Compare outstanding, matured and returned paths separately. No double clearance.

Test an earlier maturity date and compare a returned instrument with a direct receipt Void. [V30–V33](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates)

[X23](CROSS_SCREEN_IMPACT_REGISTER.md#x23) · [A07](ACCOUNTING_VALIDATION_MATRIX.md#a07) · [Attempt status](QA_EXECUTION_TRACKER.md#qt32)

<a id="t33"></a>

### T33 · Cheque payment → clearance or cancellation → bank

Trace one instrument to one payment. Compare an outstanding cheque with a cleared one and challenge a second clearance.

Check single and bulk dates and a second cancellation. [V31–V32](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates)

[X24](CROSS_SCREEN_IMPACT_REGISTER.md#x24) · [A08](ACCOUNTING_VALIDATION_MATRIX.md#a08) · [Attempt status](QA_EXECUTION_TRACKER.md#qt33)

<a id="t34"></a>

### T34 · Eligible card receipts → settlement batch → bank

Lock selected receipts to the batch, reconcile gross, explicit fees and bank net. Check how cancellation affects eligibility.

Compare the receipt snapshot with the posted tax. Try restoring the old batch after replacement. [V34–V36](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#card-replay)

[X25](CROSS_SCREEN_IMPACT_REGISTER.md#x25) · [A09](ACCOUNTING_VALIDATION_MATRIX.md#a09) · [Attempt status](QA_EXECUTION_TRACKER.md#qt34)

<a id="t35"></a>

### T35 · Cash receipts → deposit → reconciliation

Match one branch and cash source to one bank deposit. Verify cash leaves once, bank receives once and no new customer income appears.

Reject a one-cent difference, then match, release and void. [V35](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-match)

[X26](CROSS_SCREEN_IMPACT_REGISTER.md#x26) · [A10](ACCOUNTING_VALIDATION_MATRIX.md#a10) · [Attempt status](QA_EXECUTION_TRACKER.md#qt35)

<a id="t36"></a>

### T36 · Journal lines → approval → effective ledger

Check account scope, original period, currency precision, opening lines and settlement reservations. Reconcile balance before and after cancellation.

[X27](CROSS_SCREEN_IMPACT_REGISTER.md#x27) · [A11](ACCOUNTING_VALIDATION_MATRIX.md#a11) · [Attempt status](QA_EXECUTION_TRACKER.md#qt36)

<a id="t37"></a>

### T37 · Approved payroll → salary voucher → staff ledger

نجحت [قراءة قسائم مجهزة مسبقًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#payroll) في 20 ديسمبر 2026. نجح [الصرف والإلغاء محليًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-03) و[فحص قيود نوفمبر](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04). [طابقت كشوف الموظفين الـ12 الأستاذ](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05) في الواجهة والتصدير عن فترة الترحيل في ديسمبر. في [اختبار التسوية النهائية المحلي](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06)، أعاد الإلغاء كامل المبلغ المستحق وظل قيد الاستحقاق مانعًا للتعديل. بقيت إعادة تجربة الإلغاء من النسخة المنشورة.

Separate the accrual and disbursement. Check remaining payable by employee and payroll-owned cancellation status on list and detail.

[X28](CROSS_SCREEN_IMPACT_REGISTER.md#x28) · [A12](ACCOUNTING_VALIDATION_MATRIX.md#a12) · [Attempt status](QA_EXECUTION_TRACKER.md#qt37)

<a id="t38"></a>

[نتائج الاختبار المحلي](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [الاعتماد الخارجي](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

### T38 · Advance allocation → bridge → remaining credit

Simulate a lost reply after one committed allocation. Distinguish replay from a new allocation of the same amount by business reference.

[X29](CROSS_SCREEN_IMPACT_REGISTER.md#x29) · [A13](ACCOUNTING_VALIDATION_MATRIX.md#a13) · [Attempt status](QA_EXECUTION_TRACKER.md#qt38) · [Allocation and replay](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-06](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06)

<a id="stock-costing"></a>

### امتداد دورة المخزون · 4.2.1

نفّذ [حالات الرصيد والاعتماد](PHASE_FOUR_STOCK_COSTING_PLAN.md#quantity) مع [T27](#t27) و[T39](#t39) و[T40](#t40). اربط [حالات التكلفة](PHASE_FOUR_STOCK_COSTING_PLAN.md#average) باستلام ومرتجع [T21](#t21) والمطابقة في [T25](#t25). احتفظ بنتيجة مستقلة للكمية وأخرى للتقييم. تسجَّل المحاولات في [سجل المرحلة](QA_EXECUTION_TRACKER.md#stock-costing).

<a id="t39"></a>

### T39 · Workshop job → work order → stock usage

Issue two units against an eligible job and return one. Match net stock and job cost to one unit at the approved cost. Refuse unrelated returns.

[X30](CROSS_SCREEN_IMPACT_REGISTER.md#x30) · [R06](REGRESSION_TEST_MATRIX.md#r06) · [Attempt status](QA_EXECUTION_TRACKER.md#qt39)

<a id="t40"></a>

### T40 · Store transfer → destination balance

Move three of ten units between two stores. At completion expect seven and three, unchanged total and one transfer reference. Inspect in-transit state separately.

[X31](CROSS_SCREEN_IMPACT_REGISTER.md#x31) · [R06](REGRESSION_TEST_MATRIX.md#r06) · [Attempt status](QA_EXECUTION_TRACKER.md#qt40)

<a id="t41"></a>

### T41 · Lease quote → accepted terms → billing

Compare a quote changed after acceptance to the saved lease. Confirm the authorized schedule wins, February boundaries join once and closing stops future billing.

[X32](CROSS_SCREEN_IMPACT_REGISTER.md#x32) · [R05](REGRESSION_TEST_MATRIX.md#r05) · [Attempt status](QA_EXECUTION_TRACKER.md#qt41) · [Partial run](QA_EXECUTION_TRACKER.md#wave-three-01)

<a id="t42"></a>

### T42 · Booked trip → completed service → billing

Compare one completed and one cancelled trip. Check driver and vehicle scope, authorized fare and one billable source. Record the cancellation rule before pricing.

[X33](CROSS_SCREEN_IMPACT_REGISTER.md#x33) · [R07](REGRESSION_TEST_MATRIX.md#r07) · [Attempt status](QA_EXECUTION_TRACKER.md#qt42)

<a id="t43"></a>

### T43 · Transport agreement → trip sheet → invoice

Mix two valid trips with an excluded trip. Reconcile eligible units times the frozen rate and reject duplicate consumption of a trip.

[X34](CROSS_SCREEN_IMPACT_REGISTER.md#x34) · [R07](REGRESSION_TEST_MATRIX.md#r07) · [Attempt status](QA_EXECUTION_TRACKER.md#qt43)

<a id="t44"></a>

### T44 · Equipment order → approved time → invoice

Enter six approved hours and two unapproved hours under an hourly contract. Verify eligible hours, rate and remaining hours after partial billing.

[X35](CROSS_SCREEN_IMPACT_REGISTER.md#x35) · [R07](REGRESSION_TEST_MATRIX.md#r07) · [Attempt status](QA_EXECUTION_TRACKER.md#qt44)

<a id="t45"></a>

### T45 · Asset → depreciation → ledger

Use an approved straight-line fixture. Compare opening carrying value less one period charge to closing value, then repeat the period and check no duplicate.

[X36](CROSS_SCREEN_IMPACT_REGISTER.md#x36) · [R08](REGRESSION_TEST_MATRIX.md#r08) · [Attempt status](QA_EXECUTION_TRACKER.md#qt45)

<a id="z5-07"></a>
### T18/T37 · دورة الراتب المتصلة

غطت جولة Z5-07 الغياب والإضافي العادي والعطلة والقسط حتى الاعتماد والدفع والقيد والقسيمة محليًا. تظل نسخة الاستضافة والمستخدم المحدود مفتوحة.
