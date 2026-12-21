# فهرس الشاشات ومسارات الوصول

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

**إضافة بعد اللقطة في 18 ديسمبر 2026** · الحسابات ← [تسوية العملات الأجنبية](PHASE_THREE_SEVEN_CURRENCY.md#settlement-page) · `/CurrencySettlement` · مدخل مباشر للمعاينة والحاسبة و[الربط والترحيل والسجل والإلغاء حسب الصلاحيات](PHASE_THREE_SEVEN_CURRENCY.md#settlement-live). تظل أعداد اللقطة أدناه تاريخية. يتبع التحقق [FX08](QA_EXECUTION_TRACKER.md#currency-settlement) دون احتساب الشاشة مرتين مع تقييم العملات.

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

[تغطية المسح](DATA_RESET_COVERAGE.md) · [سجل التنفيذ](QA_EXECUTION_TRACKER.md) · [العيوب](DEFECT_REGISTER.md) · [المحاسبة](ACCOUNTING_VALIDATION_MATRIX.md) · [التكامل](INTEGRATION_TEST_MATRIX.md) · [التجاوب](RESPONSIVE_UI_QA_MATRIX.md) · [اختبارات منع التراجع](REGRESSION_TEST_MATRIX.md) · [القبول](QA_ACCEPTANCE_CRITERIA.md)

**Review evidence** · Record each route, mode, redirect target and menu context independently. Include direct navigation, denied roles, missing subscriptions, preserved filters, a stale bookmark and unsaved exit where applicable. Check all 11 redirect-only roots with their destinations. Track the 38 active portal registrations separately. The 10 temporary MVC views are retirement references only. For each tested operation link the actual [run](QA_EXECUTION_TRACKER.md#attempts), [UI variant](RESPONSIVE_UI_QA_MATRIX.md) and [defect](DEFECT_REGISTER.md) if any. A route name alone is not acceptance evidence.

يتضمن 692 تسجيلًا في Angular موزعة على 610 تسجيلًا بمكوّن و82 تحويلًا. عدد ملفات المكوّنات المميزة 404. مكوّنات الآباء مدرجة عند امتلاكها واجهة، لذا لا يُستخدم هذا الرقم لعد شاشات الأعمال. يشمل الحصر صفّي التحويل العامين في pages/routing.ts ويستبعد غلاف العرض الخارجي وتكرار التحويل العام في app.routes.ts. [جذور التطبيق](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/app.routes.ts) و[الغلاف](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/layout.module.ts).

### مقارنة القائمة والسجل

- طوبق 333 رابطًا في [القائمة](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts) مع 329 وجهة مميزة، بما فيها 33 وجهة تقابل النمط /UserGuide/:sectionId. تكررت روابط /Bill و/HRM/Reports/DriverTimeSheet و/DataEntryCorrection. افحص السياق والفلاتر لكل مدخل.
- لا يظهر رابط مباشر أو فرعي في القائمة الثابتة لـ 30 جذرًا. شمل ذلك النوافذ التي تصل إليها من مستند آخر والتحويلات والمداخل التقنية. تظل صلاحيات الظهور والتنقل الفعلي نقاط اختبار. لا يعد غياب الرابط سببًا للحذف.
- الصفوف النشطة في جرد الوصول السابق وعددها 256 تطابقت مع جذور التطبيق بعد استبعاد الصفوف المعتزلة. يحتاج /ApprovalDocuments و/DataReset إلى ربط بجرد الوصول. الأخير يخضع لسياسة مسؤول الشركة وفق [تفاصيل المسح](DATA_RESET_COVERAGE.md) ولا يضاف تلقائيًا إلى منح الأدوار. لا يُجرى مسح بيانات عند المراجعة. مدخلا الدخول والأخطاء خارج المقارنة.
- [بوابة المنصة وشاشات MVC](#platform) مسجلتان على حدة. لا تتضمن هذه الأرقام النوافذ غير الموجّهة داخل كل مكوّن. تُحصر أثناء مراجعة الإجراء المالك.

| المدخل | المصدر | النوع | QA |
| --- | --- | --- | --- |
| / | [routing L1779](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1779) | تحويل إلى /dashboard | مفتوح |
| /** | [routing L1780](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1780) | تحويل إلى error/404 | مفتوح |

<a id="area-access"></a>

### حالة الوصول · /access

[/access](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-access) · [تعريف المدخل L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L5) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /access | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L5) | [AccessStatusComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/shared/components/access-status/access-status.component.ts) | — | مفتوح |

<a id="area-monthlyposting"></a>

### الترحيل الشهري · /MonthlyPosting

[/MonthlyPosting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-monthlyposting) · [تعريف المدخل L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L11) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/MONTHLY_POSTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المخصصات ← الترحيل الشهري | /MonthlyPosting | [القائمة L1013](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1013) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MonthlyPosting | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/MonthlyPosting/monthly-posting.routes.ts#L5) | [MonthlyPostingWorkspaceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/MonthlyPosting/components/workspace/monthly-posting-workspace.component.ts) | — | مفتوح |

<a id="area-accruals"></a>

### استحقاق الإيراد · /Accruals

[/Accruals](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accruals) · [تعريف المدخل L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L16) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/ACCRUALS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المستحقات | /Accruals | [القائمة L1021](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1021) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Accruals | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Accruals/accruals.routes.ts#L5) | [AccrualsWorkspaceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Accruals/components/workspace/accruals-workspace.component.ts) | — | مفتوح |

<a id="area-amortization"></a>

### الإطفاء · /Amortization

[/Amortization](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-amortization) · [تعريف المدخل L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L21) · [الدليل](../AMORTIZATION_CURRENT_STATE.md) · [الوصول](../Authorization/AMORTIZATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← الإطفاء ← Amortization | /Amortization | [القائمة L991](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L991) |
| السندات ← القيود والتسويات ← الإطفاء ← plans | /Amortization/plans | [القائمة L992](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L992) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Amortization/plans | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts#L6) | [AmortizationPlanListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan-list.component.ts) | — | مفتوح |
| /Amortization/plans/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts#L7) | [AmortizationPlanEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts) | — | مفتوح |
| /Amortization/plans/view/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts#L8) | [AmortizationPlanEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts) | — | مفتوح |
| /Amortization/plans/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts#L9) | [AmortizationPlanEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts) | — | مفتوح |
| /Amortization | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/amortization.routes.ts#L6) | [AmortizationWorkspaceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Amortization/components/workspace/amortization-workspace.component.ts) | — | مفتوح |

<a id="area-userguide"></a>

### دليل المستخدم · /UserGuide

[/UserGuide](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-userguide) · [تعريف المدخل L26](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L26) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← دليل العملاء | /UserGuide/customers | [القائمة L64](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L64) |
| الموردين ← دليل الموردين | /UserGuide/suppliers | [القائمة L101](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L101) |
| الموظفون ← دليل الموظفين | /UserGuide/staff | [القائمة L156](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L156) |
| المبيعات ← دليل المبيعات | /UserGuide/sales | [القائمة L193](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L193) |
| الأسطول ← دليل الأسطول | /UserGuide/fleet | [القائمة L308](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L308) |
| التأجير ← دليل التأجير | /UserGuide/rental | [القائمة L369](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L369) |
| التأجير طويل المدى ← دليل التأجير طويل الأجل | /UserGuide/lease | [القائمة L436](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L436) |
| تأجير المعدات ← دليل تأجير المعدات | /UserGuide/equipment-rental | [القائمة L462](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L462) |
| النقل ← دليل النقل | /UserGuide/transportation | [القائمة L487](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L487) |
| الحركات ← دليل الاستخدام | /UserGuide/movements | [القائمة L518](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L518) |
| الورشة ← دليل الورشة | /UserGuide/workshop | [القائمة L576](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L576) |
| المخزون ← دليل المخزون | /UserGuide/stock | [القائمة L686](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L686) |
| الليموزين ← دليل الليموزين | /UserGuide/limousine | [القائمة L731](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L731) |
| الموارد البشرية ← دليل الموارد البشرية | /UserGuide/hrm | [القائمة L853](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L853) |
| السندات ← الفواتير والإشعارات ← دليل المستخدم | /UserGuide/vouchers-invoices | [القائمة L888](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L888) |
| السندات ← المشتريات والموردون ← دليل المستخدم | /UserGuide/vouchers-purchasing | [القائمة L932](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L932) |
| السندات ← القبض والدفع ← دليل المستخدم | /UserGuide/vouchers-cash | [القائمة L962](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L962) |
| السندات ← القيود والتسويات ← دليل المستخدم | /UserGuide/vouchers-journals | [القائمة L1027](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1027) |
| السندات ← الرسوم والمخالفات ← دليل المستخدم | /UserGuide/vouchers-fees | [القائمة L1057](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1057) |
| الخدمات المصرفية ← دليل الاستخدام | /UserGuide/banking | [القائمة L1071](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1071) |
| الحسابات ← إعدادات الحسابات ← دليل الإعدادات المالية | /UserGuide/admin-finance | [القائمة L1160](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1160) |
| الحسابات ← دليل الاستخدام | /UserGuide/accounts | [القائمة L1207](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1207) |
| الأصول ← دليل الاستخدام | /UserGuide/assets | [القائمة L1215](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1215) |
| التقارير ← دليل الاستخدام | /UserGuide/reports | [القائمة L1356](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1356) |
| الإدارة ← الشركة والبيانات الأساسية ← دليل الاستخدام | /UserGuide/admin-company | [القائمة L1373](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1373) |
| الإدارة ← العملاء والتواصل ← دليل الاستخدام | /UserGuide/admin-customers | [القائمة L1403](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1403) |
| الإدارة ← التشغيل والقوائم المساعدة ← دليل الاستخدام | /UserGuide/admin-operations | [القائمة L1437](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1437) |
| الإدارة ← المستخدمون والنظام ← دليل الاستخدام | /UserGuide/admin-system | [القائمة L1456](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1456) |
| الإدارة ← المراقبة والسجلات ← دليل الاستخدام | /UserGuide/admin-monitoring | [القائمة L1472](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1472) |
| الإدارة ← استيراد البيانات ← دليل الاستخدام | /UserGuide/admin-import | [القائمة L1524](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1524) |
| الدعم الفني ← دليل الاستخدام | /UserGuide/support | [القائمة L1547](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1547) |
| تصحيحات إدخال البيانات ← دليل الاستخدام | /UserGuide/data-entry-corrections | [القائمة L1563](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1563) |
| الفوترة ← دليل الفوترة | /UserGuide/billing | [القائمة L1572](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1572) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /UserGuide | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/UserGuide/user-guide.routes.ts#L5) | [GuideReaderComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/UserGuide/components/reader/guide-reader.component.ts) | — | مفتوح |
| /UserGuide/:sectionId | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/UserGuide/user-guide.routes.ts#L6) | [GuideReaderComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/UserGuide/components/reader/guide-reader.component.ts) | — | مفتوح |

<a id="area-dashboard"></a>

### لوحة المتابعة · /dashboard

[/dashboard](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dashboard) · [تعريف المدخل L31](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L31) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| لوحة القيادة | /dashboard | [القائمة L4](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L4) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /dashboard | واجهة | [المسار L31](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L31) | [DashboardComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/dashboard/dashboard.component.ts) | — | مفتوح |

<a id="area-accountsetting"></a>

### تصنيف الحسابات · /AccountSetting

[/AccountSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountsetting) · [تعريف المدخل L36](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L36) · [المجال](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md) · [الوصول](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Account Setting | /AccountSetting | [القائمة L1155](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1155) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /AccountSetting | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/AccountSetting/account-setting.routes.ts#L7) | [AccountSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/AccountSetting/components/list/list.component.ts) | — | مفتوح |

<a id="area-provision"></a>

### المخصصات · /Provision

[/Provision](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-provision) · [تعريف المدخل L41](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L41) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المخصصات ← المخصصات | /Provision | [القائمة L1001](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1001) |
| السندات ← القيود والتسويات ← المخصصات ← create | /Provision/create | [القائمة L1007](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1007) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Provision | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts#L9) | [ProvisionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/components/list/list.component.ts) | — | مفتوح |
| /Provision/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts#L10) | [ProvisionDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts) | — | مفتوح |
| /Provision/view/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts#L11) | [ProvisionDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts) | — | مفتوح |
| /Provision/edit/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts#L12) | [ProvisionDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts) | — | مفتوح |
| /Provision/details/:id | تحويل | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts#L13) | إلى view/:id | — | مفتوح |

<a id="area-billinginvoice"></a>

### تقرير الفوترة والمحرر المنفرد · /BillingInvoice

[/BillingInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-billinginvoice) · [تعريف المدخل L48](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L48) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/BILLING_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الفوترة ← الفواتير | /BillingInvoice | [القائمة L1571](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1571) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BillingInvoice | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts#L7) | [BillingInvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/components/list/list.component.ts) | — | مفتوح |
| /BillingInvoice/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/components/details/details.component.ts) | — | مفتوح |
| /BillingInvoice/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillingInvoice/components/details/details.component.ts) | — | مفتوح |

<a id="area-billsettings"></a>

### فواتير الموردين · /BillSettings

[/BillSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-billsettings) · [تعريف المدخل L55](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L55) · [المجال](../Authorization/BILL_SETTINGS_EDITOR_ACCESS_HANDOFF.md) · [الوصول](../Authorization/BILLING_ACCESS_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BillSettings | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/billsettings.routes.ts#L8) | [BillSettingssComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/components/list/list.component.ts) | — | مفتوح |
| /BillSettings/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/billsettings.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/components/details/details.component.ts) | — | مفتوح |
| /BillSettings/create | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/billsettings.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Billing/BillSettings/components/details/details.component.ts) | — | مفتوح |

<a id="area-dataentrycorrection"></a>

### طلبات تصحيح الإدخال · /DataEntryCorrection

[/DataEntryCorrection](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dataentrycorrection) · [تعريف المدخل L62](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L62) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DATA_ENTRY_CORRECTIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تصحيحات إدخال البيانات | /DataEntryCorrection | [القائمة L1555](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1555) |
| تصحيحات إدخال البيانات ← تصحيحات إدخال البيانات | /DataEntryCorrection | [القائمة L1561](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1561) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataEntryCorrection | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrection/dataentrycorrection.routes.ts#L6) | [DataEntryCorrectionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrection/components/list/list.component.ts) | — | مفتوح |
| /DataEntryCorrection/create | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrection/dataentrycorrection.routes.ts#L7) | إلى ./ | — | مفتوح |
| /DataEntryCorrection/details/:id | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrection/dataentrycorrection.routes.ts#L8) | إلى ./ | — | مفتوح |

<a id="area-dataentrycorrectionmodel"></a>

### نماذج التصحيح · /DataEntryCorrectionModel

[/DataEntryCorrectionModel](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dataentrycorrectionmodel) · [تعريف المدخل L69](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L69) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DATA_ENTRY_CORRECTIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تصحيحات إدخال البيانات ← نماذج التصحيح | /DataEntryCorrectionModel | [القائمة L1562](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1562) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataEntryCorrectionModel | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts#L6) | [DataEntryCorrectionModelsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrectionModel/components/list/list.component.ts) | — | مفتوح |
| /DataEntryCorrectionModel/create | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts#L7) | إلى ./ | — | مفتوح |
| /DataEntryCorrectionModel/details/:id | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Data%20Entry%20Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts#L8) | إلى ./ | — | مفتوح |

<a id="area-deliverynote"></a>

### إذن التسليم · /DeliveryNote

[/DeliveryNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deliverynote) · [تعريف المدخل L76](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L76) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← سندات تسليم المعدات | /DeliveryNote | [القائمة L457](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L457) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DeliveryNote | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/DeliveryNote/deliverynote.routes.ts#L7) | [DeliveryNotesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/DeliveryNote/components/list/list.component.ts) | — | مفتوح |

<a id="area-equipment"></a>

### Equipment · /Equipment

[/Equipment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipment) · [تعريف المدخل L83](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L83) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Equipment | تحويل | [المسار L4](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/Equipment/equipment.routes.ts#L4) | إلى /Fleet | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /Equipment/details/:id | تحويل | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/Equipment/equipment.routes.ts#L9) | إلى /Fleet/view/:id | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /Equipment/create | تحويل | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/Equipment/equipment.routes.ts#L14) | إلى /Fleet/create | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /Equipment/view/:id | تحويل | [المسار L19](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/Equipment/equipment.routes.ts#L19) | إلى /Fleet/view/:id | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /Equipment/edit/:id | تحويل | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/Equipment/equipment.routes.ts#L20) | إلى /Fleet/edit/:id | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-fleet"></a>

### أسطول البيع · /Fleet

[/Fleet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleet) · [تعريف المدخل L90](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L90) · [سياق الوحدة](../SALES_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← الأسطول | /Fleet | [القائمة L169](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L169) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Fleet | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/fleet.routes.ts#L10) | [FleetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/components/list/list.component.ts) | — | مفتوح |
| /Fleet/details/:id | تحويل | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/fleet.routes.ts#L15) | إلى view/:id | — | مفتوح |
| /Fleet/view/:id | واجهة | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/fleet.routes.ts#L20) | [EquipmentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/components/details/details.component.ts) | — | مفتوح |
| /Fleet/edit/:id | واجهة | [المسار L26](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/fleet.routes.ts#L26) | [EquipmentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/components/details/details.component.ts) | — | مفتوح |
| /Fleet/create | واجهة | [المسار L32](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/fleet.routes.ts#L32) | [EquipmentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/Fleet/components/details/details.component.ts) | — | مفتوح |

<a id="area-equipmentrentalinvoice"></a>

### فاتورة تأجير المعدات · /EquipmentRentalInvoice

[/EquipmentRentalInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalinvoice) · [تعريف المدخل L97](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L97) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentRentalInvoice | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts#L7) | إلى /Invoice?_invoiceList=true&sourceKind=equipmentRental | — | مفتوح |
| /EquipmentRentalInvoice/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts#L8) | [EquipmentInvoiceDueComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/components/due/due.component.ts) | — | مفتوح |
| /EquipmentRentalInvoice/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts#L10) | [EquipmentInvoiceEntryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/components/entry/entry.component.ts) | — | مفتوح |
| /EquipmentRentalInvoice/edit/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts#L11) | [EquipmentInvoiceEntryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/components/entry/entry.component.ts) | — | مفتوح |
| /EquipmentRentalInvoice/view/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts#L12) | [EquipmentInvoiceEntryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalInvoice/components/entry/entry.component.ts) | — | مفتوح |

<a id="area-timesheet"></a>

### كشف ساعات التشغيل · /TimeSheet

[/TimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-timesheet) · [تعريف المدخل L104](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L104) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← سجلات وقت المعدات | /TimeSheet | [القائمة L461](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L461) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TimeSheet | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/timesheet.routes.ts#L6) | [TimeSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/components/list/list.component.ts) | — | مفتوح |
| /TimeSheet/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/timesheet.routes.ts#L7) | [TimeSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/components/list/list.component.ts) | — | مفتوح |
| /TimeSheet/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/timesheet.routes.ts#L8) | [TimeSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/components/list/list.component.ts) | — | مفتوح |
| /TimeSheet/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/timesheet.routes.ts#L9) | [TimeSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/components/list/list.component.ts) | — | مفتوح |
| /TimeSheet/view/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/timesheet.routes.ts#L10) | [TimeSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/TimeSheet/components/list/list.component.ts) | — | مفتوح |

<a id="area-servicechecklistitem1"></a>

### Service Checklist Item1 · /ServiceChecklistItem1

[/ServiceChecklistItem1](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-servicechecklistitem1) · [تعريف المدخل L112](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L112) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ServiceChecklistItem1 | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts#L6) | [ServiceChecklistItem1sComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/components/list/list.component.ts) | — | مفتوح |
| /ServiceChecklistItem1/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/components/details/details.component.ts) | — | مفتوح |
| /ServiceChecklistItem1/create | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceChecklistItem1/components/details/details.component.ts) | — | مفتوح |

<a id="area-serviceitem"></a>

### بنود الخدمة · /ServiceItem

[/ServiceItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-serviceitem) · [تعريف المدخل L119](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L119) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← عناصر الخدمة | /ServiceItem | [القائمة L242](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L242) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ServiceItem | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceItem/serviceitem.routes.ts#L5) | [ServiceItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceItem/components/list/list.component.ts) | — | مفتوح |

<a id="area-sourcecode"></a>

### رموز المصدر · /SourceCode

[/SourceCode](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-sourcecode) · [تعريف المدخل L126](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L126) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← رموز المصادر | /SourceCode | [القائمة L218](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L218) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SourceCode | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/SourceCode/sourcecode.routes.ts#L5) | [SourceCodesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/SourceCode/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetvehicle"></a>

### المركبات · /FleetVehicle

[/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle) · [تعريف المدخل L133](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L133) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← المركبات | /FleetVehicle | [القائمة L206](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L206) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicle | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L12) | [VehiclesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/list/list.component.ts) | — | مفتوح |
| /FleetVehicle/tariff/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L13) | [VehicleTariffComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/tariff/tariff.component.ts) | — | مفتوح |
| /FleetVehicle/create | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L14) | [VehicleDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/details/details.component.ts) | — | مفتوح |
| /FleetVehicle/view/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L15) | [VehicleDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/details/details.component.ts) | — | مفتوح |
| /FleetVehicle/edit/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L16) | [VehicleDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/details/details.component.ts) | — | مفتوح |
| /FleetVehicle/details/:id | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts#L17) | [VehicleDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Vehicle/components/details/details.component.ts) | — | مفتوح |

<a id="area-fleetvehicletype"></a>

### أنواع المركبات ومجموعاتها · /FleetVehicleType

[/FleetVehicleType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicletype) · [تعريف المدخل L140](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L140) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← أنواع المركبات | /FleetVehicleType | [القائمة L212](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L212) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleType | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleType/fleet-vehicle-types.routes.ts#L6) | [VehicleTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleType/components/list/list.component.ts) | — | مفتوح |

<a id="area-vehicleqrlabel"></a>

### ملصقات المركبات · /VehicleQRLabel

[/VehicleQRLabel](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehicleqrlabel) · [تعريف المدخل L147](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L147) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_QR_LABEL_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← ملصقات رمز الاستجابة السريعة للمركبات | /VehicleQRLabel | [القائمة L224](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L224) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleQRLabel | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts#L9) | [VehicleQRLabelsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/components/list/list.component.ts) | — | مفتوح |
| /VehicleQRLabel/create | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts) | — | مفتوح |
| /VehicleQRLabel/view/:id | واجهة | [المسار L19](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts#L19) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts) | — | مفتوح |
| /VehicleQRLabel/edit/:id | واجهة | [المسار L25](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts#L25) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts) | — | مفتوح |
| /VehicleQRLabel/details/:id | تحويل | [المسار L31](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts#L31) | إلى view/:id | — | مفتوح |

<a id="area-repairvehicledamages"></a>

### إصلاح أضرار المركبات · /RepairVehicleDamages

[/RepairVehicleDamages](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-repairvehicledamages) · [تعريف المدخل L154](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L154) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← إصلاح أضرار المركبات | /RepairVehicleDamages | [القائمة L230](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L230) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RepairVehicleDamages | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/RepairVehicleDamages/fleet-repair-vehicle-damages.routes.ts#L6) | [RepairVehicleDamagesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/RepairVehicleDamages/components/fleet-repair-vehicle-damages.component.ts) | — | مفتوح |

<a id="area-repaireddamageshistory"></a>

### سجل الأضرار التي تم إصلاحها · /RepairedDamagesHistory

[/RepairedDamagesHistory](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-repaireddamageshistory) · [تعريف المدخل L161](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L161) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجل الأضرار التي تم إصلاحها | /RepairedDamagesHistory | [القائمة L236](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L236) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RepairedDamagesHistory | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/RepairedDamagesHistory/repaired-damages-history.routes.ts#L5) | [RepairedDamagesHistoryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/RepairedDamagesHistory/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetvehicleservice"></a>

### تعريفات خدمات المركبات · /FleetVehicleService

[/FleetVehicleService](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicleservice) · [تعريف المدخل L168](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L168) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_SERVICE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← الخدمات | /FleetVehicleService | [القائمة L248](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L248) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleService | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts#L8) | [VehicleServicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/components/list/list.component.ts) | — | مفتوح |
| /FleetVehicleService/create | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts#L9) | [ServiceChecklistDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/components/details/details.component.ts) | — | مفتوح |
| /FleetVehicleService/view/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts#L10) | [ServiceChecklistDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/components/details/details.component.ts) | — | مفتوح |
| /FleetVehicleService/edit/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts#L11) | [ServiceChecklistDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/VehicleService/components/details/details.component.ts) | — | مفتوح |

<a id="area-fleetalerts"></a>

### تنبيهات الأسطول · /FleetAlerts

[/FleetAlerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetalerts) · [تعريف المدخل L175](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L175) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_ALERTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← التنبيهات | /FleetAlerts | [القائمة L254](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L254) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetAlerts | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Alerts/fleet-alerts.routes.ts#L7) | [FleetAlertsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Alerts/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetservicelog"></a>

### سجل الخدمة · /FleetServiceLog

[/FleetServiceLog](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetservicelog) · [تعريف المدخل L182](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L182) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/SERVICE_LOG_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجل الخدمات | /FleetServiceLog | [القائمة L260](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L260) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetServiceLog | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceLog/fleet-servicelog.routes.ts#L7) | [FleetServiceLogComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceLog/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetservicebookings"></a>

### حجوزات خدمة المركبات · /FleetServiceBookings

[/FleetServiceBookings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetservicebookings) · [تعريف المدخل L189](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L189) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/SERVICE_BOOKING_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← حجوزات خدمة المركبات | /FleetServiceBookings | [القائمة L266](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L266) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetServiceBookings | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceBookings/fleet-service-bookings.routes.ts#L7) | [VehicleServiceBookingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/ServiceBookings/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetaccidents"></a>

### الحوادث · /FleetAccidents

[/FleetAccidents](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetaccidents) · [تعريف المدخل L196](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L196) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/ACCIDENTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← الحوادث | /FleetAccidents | [القائمة L272](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L272) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetAccidents | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts#L8) | [AccidentsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/components/list/list.component.ts) | — | مفتوح |
| /FleetAccidents/create | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts#L9) | [AccidentEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts) | — | مفتوح |
| /FleetAccidents/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts#L10) | [AccidentEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts) | — | مفتوح |
| /FleetAccidents/view/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts#L11) | [AccidentEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts) | — | مفتوح |

<a id="area-fleetdailyservicelogs"></a>

### تقرير سجلات الخدمة اليومية · /FleetDailyServiceLogs

[/FleetDailyServiceLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdailyservicelogs) · [تعريف المدخل L203](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L203) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DAILY_SERVICE_LOGS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجلات الخدمة اليومية | /FleetDailyServiceLogs | [القائمة L278](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L278) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDailyServiceLogs | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DailyServiceLogs/fleet-daily-service-logs.routes.ts#L6) | [DailyServiceLogsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DailyServiceLogs/components/report/report.component.ts) | — | مفتوح |

<a id="area-fleetdownloadprocessfines"></a>

### تنزيل/معالجة المخالفات · /FleetDownloadProcessFines

[/FleetDownloadProcessFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessfines) · [تعريف المدخل L210](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L210) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة المخالفات | /FleetDownloadProcessFines | [القائمة L284](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L284) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessFines | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessFines/fleet-download-process-fines.routes.ts#L5) | [FleetDownloadProcessFinesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessFines/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetdownloadprocesstolls"></a>

### تنزيل/معالجة رسوم الطرق · /FleetDownloadProcessTolls

[/FleetDownloadProcessTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocesstolls) · [تعريف المدخل L217](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L217) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة رسوم الطرق | /FleetDownloadProcessTolls | [القائمة L290](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L290) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessTolls | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessTolls/fleet-download-process-tolls.routes.ts#L5) | [FleetDownloadProcessTollsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessTolls/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetdownloadprocessdarbtolls"></a>

### تنزيل/معالجة رسوم درب · /FleetDownloadProcessDarbTolls

[/FleetDownloadProcessDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessdarbtolls) · [تعريف المدخل L224](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L224) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة رسوم درب | /FleetDownloadProcessDarbTolls | [القائمة L296](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L296) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessDarbTolls | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessDarbTolls/fleet-download-process-darb-tolls.routes.ts#L5) | [FleetDownloadProcessDarbTollsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/DownloadProcessDarbTolls/components/list/list.component.ts) | — | مفتوح |

<a id="area-fleetvehicletracker"></a>

### تتبع المركبات · /FleetVehicleTracker

[/FleetVehicleTracker](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicletracker) · [تعريف المدخل L231](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L231) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تتبع المركبات | /FleetVehicleTracker | [القائمة L302](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L302) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleTracker | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/vehicle-tracker/fleet-vehicle-tracker.routes.ts#L5) | [FleetVehicleTrackerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Fleet/vehicle-tracker/components/vehicle-tracker.component.ts) | — | مفتوح |

<a id="area-leaseagreement"></a>

### الاتفاقيات · /LeaseAgreement

[/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement) · [تعريف المدخل L238](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L238) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← الاتفاقيات | /LeaseAgreement | [القائمة L418](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L418) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseAgreement | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts#L8) | [LeaseAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/list/list.component.ts) | — | مفتوح |
| /LeaseAgreement/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts) | — | مفتوح |
| /LeaseAgreement/view/:id | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts) | — | مفتوح |
| /LeaseAgreement/edit/:id | واجهة | [المسار L24](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts#L24) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts) | — | مفتوح |

<a id="area-leasecustomersms"></a>

### إرسال رسالة نصية لعميل التأجير · /LeaseCustomerSms

[/LeaseCustomerSms](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecustomersms) · [تعريف المدخل L245](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L245) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← إرسال رسالة نصية لعميل التأجير | /LeaseCustomerSms | [القائمة L430](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L430) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCustomerSms | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCustomerSms/lease-customer-sms.routes.ts#L6) | [LeaseCustomerSmsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCustomerSms/components/list/list.component.ts) | — | مفتوح |

<a id="area-leasemasteragreement"></a>

### الاتفاقية الرئيسية · /LeaseMasterAgreement

[/LeaseMasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasemasteragreement) · [تعريف المدخل L252](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L252) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← الاتفاقية الرئيسية | /LeaseMasterAgreement | [القائمة L412](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L412) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseMasterAgreement/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseMasterAgreement/leasemasteragreement.routes.ts#L9) | [LeaseMasterAgreementDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseMasterAgreement/components/details/details.component.ts) | — | مفتوح |
| /LeaseMasterAgreement | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseMasterAgreement/leasemasteragreement.routes.ts#L15) | [LeaseMasterAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseMasterAgreement/components/list/list.component.ts) | — | مفتوح |

<a id="area-leaseclause"></a>

### أنواع البنود والبنود · /LeaseClause

[/LeaseClause](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseclause) · [تعريف المدخل L259](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L259) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_CLAUSE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← البنود | /LeaseClause | [القائمة L424](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L424) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseClause | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseClause/leaseclause.routes.ts#L5) | [LeaseClausesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseClause/components/list/list.component.ts) | — | مفتوح |

<a id="area-leasecostparameter"></a>

### عناصر تكلفة التأجير · /LeaseCostParameter

[/LeaseCostParameter](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecostparameter) · [تعريف المدخل L266](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L266) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_COST_PARAMETER_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← معلمات التكلفة | /LeaseCostParameter | [القائمة L388](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L388) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCostParameter | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostParameter/leasecostparameter.routes.ts#L6) | [LeaseCostParametersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostParameter/components/list/list.component.ts) | — | مفتوح |

<a id="area-leasecostsetting"></a>

### تكلفة التأجير الطويل · /LeaseCostSetting

[/LeaseCostSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecostsetting) · [تعريف المدخل L273](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L273) · [المجال](../LEASE_COST_SETTING_DISCOVERY_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← إعدادات التكلفة | /LeaseCostSetting | [القائمة L394](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L394) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCostSetting | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostSetting/leasecostsetting.routes.ts#L7) | [LeaseCostSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseCostSetting/components/list/list.component.ts) | — | مفتوح |

<a id="area-leaseinquiry"></a>

### استفسار · /LeaseInquiry

[/LeaseInquiry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseinquiry) · [تعريف المدخل L280](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L280) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← استفسار | /LeaseInquiry | [القائمة L400](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L400) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseInquiry | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseInquiry/leaseinquiry.routes.ts#L7) | [LeaseInquiriesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseInquiry/components/list/list.component.ts) | — | مفتوح |

<a id="area-leasequotation"></a>

### عرض سعر · /LeaseQuotation

[/LeaseQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasequotation) · [تعريف المدخل L287](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L287) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← عرض سعر | /LeaseQuotation | [القائمة L406](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L406) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseQuotation | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts#L9) | [LeaseQuotationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/components/list/list.component.ts) | — | مفتوح |
| /LeaseQuotation/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts) | — | مفتوح |
| /LeaseQuotation/view/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts) | — | مفتوح |
| /LeaseQuotation/edit/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts) | — | مفتوح |
| /LeaseQuotation/details/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts#L15) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts) | — | مفتوح |

<a id="area-leasetariff"></a>

### تعرفة التأجير طويل الأجل · /LeaseTariff

[/LeaseTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasetariff) · [تعريف المدخل L294](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L294) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← التعريفة | /LeaseTariff | [القائمة L382](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L382) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseTariff | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts#L10) | [TariffsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/components/list/list.component.ts) | — | مفتوح |
| /LeaseTariff/create/:vehicleTypeId | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts#L11) | [LeaseTariffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts) | — | مفتوح |
| /LeaseTariff/edit/:vehicleTypeId | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts#L12) | [LeaseTariffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts) | — | مفتوح |
| /LeaseTariff/view/:vehicleTypeId | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts#L13) | [LeaseTariffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts) | — | مفتوح |

<a id="area-limoquotation"></a>

### عرض سعر ليموزين · /LimoQuotation

[/LimoQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limoquotation) · [تعريف المدخل L302](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L302) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← عرض سعر ليموزين | /LimoQuotation | [القائمة L709](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L709) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimoQuotation | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts#L12) | [LimoQuotationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/components/list/list.component.ts) | — | مفتوح |
| /LimoQuotation/create | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts#L13) | [LimoQuotationDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts) | — | مفتوح |
| /LimoQuotation/view/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts#L14) | [LimoQuotationDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts) | — | مفتوح |
| /LimoQuotation/edit/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts#L15) | [LimoQuotationDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts) | — | مفتوح |
| /LimoQuotation/details/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts#L16) | [LimoQuotationDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts) | — | مفتوح |

<a id="area-driverstracker"></a>

### تتبع السائقين · /DriversTracker

[/DriversTracker](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-driverstracker) · [تعريف المدخل L309](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L309) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تتبع السائقين | /DriversTracker | [القائمة L711](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L711) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DriversTracker | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/DriversTracker/fleet-drivers-tracker.routes.ts#L6) | [FleetDriversTrackerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/DriversTracker/components/drivers-tracker.component.ts) | — | مفتوح |

<a id="area-limousineinvoice"></a>

### Limousine Invoice · /LimousineInvoice

[/LimousineInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineinvoice) · [تعريف المدخل L316](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L316) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineInvoice | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts#L11) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams }) | — | مفتوح |
| /LimousineInvoice/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts) | — | مفتوح |
| /LimousineInvoice/view/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts) | — | مفتوح |
| /LimousineInvoice/details/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts) | — | مفتوح |

<a id="area-location"></a>

### مواقع الرحلات · /Location

[/Location](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-location) · [تعريف المدخل L323](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L323) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LOCATION_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← المواقع | /Location | [القائمة L699](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L699) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Location | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/Location/location.routes.ts#L5) | [LocationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/Location/components/list/list.component.ts) | — | مفتوح |

<a id="area-limousinetariff"></a>

### تعرفة الليموزين · /LimousineTariff

[/LimousineTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousinetariff) · [تعريف المدخل L330](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L330) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LIMOUSINE_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تعريفة الليموزين | /LimousineTariff | [القائمة L701](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L701) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineTariff | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/limousineTariff/LimousineTariff.routes.ts#L5) | [LimousineTariffEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/limousineTariff/components/limousine-tariff/limousine-tariff-editor.component.ts) | — | مفتوح |

<a id="area-limousinetariffreport"></a>

### تقرير تعرفة الليموزين · /LimousineTariffReport

[/LimousineTariffReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousinetariffreport) · [تعريف المدخل L337](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L337) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LIMOUSINE_TARIFF_REPORT_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تقرير التعريفة | /LimousineTariffReport | [القائمة L705](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L705) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineTariffReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/limousineTariffReport/limousineTariffReport.routes.ts#L5) | [LimousineTariffReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/limousineTariffReport/components/limousine-tariff-report.component.ts) | — | مفتوح |

<a id="area-limousineutilizationreport"></a>

### تقرير الاستخدام · /LimousineUtilizationReport

[/LimousineUtilizationReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineutilizationreport) · [تعريف المدخل L344](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L344) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← التقارير ← تقرير الاستخدام | /LimousineUtilizationReport | [القائمة L720](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L720) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineUtilizationReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/UtilizationReport/utilization-report.routes.ts#L5) | [UtilizationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/UtilizationReport/components/utilization-report.component.ts) | — | مفتوح |

<a id="area-chauffeurforcedallocationsreport"></a>

### تقرير التخصيصات القسرية للسائقين · /ChauffeurForcedAllocationsReport

[/ChauffeurForcedAllocationsReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-chauffeurforcedallocationsreport) · [تعريف المدخل L351](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L351) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← التقارير ← تقرير التخصيصات القسرية للسائقين | /ChauffeurForcedAllocationsReport | [القائمة L724](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L724) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChauffeurForcedAllocationsReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/ChauffeurForcedAllocationsReport/chauffeur-forced-allocations-report.routes.ts#L5) | [ChauffeurForcedAllocationsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/ChauffeurForcedAllocationsReport/components/chauffeur-forced-allocations-report.component.ts) | — | مفتوح |

<a id="area-triptype"></a>

### أنواع الرحلات · /TripType

[/TripType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-triptype) · [تعريف المدخل L358](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L358) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/TRIP_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← أنواع الرحلات | /TripType | [القائمة L700](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L700) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripType | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripTypes/trip-type.routes.ts#L5) | [TripTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripTypes/components/list/list.component.ts) | — | مفتوح |

<a id="area-tripbooking"></a>

### الرحلات · /TripBooking

[/TripBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripbooking) · [تعريف المدخل L365](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L365) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← الرحلات | /TripBooking | [القائمة L710](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L710) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripBooking | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts#L15) | [TripBookingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/components/list/list.component.ts) | — | مفتوح |
| /TripBooking/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/components/details/details.component.ts) | — | مفتوح |
| /TripBooking/view/:id | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts#L17) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/components/details/details.component.ts) | — | مفتوح |
| /TripBooking/edit/:id | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/components/details/details.component.ts) | — | مفتوح |
| /TripBooking/details/:id | واجهة | [المسار L19](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts#L19) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripBooking/components/details/details.component.ts) | — | مفتوح |

<a id="area-tripgridcustomization"></a>

### إعدادات جدول الرحلات · /TripGridCustomization

[/TripGridCustomization](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripgridcustomization) · [تعريف المدخل L372](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L372) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/TRIP_GRID_CUSTOMIZATION_ACCESS_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripGridCustomization | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripGridCustomization/tripgridcustomization.routes.ts#L7) | [TripGridCustomizationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Limousine/TripGridCustomization/components/list/list.component.ts) | — | مفتوح |

<a id="area-custodymovement"></a>

### حركات العهدة · /CustodyMovement

[/CustodyMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-custodymovement) · [تعريف المدخل L379](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L379) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات العهدة | /CustodyMovement | [القائمة L505](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L505) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustodyMovement | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts#L6) | [CustodyMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts) | — | مفتوح |
| /CustodyMovement/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts#L7) | [CustodyMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts) | — | مفتوح |
| /CustodyMovement/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts#L8) | [CustodyMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts) | — | مفتوح |

<a id="area-deliverymovement"></a>

### حركات التسليم · /DeliveryMovement

[/DeliveryMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deliverymovement) · [تعريف المدخل L386](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L386) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات التسليم | /DeliveryMovement | [القائمة L509](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L509) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DeliveryMovement | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts#L6) | [DeliveryMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts) | — | مفتوح |
| /DeliveryMovement/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts#L7) | [DeliveryMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts) | — | مفتوح |
| /DeliveryMovement/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts#L8) | [DeliveryMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts) | — | مفتوح |

<a id="area-nrm"></a>

### حركات NRM · /NRM

[/NRM](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-nrm) · [تعريف المدخل L393](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L393) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات NRM | /NRM | [القائمة L500](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L500) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /NRM | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/nrm.routes.ts#L6) | [NRMListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/components/list/list.component.ts) | — | مفتوح |
| /NRM/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/nrm.routes.ts#L7) | [NRMListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/components/list/list.component.ts) | — | مفتوح |
| /NRM/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/nrm.routes.ts#L8) | [NRMListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/NRM/components/list/list.component.ts) | — | مفتوح |

<a id="area-workshop"></a>

### Workshop · /Workshop

[/Workshop](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshop) · [تعريف المدخل L398](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L398) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Workshop | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/workshop.routes.ts#L6) | [WorkshopsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/components/list/list.component.ts) | — | مفتوح |
| /Workshop/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/workshop.routes.ts#L7) | [WorkshopsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/components/list/list.component.ts) | — | مفتوح |
| /Workshop/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/workshop.routes.ts#L8) | [WorkshopsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/Workshop/components/list/list.component.ts) | — | مفتوح |

<a id="area-workshopmovement"></a>

### حركات الورشة · /WorkshopMovement

[/WorkshopMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshopmovement) · [تعريف المدخل L405](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L405) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات الورشة | /WorkshopMovement | [القائمة L501](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L501) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /WorkshopMovement | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts#L6) | [WorkshopMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts) | — | مفتوح |
| /WorkshopMovement/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts#L7) | [WorkshopMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts) | — | مفتوح |
| /WorkshopMovement/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts#L8) | [WorkshopMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts) | — | مفتوح |

<a id="area-collectionmovement"></a>

### حركات الاستلام · /collectionMovement

[/collectionMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-collectionmovement) · [تعريف المدخل L412](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L412) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات الاستلام | /collectionMovement | [القائمة L513](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L513) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /collectionMovement | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts#L7) | [CollectionMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/components/list/list.component.ts) | — | مفتوح |
| /collectionMovement/details/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts#L9) | [CollectionMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/components/list/list.component.ts) | — | مفتوح |
| /collectionMovement/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts#L10) | [CollectionMovementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/collectionMovement/components/list/list.component.ts) | — | مفتوح |

<a id="area-logsmovement"></a>

### سجل الحركات الموحّد · /logsMovement

[/logsMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-logsmovement) · [تعريف المدخل L419](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L419) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/LOGS_MOVEMENT_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← سجل الحركات | /logsMovement | [القائمة L517](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L517) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /logsMovement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/logsMovement/logs-movement-routes.ts#L5) | [LogsMovementListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Movements/logsMovement/components/list/list.component.ts) | — | مفتوح |

<a id="area-rentalagreement"></a>

### اتفاقيات التأجير · /RentalAgreement

[/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [تعريف المدخل L427](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L427) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← اتفاقيات التأجير | /RentalAgreement | [القائمة L357](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L357) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalAgreement | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/agreement.routes.ts#L9) | [AgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/components/list/list.component.ts) | — | مفتوح |
| /RentalAgreement/create | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/agreement.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/components/details/details.component.ts) | — | مفتوح |
| /RentalAgreement/view/:id | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/agreement.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/components/details/details.component.ts) | — | مفتوح |
| /RentalAgreement/edit/:id | واجهة | [المسار L23](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/agreement.routes.ts#L23) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/components/details/details.component.ts) | — | مفتوح |
| /RentalAgreement/details/:id | تحويل | [المسار L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Agreement/agreement.routes.ts#L28) | إلى view/:id | — | مفتوح |

<a id="area-drivertimesheet"></a>

### سجل ساعات السائقين · /DriverTimeSheet

[/DriverTimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-drivertimesheet) · [تعريف المدخل L434](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L434) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← سجل ساعات السائقين | /DriverTimeSheet | [القائمة L363](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L363) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DriverTimeSheet | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/DriverTimeSheet/driver-time-sheet.routes.ts#L7) | [DriverTimeSheetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/DriverTimeSheet/components/list/list.component.ts) | — | مفتوح |

<a id="area-rentalbooking"></a>

### الحجوزات · /RentalBooking

[/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [تعريف المدخل L441](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L441) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← الحجوزات | /RentalBooking | [القائمة L345](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L345) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalBooking | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/booking.routes.ts#L9) | [BookingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/components/list/list.component.ts) | — | مفتوح |
| /RentalBooking/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/booking.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/components/details/details.component.ts) | — | مفتوح |
| /RentalBooking/view/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/booking.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/components/details/details.component.ts) | — | مفتوح |
| /RentalBooking/edit/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/booking.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/components/details/details.component.ts) | — | مفتوح |
| /RentalBooking/details/:id | تحويل | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/Booking/booking.routes.ts#L13) | إلى view/:id | — | مفتوح |

<a id="area-rentaltariff"></a>

### تعرفة الإيجار · /RentalTariff

[/RentalTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentaltariff) · [تعريف المدخل L448](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L448) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/RENTAL_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← تعريفات التأجير | /RentalTariff | [القائمة L321](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L321) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalTariff | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalTariff/tariff.routes.ts#L8) | [TariffsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalTariff/components/list/list.component.ts) | — | مفتوح |

<a id="area-tariffcard"></a>

### بطاقات التعرفة · /TariffCard

[/TariffCard](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tariffcard) · [تعريف المدخل L455](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L455) · [الدليل](../TARIFF_CARD_BRANCH_SETTINGS_UI_CONTRACT_FREEZE.md) · [الوصول](../Authorization/TARIFF_CARD_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← بطاقات التعريفة | /TariffCard | [القائمة L327](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L327) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TariffCard | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/TariffCard/tariffcard.routes.ts#L8) | [TariffCardsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/TariffCard/components/list/list.component.ts) | — | مفتوح |

<a id="area-rentalquotation"></a>

### عروض أسعار التأجير · /RentalQuotation

[/RentalQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalquotation) · [تعريف المدخل L462](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L462) · [الدليل](../RENTAL_QUOTATION_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← عروض أسعار التأجير | /RentalQuotation | [القائمة L333](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L333) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalQuotation | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts#L8) | [RentalQuotationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/components/list/list.component.ts) | — | مفتوح |
| /RentalQuotation/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts) | — | مفتوح |
| /RentalQuotation/view/:id | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts#L17) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts) | — | مفتوح |
| /RentalQuotation/edit/:id | واجهة | [المسار L22](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts#L22) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts) | — | مفتوح |

<a id="area-equipmentquotation"></a>

### عروض أسعار تأجير المعدات · /EquipmentQuotation

[/EquipmentQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentquotation) · [تعريف المدخل L469](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L469) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_QUOTATION_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← عروض الأسعار | /EquipmentQuotation | [القائمة L449](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L449) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentQuotation | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/equipmentrental.routes.ts#L7) | [EquipmentQuotationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/components/list/list.component.ts) | — | مفتوح |
| /EquipmentQuotation/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/equipmentrental.routes.ts#L8) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/components/details/details.component.ts) | — | مفتوح |
| /EquipmentQuotation/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/equipmentrental.routes.ts#L9) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/components/details/details.component.ts) | — | مفتوح |
| /EquipmentQuotation/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/equipmentrental.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/components/details/details.component.ts) | — | مفتوح |
| /EquipmentQuotation/details/:id | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentQuotation/equipmentrental.routes.ts#L11) | إلى view/:id | — | مفتوح |

<a id="area-equipmentrentalorder"></a>

### أوامر تأجير المعدات التاريخية · /EquipmentRentalOrder

[/EquipmentRentalOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalorder) · [تعريف المدخل L476](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L476) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_RENTAL_ORDER_ACCESS_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentRentalOrder | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts#L7) | [EquipmentRentalOrderListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/components/list/list.component.ts) | — | مفتوح |
| /EquipmentRentalOrder/create | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts#L8) | إلى /DeliveryNote | — | مفتوح |
| /EquipmentRentalOrder/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts#L9) | [EquipmentRentalOrderEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/components/details/details.component.ts) | — | مفتوح |
| /EquipmentRentalOrder/edit/:id | تحويل | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts#L10) | إلى /DeliveryNote | — | مفتوح |

<a id="area-equipmentmasteragreement"></a>

### الاتفاقيات الرئيسية لتأجير المعدات · /EquipmentMasterAgreement

[/EquipmentMasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentmasteragreement) · [تعريف المدخل L480](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L480) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_MASTER_AGREEMENT_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← الاتفاقية الرئيسية | /EquipmentMasterAgreement | [القائمة L453](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L453) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentMasterAgreement | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts#L7) | [EquipmentMasterAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/components/list/list.component.ts) | — | مفتوح |
| /EquipmentMasterAgreement/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts#L12) | [EquipmentMasterAgreementDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/components/details/details.component.ts) | — | مفتوح |
| /EquipmentMasterAgreement/view/:id | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts#L18) | [EquipmentMasterAgreementDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/components/details/details.component.ts) | — | مفتوح |
| /EquipmentMasterAgreement/edit/:id | واجهة | [المسار L24](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts#L24) | [EquipmentMasterAgreementDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Equipment%20Rental/EquipmentMasterAgreement/components/details/details.component.ts) | — | مفتوح |

<a id="area-masteragreement"></a>

### الاتفاقيات الرئيسية · /MasterAgreement

[/MasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-masteragreement) · [تعريف المدخل L487](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L487) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← الاتفاقيات الرئيسية | /MasterAgreement | [القائمة L339](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L339) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MasterAgreement/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts#L9) | [CreateComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/components/create/create.component.ts) | — | مفتوح |
| /MasterAgreement/create | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts#L14) | [CreateComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/components/create/create.component.ts) | — | مفتوح |
| /MasterAgreement | واجهة | [المسار L19](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts#L19) | [MasterAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/MasterAgreement/components/list/list.component.ts) | — | مفتوح |

<a id="area-rentalplanner"></a>

### مخطط التأجير · /RentalPlanner

[/RentalPlanner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalplanner) · [تعريف المدخل L494](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L494) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← مخطط التأجير | /RentalPlanner | [القائمة L351](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L351) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalPlanner | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalPlanner/rental-planner.routes.ts#L5) | [RentalPlannerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Rental/RentalPlanner/components/list/list.component.ts) | — | مفتوح |

<a id="area-salesagreement"></a>

### اتفاقيات المبيعات · /SalesAgreement

[/SalesAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesagreement) · [تعريف المدخل L501](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L501) · [سياق الوحدة](../SALES_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← اتفاقيات المبيعات | /SalesAgreement | [القائمة L181](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L181) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalesAgreement | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts#L12) | [SalesAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/components/list/list.component.ts) | — | مفتوح |
| /SalesAgreement/create | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts) | — | مفتوح |
| /SalesAgreement/edit/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts) | — | مفتوح |
| /SalesAgreement/view/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts#L15) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts) | — | مفتوح |
| /SalesAgreement/details/:id | تحويل | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts#L16) | إلى view/:id | — | مفتوح |

<a id="area-dueinstallments"></a>

### الأقساط المستحقة · /DueInstallments

[/DueInstallments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dueinstallments) · [تعريف المدخل L508](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L508) · [سياق الوحدة](../SALES_CURRENT_STATE.md) · [الوصول](../Authorization/DUE_INSTALLMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← الأقساط المستحقة | /DueInstallments | [القائمة L187](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L187) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DueInstallments | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/DueInstallments/due-installments.routes.ts#L5) | [DueInstallmentsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/DueInstallments/components/list/list.component.ts) | — | مفتوح |

<a id="area-salesquotation"></a>

### عرض أسعار المبيعات · /SalesQuotation

[/SalesQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesquotation) · [تعريف المدخل L515](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L515) · [سياق الوحدة](../SALES_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← عرض أسعار المبيعات | /SalesQuotation | [القائمة L175](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L175) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalesQuotation | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts#L9) | [SalesQuotationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/components/list/list.component.ts) | — | مفتوح |
| /SalesQuotation/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts#L15) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts) | — | مفتوح |
| /SalesQuotation/view/:id | واجهة | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts#L21) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts) | — | مفتوح |
| /SalesQuotation/edit/:id | واجهة | [المسار L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts#L27) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts) | — | مفتوح |
| /SalesQuotation/details/:id | واجهة | [المسار L33](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts#L33) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts) | — | مفتوح |

<a id="area-staff"></a>

### ملفات الموظفين · /Staff

[/Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staff) · [تعريف المدخل L522](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L522) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← الموظف | /Staff | [القائمة L114](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L114) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Staff | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/staff.routes.ts#L10) | [StaffComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/components/list/list.component.ts) | — | مفتوح |
| /Staff/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/staff.routes.ts#L15) | [StaffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/components/details/details.component.ts) | — | مفتوح |
| /Staff/view/:id | واجهة | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/staff.routes.ts#L21) | [StaffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/components/details/details.component.ts) | — | مفتوح |
| /Staff/edit/:id | واجهة | [المسار L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/staff.routes.ts#L27) | [StaffDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/Staff/components/details/details.component.ts) | — | مفتوح |

<a id="area-staffstatement"></a>

### كشف حساب الموظف · /StaffStatement

[/StaffStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffstatement) · [تعريف المدخل L529](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L529) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← بيان حساب الموظف | /StaffStatement | [القائمة L120](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L120) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffStatement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffStatementOfAccount/staffstatementofaccount.routes.ts#L5) | [StaffStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffStatementOfAccount/components/list/list.component.ts) | — | مفتوح |

<a id="area-alerts"></a>

### التنبيهات · /Alerts

[/Alerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-alerts) · [تعريف المدخل L536](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L536) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← التنبيهات | /Alerts | [القائمة L46](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L46) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Alerts | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/alerts/alerts.routes.ts#L5) | [AlertsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/alerts/components/list/list.component.ts) | — | مفتوح |

<a id="area-staffbalancessummary"></a>

### ملخص أرصدة الموظفين · /StaffBalancesSummary

[/StaffBalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffbalancessummary) · [تعريف المدخل L543](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L543) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← ملخص أرصدة الموظفين | /StaffBalancesSummary | [القائمة L126](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L126) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffBalancesSummary | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffBalancesSummary/staff-balances-summary.routes.ts#L5) | [StaffBalancesSummaryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffBalancesSummary/components/list/list.component.ts) | — | مفتوح |

<a id="area-stafftimesheet"></a>

### سجل ساعات الموظفين · /StaffTimesheet

[/StaffTimesheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stafftimesheet) · [تعريف المدخل L550](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L550) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← سجل ساعات الموظفين | /StaffTimesheet | [القائمة L791](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L791) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffTimesheet | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L7) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheet/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L8) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheet/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L9) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheet/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L10) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheet/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L11) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |

<a id="area-staffovertime"></a>

### الوقت الإضافي للموظفين · /StaffOverTime

[/StaffOverTime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffovertime) · [تعريف المدخل L557](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L557) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← الوقت الإضافي للموظفين | /StaffOverTime | [القائمة L132](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L132) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffOverTime | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffOverTime/staffovertime.routes.ts#L8) | [StaffOverTimeComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffOverTime/components/list/list.component.ts) | — | مفتوح |

<a id="area-staffdutyschedule"></a>

### جدول عمل الموظفين · /StaffDutySchedule

[/StaffDutySchedule](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffdutyschedule) · [تعريف المدخل L564](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L564) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← جدول عمل الموظفين | /StaffDutySchedule | [القائمة L138](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L138) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffDutySchedule | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffDutySchedule/staffdutyschedule.routes.ts#L8) | [StaffDutyScheduleComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/StaffDutySchedule/components/list/list.component.ts) | — | مفتوح |

<a id="area-item"></a>

### الأصناف · /Item

[/Item](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-item) · [تعريف المدخل L571](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L571) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← الأصناف | /Item | [القائمة L600](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L600) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Item/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/item.routes.ts#L11) | [ItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/components/list/list.component.ts) | — | مفتوح |
| /Item/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/item.routes.ts#L12) | [ItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/components/list/list.component.ts) | — | مفتوح |
| /Item | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/item.routes.ts#L13) | [ItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/Item/components/list/list.component.ts) | — | مفتوح |

<a id="area-unitsofmeasures"></a>

### وحدات القياس · /UnitsOfMeasures

[/UnitsOfMeasures](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-unitsofmeasures) · [تعريف المدخل L576](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L576) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← وحدات القياس | /UnitsOfMeasures | [القائمة L588](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L588) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /UnitsOfMeasures/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts#L15) | [UnitsOfMeasuresComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts) | — | مفتوح |
| /UnitsOfMeasures/details/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts#L16) | [UnitsOfMeasuresComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts) | — | مفتوح |
| /UnitsOfMeasures | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts#L17) | [UnitsOfMeasuresComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts) | — | مفتوح |

<a id="area-itemissue"></a>

### صرف الأصناف · /ItemIssue

[/ItemIssue](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissue) · [تعريف المدخل L583](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L583) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_ISSUE_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← صرف الأصناف | /ItemIssue | [القائمة L612](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L612) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssue/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/itemissue.routes.ts#L11) | [ItemIssuesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/components/list/list.component.ts) | — | مفتوح |
| /ItemIssue/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/itemissue.routes.ts#L12) | [ItemIssuesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/components/list/list.component.ts) | — | مفتوح |
| /ItemIssue | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/itemissue.routes.ts#L13) | [ItemIssuesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssue/components/list/list.component.ts) | — | مفتوح |

<a id="area-itemtypes"></a>

### أنواع الأصناف · /ItemTypes

[/ItemTypes](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemtypes) · [تعريف المدخل L590](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L590) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← أنواع الأصناف | /ItemTypes | [القائمة L594](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L594) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemTypes/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/item-types.routes.ts#L15) | [ItemTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/components/list/list.component.ts) | — | مفتوح |
| /ItemTypes/details/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/item-types.routes.ts#L16) | [ItemTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/components/list/list.component.ts) | — | مفتوح |
| /ItemTypes | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/item-types.routes.ts#L17) | [ItemTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemType/components/list/list.component.ts) | — | مفتوح |

<a id="area-itemissueitem"></a>

### Item Issue Item · /ItemIssueItem

[/ItemIssueItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissueitem) · [تعريف المدخل L597](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L597) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssueItem/** | تحويل | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemIssueItem/itemissueitem.routes.ts#L6) | إلى () => inject(Router).parseUrl('/ItemIssue') | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-itemrequisition"></a>

### طلبات الأصناف · /ItemRequisition

[/ItemRequisition](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemrequisition) · [تعريف المدخل L604](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L604) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_REQUISITION_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← طلبات الأصناف | /ItemRequisition | [القائمة L606](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L606) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemRequisition/purchase-request/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts#L13) | [ItemRequisitionPurchaseRequestComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/components/purchase-request/purchase-request.component.ts) | — | مفتوح |
| /ItemRequisition/create | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts#L14) | [ItemRequisitionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts) | — | مفتوح |
| /ItemRequisition/details/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts#L15) | [ItemRequisitionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts) | — | مفتوح |
| /ItemRequisition | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts#L16) | [ItemRequisitionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts) | — | مفتوح |

<a id="area-itemrequisitionitem"></a>

### Item Requisition Item · /ItemRequisitionItem

[/ItemRequisitionItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemrequisitionitem) · [تعريف المدخل L611](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L611) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemRequisitionItem/** | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemRequisitionItem/itemrequisitionitem.routes.ts#L7) | إلى /ItemRequisition | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-itemreturn"></a>

### مرتجعات الأصناف · /ItemReturn

[/ItemReturn](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemreturn) · [تعريف المدخل L618](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L618) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_RETURN_STOCK_TRANSFER_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← إرجاع الأصناف | /ItemReturn | [القائمة L618](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L618) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemReturn/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts#L11) | [ItemReturnsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/components/list/list.component.ts) | — | مفتوح |
| /ItemReturn/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts#L12) | [ItemReturnsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/components/list/list.component.ts) | — | مفتوح |
| /ItemReturn | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts#L13) | [ItemReturnsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturn/components/list/list.component.ts) | — | مفتوح |

<a id="area-itemreturnitem"></a>

### Item Return Item · /ItemReturnItem

[/ItemReturnItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemreturnitem) · [تعريف المدخل L625](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L625) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemReturnItem/** | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/ItemReturnItem/itemreturnitem.routes.ts#L7) | إلى /ItemReturn | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-stocktransfer"></a>

### تحويل المخزون · /StockTransfer

[/StockTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocktransfer) · [تعريف المدخل L632](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L632) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_RETURN_STOCK_TRANSFER_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← تحويل المخزون | /StockTransfer | [القائمة L624](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L624) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockTransfer/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts#L11) | [StockTransfersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/components/list/list.component.ts) | — | مفتوح |
| /StockTransfer/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts#L12) | [StockTransfersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/components/list/list.component.ts) | — | مفتوح |
| /StockTransfer | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts#L13) | [StockTransfersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransfer/components/list/list.component.ts) | — | مفتوح |

<a id="area-stocktransferitem"></a>

### Stock Transfer Item · /StockTransferItem

[/StockTransferItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocktransferitem) · [تعريف المدخل L639](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L639) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockTransferItem/** | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Stock/StockTransferItem/stocktransferitem.routes.ts#L7) | إلى /StockTransfer | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-purchaseordersdetailreport"></a>

### تفاصيل أوامر الشراء · /PurchaseOrdersDetailReport

[/PurchaseOrdersDetailReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseordersdetailreport) · [تعريف المدخل L646](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L646) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل أوامر الشراء | /PurchaseOrdersDetailReport | [القائمة L647](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L647) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseOrdersDetailReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/purchaseOrdersDetailReport/purchaseOrdersDetailReport.routes.ts#L5) | [PurchaseOrdersDetailReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/purchaseOrdersDetailReport/component/purchase-orders-detail-report/purchase-orders-detail-report.component.ts) | — | مفتوح |

<a id="area-grnpendingreport"></a>

### الاستلامات المعلقة · /GrnPendingReport

[/GrnPendingReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-grnpendingreport) · [تعريف المدخل L653](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L653) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير استلامات البضائع المعلقة | /GrnPendingReport | [القائمة L671](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L671) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /GrnPendingReport | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/GetGrnPendingReport/GetGrnPendingReport.routes.ts#L7) | [GetGrnPendingReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/GetGrnPendingReport/component/get-grn-pending-report/get-grn-pending-report.component.ts) | — | مفتوح |

<a id="area-itemsreturnreport"></a>

### مرتجعات الأصناف · /ItemsReturnReport

[/ItemsReturnReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemsreturnreport) · [تعريف المدخل L660](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L660) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير إرجاع الأصناف | /ItemsReturnReport | [القائمة L665](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L665) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemsReturnReport | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/itemsReturnReport/itemsReturnReport.routes.ts#L6) | [ItemsReturnReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/itemsReturnReport/component/items-return-report/items-return-report.component.ts) | — | مفتوح |

<a id="area-detailedstockreport"></a>

### المخزون التفصيلي · /DetailedStockReport

[/DetailedStockReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-detailedstockreport) · [تعريف المدخل L667](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L667) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل المخزون | /DetailedStockReport | [القائمة L641](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L641) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DetailedStockReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/DetailedStockReport/DetailedStockReport.routes.ts#L5) | [DetailedStockReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/DetailedStockReport/component/detailed-stock-report/detailed-stock-report.component.ts) | — | مفتوح |

<a id="area-stocksummary"></a>

### ملخص المخزون · /StockSummary

[/StockSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocksummary) · [تعريف المدخل L674](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L674) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← ملخص المخزون | /StockSummary | [القائمة L635](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L635) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockSummary | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/StockSummary/StockSummary.routes.ts#L5) | [StockSummaryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/StockSummary/component/stock-summary/stock-summary.component.ts) | — | مفتوح |

<a id="area-partsmovingreport"></a>

### حركة الأصناف · /PartsMovingReport

[/PartsMovingReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-partsmovingreport) · [تعريف المدخل L681](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L681) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير حركة قطع الغيار | /PartsMovingReport | [القائمة L677](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L677) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PartsMovingReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/GetPartsMovingReport/GetPartsMovingReport.routes.ts#L5) | [GetPartsMovingReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/GetPartsMovingReport/component/get-parts-moving-report/get-parts-moving-report.component.ts) | — | مفتوح |

<a id="area-itemissuereport"></a>

### صرف الأصناف · /ItemIssueReport

[/ItemIssueReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissuereport) · [تعريف المدخل L688](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L688) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير صرف الأصناف | /ItemIssueReport | [القائمة L659](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L659) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssueReport | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/itemsIssueReport/itemsIssueReport.routes.ts#L6) | [ItemsIssueReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/itemsIssueReport/component/items-issue-report/items-issue-report.component.ts) | — | مفتوح |

<a id="area-purchasedetailsreport"></a>

### تفاصيل المشتريات · /PurchaseDetailsReport

[/PurchaseDetailsReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasedetailsreport) · [تعريف المدخل L695](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L695) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل المشتريات | /PurchaseDetailsReport | [القائمة L653](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L653) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseDetailsReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/purchaseDetailsReport/purchaseDetailsReport.routes.ts#L5) | [PurchaseDetailsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/stockReports/purchaseDetailsReport/component/purchase-details-report/purchase-details-report.component.ts) | — | مفتوح |

<a id="area-supplier"></a>

### الموردين · /Supplier

[/Supplier](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplier) · [تعريف المدخل L702](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L702) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← الموردين | /Supplier | [القائمة L77](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L77) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Supplier | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/Supplier/supplier.routes.ts#L7) | [SuppliersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/Supplier/components/list/list.component.ts) | — | مفتوح |

<a id="area-supplierstatement"></a>

### كشف حساب المورد · /SupplierStatement

[/SupplierStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplierstatement) · [تعريف المدخل L709](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L709) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← كشف حساب المورد | /SupplierStatement | [القائمة L83](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L83) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupplierStatement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/SupplierStatementOfAccount/supplierstatementofaccount.routes.ts#L5) | [SupplierStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/SupplierStatementOfAccount/components/list/list.component.ts) | — | مفتوح |

<a id="area-supplierbalancessummary"></a>

### ملخص أرصدة الموردين · /SupplierBalancesSummary

[/SupplierBalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplierbalancessummary) · [تعريف المدخل L716](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L716) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← ملخص أرصدة الموردين | /SupplierBalancesSummary | [القائمة L89](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L89) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupplierBalancesSummary | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/SupplierBalancesSummary/supplier-balances-summary.routes.ts#L5) | [SupplierBalancesSummaryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/SupplierBalancesSummary/components/list/list.component.ts) | — | مفتوح |

<a id="area-payableageanalysis"></a>

### أعمار ذمم الموردين · /PayableAgeAnalysis

[/PayableAgeAnalysis](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payableageanalysis) · [تعريف المدخل L723](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L723) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/AGE_ANALYSIS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← تحليل أعمار الذمم الدائنة | /PayableAgeAnalysis | [القائمة L95](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L95) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PayableAgeAnalysis | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/PayableAgeAnalysis/payable-age-analysis.routes.ts#L5) | [PayableAgeAnalysisComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Suppliers/PayableAgeAnalysis/components/list/list.component.ts) | — | مفتوح |

<a id="area-transaction"></a>

### Transaction · /Transaction

[/Transaction](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transaction) · [تعريف المدخل L730](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L730) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Transaction | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/transaction.routes.ts#L6) | [TransactionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/components/list/list.component.ts) | — | مفتوح |
| /Transaction/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/transaction.routes.ts#L7) | [TransactionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/components/list/list.component.ts) | — | مفتوح |
| /Transaction/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/transaction.routes.ts#L8) | [TransactionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/components/list/list.component.ts) | — | مفتوح |
| /Transaction/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/transaction.routes.ts#L9) | [TransactionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/components/list/list.component.ts) | — | مفتوح |
| /Transaction/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/transaction.routes.ts#L10) | [TransactionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Transaction/components/list/list.component.ts) | — | مفتوح |

<a id="area-transactionitem"></a>

### Transaction Item · /TransactionItem

[/TransactionItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transactionitem) · [تعريف المدخل L737](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L737) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransactionItem | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts#L6) | [TransactionItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts) | — | مفتوح |
| /TransactionItem/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts#L7) | [TransactionItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts) | — | مفتوح |
| /TransactionItem/details/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts#L8) | [TransactionItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts) | — | مفتوح |
| /TransactionItem/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts#L9) | [TransactionItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts) | — | مفتوح |
| /TransactionItem/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts#L10) | [TransactionItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts) | — | مفتوح |

<a id="area-transportationagreements"></a>

### اتفاقيات النقل · /TransportationAgreements

[/TransportationAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationagreements) · [تعريف المدخل L744](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L744) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← اتفاقيات النقل | /TransportationAgreements | [القائمة L475](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L475) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationAgreements | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts#L5) | [TransportationAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreements/details/:id | تحويل | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts#L6) | إلى view/:id | — | مفتوح |
| /TransportationAgreements/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts#L7) | [TransportationAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreements/view/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts#L8) | [TransportationAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreements/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts#L9) | [TransportationAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts) | — | مفتوح |

<a id="area-transportationagreementitem"></a>

### Transportation Agreement Item · /TransportationAgreementItem

[/TransportationAgreementItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationagreementitem) · [تعريف المدخل L751](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L751) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationAgreementItem | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts#L5) | [TransportationAgreementItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreementItem/create | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts#L6) | [TransportationAgreementItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreementItem/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts#L7) | [TransportationAgreementItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreementItem/view/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts#L8) | [TransportationAgreementItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts) | — | مفتوح |
| /TransportationAgreementItem/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts#L9) | [TransportationAgreementItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts) | — | مفتوح |

<a id="area-transportationtripsheets"></a>

### كشف الرحلات · /TransportationTripSheets

[/TransportationTripSheets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationtripsheets) · [تعريف المدخل L758](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L758) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← كشف الرحلات | /TransportationTripSheets | [القائمة L479](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L479) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationTripSheets | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts#L6) | [TransportationTripSheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TripSheet/components/list/list.component.ts) | — | مفتوح |
| /TransportationTripSheets/details/:id | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts#L11) | إلى ./ | — | مفتوح |
| /TransportationTripSheets/create | تحويل | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts#L16) | إلى ./ | — | مفتوح |

<a id="area-transportationtrips"></a>

### رحلات النقل · /TransportationTrips

[/TransportationTrips](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationtrips) · [تعريف المدخل L765](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L765) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← رحلات النقل | /TransportationTrips | [القائمة L483](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L483) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationTrips | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/trips.routes.ts#L5) | [TransportationTripsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/components/list/list.component.ts) | — | مفتوح |
| /TransportationTrips/details/:id | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/trips.routes.ts#L6) | [TransportationTripsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/components/list/list.component.ts) | — | مفتوح |
| /TransportationTrips/view/:id | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/trips.routes.ts#L7) | إلى details/:id | — | مفتوح |
| /TransportationTrips/create | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/Trips/trips.routes.ts#L8) | إلى ./ | — | مفتوح |

<a id="area-transportationinvoice"></a>

### Transportation Invoice · /TransportationInvoice

[/TransportationInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationinvoice) · [تعريف المدخل L772](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L772) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationInvoice | تحويل | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts#L7) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams: { ...queryParams, sourceKind: 'transportation', _invoiceList: 'true' } }) | — | مفتوح |
| /TransportationInvoice/create | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts#L9) | [TransportationInvoiceGenerationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/components/generation/generation.component.ts) | — | مفتوح |
| /TransportationInvoice/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts#L10) | [TransportationInvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts) | — | مفتوح |
| /TransportationInvoice/view/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts#L11) | [TransportationInvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts) | — | مفتوح |
| /TransportationInvoice/edit/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts#L12) | [TransportationInvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts) | — | مفتوح |

<a id="area-job"></a>

### الأعمال · /Job

[/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job) · [تعريف المدخل L779](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L779) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← الأعمال | /Job | [القائمة L546](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L546) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Job/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L12) | [JobEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/components/editor/editor.component.ts) | — | مفتوح |
| /Job/edit/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L13) | [JobEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/components/editor/editor.component.ts) | — | مفتوح |
| /Job/view/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L14) | [JobEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/components/editor/editor.component.ts) | — | مفتوح |
| /Job/invoice-customer/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L15) | [JobInvoiceCustomerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/components/invoice-customer/invoice-customer.component.ts) | — | مفتوح |
| /Job/details/:id | تحويل | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L20) | إلى view/:id | — | مفتوح |
| /Job | واجهة | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/job.routes.ts#L21) | [JobsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/Job/components/list/list.component.ts) | — | مفتوح |

<a id="area-jobestimation"></a>

### تقديرات الأعمال · /JobEstimation

[/JobEstimation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-jobestimation) · [تعريف المدخل L784](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L784) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تقديرات الأعمال | /JobEstimation | [القائمة L541](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L541) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JobEstimation/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts#L10) | [JobEstimationEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts) | — | مفتوح |
| /JobEstimation/edit/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts#L11) | [JobEstimationEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts) | — | مفتوح |
| /JobEstimation/view/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts#L12) | [JobEstimationEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts) | — | مفتوح |
| /JobEstimation/report | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts#L13) | [JobEstimationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/components/report/report.component.ts) | — | مفتوح |
| /JobEstimation | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts#L14) | [JobEstimationListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobEstimation/components/list/list.component.ts) | — | مفتوح |

<a id="area-lubricationjob"></a>

### سجلات التشحيم · /LubricationJob

[/LubricationJob](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-lubricationjob) · [تعريف المدخل L791](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L791) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/LUBRICATION_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← create | /LubricationJob/create | [القائمة L551](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L551) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LubricationJob/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts#L7) | [LubricationJobCreateComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts) | — | مفتوح |
| /LubricationJob/edit/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts#L8) | [LubricationJobCreateComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts) | — | مفتوح |
| /LubricationJob/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts#L9) | [LubricationJobCreateComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts) | — | مفتوح |
| /LubricationJob | تحويل | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts#L10) | إلى create | — | مفتوح |

<a id="area-jobcategory"></a>

### تصنيفات الأعمال · /JobCategory

[/JobCategory](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-jobcategory) · [تعريف المدخل L798](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L798) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← فئة العمل | /JobCategory | [القائمة L561](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L561) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JobCategory | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobCategory/jobcategory.routes.ts#L5) | [JobCategoriesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/JobCategory/components/list/list.component.ts) | — | مفتوح |

<a id="area-labourtariff"></a>

### تعريفة العمالة · /LabourTariff

[/LabourTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labourtariff) · [تعريف المدخل L805](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L805) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تعريفة العمالة | /LabourTariff | [القائمة L566](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L566) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourTariff | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourTariff/labourtariff.routes.ts#L8) | [LabourTariffComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourTariff/components/labour-tariff/labour-tariff.component.ts) | — | مفتوح |

<a id="area-labouractivities"></a>

### أنشطة العمالة · /LabourActivities

[/LabourActivities](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labouractivities) · [تعريف المدخل L812](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L812) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← أنشطة العمالة | /LabourActivities | [القائمة L556](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L556) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourActivities | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourActivities/labouractivities.routes.ts#L6) | [LabourActivitiesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourActivities/components/list/list.component.ts) | — | مفتوح |

<a id="area-labouractivitiesreport"></a>

### تقرير أنشطة العمالة · /LabourActivitiesReport

[/LabourActivitiesReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labouractivitiesreport) · [تعريف المدخل L819](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L819) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/WORKSHOP_EXECUTION_BRANCH_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تقرير أنشطة العمالة | /LabourActivitiesReport | [القائمة L571](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L571) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourActivitiesReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourActivitiesReport/labour-activities-report.routes.ts#L5) | [LabourActivitiesReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/LabourActivitiesReport/components/report/report.component.ts) | — | مفتوح |

<a id="area-workorder"></a>

### أوامر العمل · /WorkOrder

[/WorkOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workorder) · [تعريف المدخل L826](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L826) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← أوامر العمل | /WorkOrder | [القائمة L536](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L536) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /WorkOrder/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/workorder.routes.ts#L8) | [WorkOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts) | — | مفتوح |
| /WorkOrder/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/workorder.routes.ts#L9) | [WorkOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts) | — | مفتوح |
| /WorkOrder/view/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/workorder.routes.ts#L10) | [WorkOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts) | — | مفتوح |
| /WorkOrder/details/:id | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/workorder.routes.ts#L11) | إلى view/:id | — | مفتوح |
| /WorkOrder | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/workorder.routes.ts#L12) | [WorkOrdersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/WorkOrder/components/list/list.component.ts) | — | مفتوح |

<a id="area-workshopvehicles"></a>

### المركبات · /workshopVehicles

[/workshopVehicles](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshopvehicles) · [تعريف المدخل L833](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L833) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← المركبات | /workshopVehicles | [القائمة L531](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L531) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /workshopVehicles | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/workshopVehicles/workshopVehicles.routes.ts#L7) | [WorkshopVehiclesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Workshop/workshopVehicles/components/list/list.component.ts) | — | مفتوح |

<a id="area-journal"></a>

### اليومية · /Journal

[/Journal](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journal) · [تعريف المدخل L840](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L840) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/JOURNAL_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← اليومية | /Journal | [القائمة L1180](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1180) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Journal | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Journal/journal.routes.ts#L5) | [JournalComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Journal/components/journal/journal.component.ts) | — | مفتوح |

<a id="area-linkaccounts"></a>

### ربط الحسابات · /LinkAccounts

[/LinkAccounts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-linkaccounts) · [تعريف المدخل L847](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L847) · [المجال](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md) · [الوصول](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← ربط الحسابات | /LinkAccounts | [القائمة L1156](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1156) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LinkAccounts | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Link%20Accounts/LinkAccounts/linkaccounts.routes.ts#L8) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Link%20Accounts/LinkAccounts/components/details/details.component.ts) | — | مفتوح |

<a id="area-financialreportsettings"></a>

### القوائم المالية · /FinancialReportSettings

[/FinancialReportSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-financialreportsettings) · [تعريف المدخل L854](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L854) · [المجال](../Accounts/FINANCIAL_REPORT_SETTINGS_FEATURE_REVIEW.md) · [الوصول](../Authorization/FINANCIAL_REPORT_SETTINGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Financial Report Settings | /FinancialReportSettings | [القائمة L1159](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1159) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FinancialReportSettings | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FinancialReportSettings/financial-report-settings.routes.ts#L6) | [FinancialReportSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FinancialReportSettings/components/workspace/workspace.component.ts) | — | مفتوح |

<a id="area-importvehicles"></a>

### المركبات · /ImportVehicles

[/ImportVehicles](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importvehicles) · [تعريف المدخل L860](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L860) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← المركبات | /ImportVehicles | [القائمة L1485](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1485) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportVehicles | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportVehicles/import-vehicle.routes.ts#L5) | [ImportVehicleComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportVehicles/components/list/list.component.ts) | — | مفتوح |

<a id="area-emailtemplates"></a>

### قوالب الرسائل · /EmailTemplates

[/EmailTemplates](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-emailtemplates) · [تعريف المدخل L867](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L867) · [المجال](../EMAIL_TEMPLATES_SETTINGS_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← قوالب البريد الإلكتروني | /EmailTemplates | [القائمة L1399](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1399) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EmailTemplates | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/emailTemplates/emailTemplates.routes.ts#L8) | [EmailTemplatesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/emailTemplates/components/list/list.component.ts) | — | مفتوح |

<a id="area-correctvehiclestatus"></a>

### تصحيح حالة المركبة · /CorrectVehicleStatus

[/CorrectVehicleStatus](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-correctvehiclestatus) · [تعريف المدخل L874](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L874) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← تصحيح حالة المركبة | /CorrectVehicleStatus | [القائمة L1433](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1433) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CorrectVehicleStatus | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/correctVehicleStatus/correctVehicleStatus.routes.ts#L6) | [CorrectVehicleStatusComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/correctVehicleStatus/components/list/list.component.ts) | — | مفتوح |

<a id="area-importsaliktolls"></a>

### سالك · /ImportSalikTolls

[/ImportSalikTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importsaliktolls) · [تعريف المدخل L881](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L881) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← سالك | /ImportSalikTolls | [القائمة L1486](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1486) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportSalikTolls | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportSalik/import-salik.routes.ts#L5) | [ImportSalikComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportSalik/components/list/list.component.ts) | — | مفتوح |

<a id="area-importdarbtolls"></a>

### درب · /ImportDarbTolls

[/ImportDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importdarbtolls) · [تعريف المدخل L888](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L888) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← درب | /ImportDarbTolls | [القائمة L1487](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1487) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportDarbTolls | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportDarb/import-darb.routes.ts#L5) | [ImportDarbComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportDarb/components/list/list.component.ts) | — | مفتوح |

<a id="area-importfines"></a>

### المخالفات · /ImportFines

[/ImportFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importfines) · [تعريف المدخل L895](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L895) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← المخالفات | /ImportFines | [القائمة L1488](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1488) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportFines | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportFines/import-fines.routes.ts#L5) | [ImportFineComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportFines/components/list/list.component.ts) | — | مفتوح |

<a id="area-importstaff"></a>

### الموظفين · /ImportStaff

[/ImportStaff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importstaff) · [تعريف المدخل L902](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L902) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الموظفين | /ImportStaff | [القائمة L1489](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1489) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportStaff | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportStaff/import-staff.routes.ts#L5) | [ImportStaffComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportStaff/components/list/list.component.ts) | — | مفتوح |

<a id="area-importsuppliers"></a>

### الموردين · /ImportSuppliers

[/ImportSuppliers](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importsuppliers) · [تعريف المدخل L909](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L909) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الموردين | /ImportSuppliers | [القائمة L1490](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1490) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportSuppliers | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportSuppliers/import-suppliers.routes.ts#L5) | [ImportSupplierComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportSuppliers/components/list/list.component.ts) | — | مفتوح |

<a id="area-importindividualpartner"></a>

### شريك فردي · /ImportIndividualPartner

[/ImportIndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importindividualpartner) · [تعريف المدخل L916](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L916) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← شريك فردي | /ImportIndividualPartner | [القائمة L1494](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1494) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportIndividualPartner | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportIndividualPartner/import-individual-partner.routes.ts#L5) | [ImportIndividualPartnerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportIndividualPartner/components/list/list.component.ts) | — | مفتوح |

<a id="area-importcompanies"></a>

### الشركات · /ImportCompanies

[/ImportCompanies](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importcompanies) · [تعريف المدخل L923](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L923) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الشركات | /ImportCompanies | [القائمة L1498](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1498) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportCompanies | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportCompanies/import-companies.routes.ts#L5) | [ImportCompaniesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportCompanies/components/list/list.component.ts) | — | مفتوح |

<a id="area-importcustomers"></a>

### العملاء · /ImportCustomers

[/ImportCustomers](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importcustomers) · [تعريف المدخل L930](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L930) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← العملاء | /ImportCustomers | [القائمة L1502](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1502) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportCustomers | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportCustomers/import-customers.routes.ts#L5) | [ImportCustomerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportCustomers/components/list/list.component.ts) | — | مفتوح |

<a id="area-importassets"></a>

### استيراد الأصول · /ImportAssets

[/ImportAssets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importassets) · [تعريف المدخل L937](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L937) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الأصول | /ImportAssets | [القائمة L1506](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1506) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportAssets | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportAssets/import-assets.routes.ts#L5) | [ImportAssetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportAssets/components/list/list.component.ts) | — | مفتوح |

<a id="area-importitems"></a>

### العناصر · /ImportItems

[/ImportItems](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importitems) · [تعريف المدخل L944](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L944) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← العناصر | /ImportItems | [القائمة L1507](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1507) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportItems | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportItems/import-items.routes.ts#L5) | [ImportItemComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportItems/components/list/list.component.ts) | — | مفتوح |

<a id="area-importrentalagreements"></a>

### اتفاقيات التأجير · /ImportRentalAgreements

[/ImportRentalAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importrentalagreements) · [تعريف المدخل L951](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L951) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير | /ImportRentalAgreements | [القائمة L1508](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1508) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportRentalAgreements | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportRentalAgreements/import-rental-agreements.routes.ts#L5) | [ImportRentalAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportRentalAgreements/components/list/list.component.ts) | — | مفتوح |

<a id="area-importclosedrentalagreements"></a>

### اتفاقيات التأجير المغلقة · /ImportClosedRentalAgreements

[/ImportClosedRentalAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importclosedrentalagreements) · [تعريف المدخل L958](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L958) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير المغلقة | /ImportClosedRentalAgreements | [القائمة L1512](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1512) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportClosedRentalAgreements | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportClosedRentalAgreements/import-closed-rental-agreements.routes.ts#L5) | [ImportClosedRentalAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportClosedRentalAgreements/components/list/list.component.ts) | — | مفتوح |

<a id="area-importleaseagreements"></a>

### اتفاقيات التأجير التمويلي · /ImportLeaseAgreements

[/ImportLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importleaseagreements) · [تعريف المدخل L965](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L965) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير التمويلي | /ImportLeaseAgreements | [القائمة L1516](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1516) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportLeaseAgreements | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportLeaseAgreements/import-lease-agreements.routes.ts#L5) | [ImportLeaseAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportLeaseAgreements/components/list/list.component.ts) | — | مفتوح |

<a id="area-importclosedleaseagreements"></a>

### اتفاقيات التأجير التمويلي المغلقة · /ImportClosedLeaseAgreements

[/ImportClosedLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importclosedleaseagreements) · [تعريف المدخل L972](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L972) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير التمويلي المغلقة | /ImportClosedLeaseAgreements | [القائمة L1520](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1520) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportClosedLeaseAgreements | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportClosedLeaseAgreements/import-closed-lease-agreements.routes.ts#L5) | [ImportClosedLeaseAgreementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataImport/ImportClosedLeaseAgreements/components/list/list.component.ts) | — | مفتوح |

<a id="area-branch"></a>

### الفروع · /Branch

[/Branch](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-branch) · [تعريف المدخل L979](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L979) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/USER_BRANCH_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الفروع | /Branch | [القائمة L1369](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1369) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Branch | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Branches/branch.routes.ts#L7) | [BranchesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Branches/components/list/list.component.ts) | — | مفتوح |

<a id="area-checklistitem"></a>

### بنود الفحص · /ChecklistItem

[/ChecklistItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-checklistitem) · [تعريف المدخل L986](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L986) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← قائمة التحقق | /ChecklistItem | [القائمة L1416](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1416) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChecklistItem | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ChecklistItem/checklistitem.routes.ts#L5) | [ChecklistItemsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ChecklistItem/components/list/list.component.ts) | — | مفتوح |

<a id="area-changevoucherno"></a>

### Change Voucher No · /ChangeVoucherNo

[/ChangeVoucherNo](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-changevoucherno) · [تعريف المدخل L993](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L993) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChangeVoucherNo | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/changeVoucherNo/changeVoucherNo.routes.ts#L5) | [ChangeVoucherNoComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/changeVoucherNo/components/list/list.component.ts) | — | مفتوح |

<a id="area-contactgroup"></a>

### مجموعات جهات الاتصال · /ContactGroup

[/ContactGroup](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-contactgroup) · [تعريف المدخل L1000](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1000) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← مجموعات الاتصال | /ContactGroup | [القائمة L1390](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1390) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ContactGroup | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ContactGroups/contactgroup.routes.ts#L5) | [ContactGroupsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ContactGroups/components/list/list.component.ts) | — | مفتوح |

<a id="area-costcenter"></a>

### مراكز التكلفة · /CostCenter

[/CostCenter](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-costcenter) · [تعريف المدخل L1007](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1007) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/FINANCIAL_SETTINGS_LIST_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← مراكز التكلفة | /CostCenter | [القائمة L1158](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1158) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CostCenter | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CostCenters/costcenter.routes.ts#L5) | [CostCentersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CostCenters/components/list/list.component.ts) | — | مفتوح |

<a id="area-currency"></a>

### العملات · /Currency

[/Currency](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-currency) · [تعريف المدخل L1014](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1014) · [الدليل](../CURRENCY_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← العملات | /Currency | [القائمة L1152](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1152) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Currency | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/currency.routes.ts#L5) | [CurrenciesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/components/list/list.component.ts) | — | مفتوح |

<a id="area-exchangerate"></a>

### Exchange Rate · /ExchangeRate

[/ExchangeRate](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-exchangerate) · [تعريف المدخل L1021](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1021) · [الدليل](../CURRENCY_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Exchange Rate | /ExchangeRate | [القائمة L1153](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1153) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ExchangeRate | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/exchange-rate.routes.ts#L5) | [CurrencyRatesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/components/rates/rates.component.ts) | — | مفتوح |
| /ExchangeRate/:currencyId | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/exchange-rate.routes.ts#L11) | [CurrencyRatesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Currencies/components/rates/rates.component.ts) | — | مفتوح |

<a id="area-currencyrevaluation"></a>

### تقييم العملات · /CurrencyRevaluation

[/CurrencyRevaluation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-currencyrevaluation) · [تعريف المدخل L1028](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1028) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← تقييم العملات | /CurrencyRevaluation | [القائمة L1154](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1154) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CurrencyRevaluation | واجهة | [المسار L4](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/CurrencyRevaluation/currency-revaluation.routes.ts#L4) | [CurrencyRevaluationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/CurrencyRevaluation/components/workspace/currency-revaluation.component.ts) | — | مفتوح |

<a id="area-country"></a>

### الدول · /Country

[/Country](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-country) · [تعريف المدخل L1035](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1035) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الدول | /Country | [القائمة L1370](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1370) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Country | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Countries/country.routes.ts#L5) | [CountriesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Countries/components/list/list.component.ts) | — | مفتوح |

<a id="area-sponsership"></a>

### الكفالات · /SponserShip

[/SponserShip](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-sponsership) · [تعريف المدخل L1042](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1042) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الرعايات | /SponserShip | [القائمة L1371](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1371) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SponserShip | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/SponserShips/sponsership.routes.ts#L5) | [SponserShipsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/SponserShips/components/list/list.component.ts) | — | مفتوح |

<a id="area-customerproject"></a>

### مشروعات العملاء · /CustomerProject

[/CustomerProject](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerproject) · [تعريف المدخل L1049](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1049) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← مشاريع العملاء | /CustomerProject | [القائمة L1394](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1394) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerProject | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomerProjects/CustomerProject/customerproject.routes.ts#L5) | [CustomerProjectsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomerProjects/CustomerProject/components/list/list.component.ts) | — | مفتوح |

<a id="area-customerrequest"></a>

### طلبات العملاء · /CustomerRequest

[/CustomerRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerrequest) · [تعريف المدخل L1056](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1056) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← طلبات العملاء | /CustomerRequest | [القائمة L1386](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1386) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerRequest | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomerRequests/customerrequest.routes.ts#L5) | [CustomerRequestsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomerRequests/components/list/list.component.ts) | — | مفتوح |

<a id="area-customlookup"></a>

### القوائم المخصصة · /CustomLookup

[/CustomLookup](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customlookup) · [تعريف المدخل L1063](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1063) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← عمليات البحث المخصصة | /CustomLookup | [القائمة L1417](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1417) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomLookup | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomLookups/customlookup.routes.ts#L5) | [CustomLookupsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/CustomLookups/components/list/list.component.ts) | — | مفتوح |

<a id="area-industry"></a>

### الصناعات · /Industry

[/Industry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-industry) · [تعريف المدخل L1070](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1070) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الصناعات | /Industry | [القائمة L1372](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1372) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Industry | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Industries/industry.routes.ts#L5) | [IndustriesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Industries/components/list/list.component.ts) | — | مفتوح |

<a id="area-language"></a>

### اللغات · /Language

[/Language](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-language) · [تعريف المدخل L1077](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1077) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← اللغات | /Language | [القائمة L1452](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1452) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Language/texts | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Languages/language.routes.ts#L6) | [LanguageTextsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Languages/components/texts/texts.component.ts) | — | مفتوح |
| /Language | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Languages/language.routes.ts#L11) | [LanguagesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Languages/components/list/list.component.ts) | — | مفتوح |

<a id="area-paymentmethod"></a>

### طرق الدفع · /PaymentMethod

[/PaymentMethod](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-paymentmethod) · [تعريف المدخل L1084](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1084) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/FINANCIAL_SETTINGS_LIST_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← طرق الدفع | /PaymentMethod | [القائمة L1157](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1157) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaymentMethod | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/PaymentMethods/paymentmethod.routes.ts#L5) | [PaymentMethodsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/PaymentMethods/components/list/list.component.ts) | — | مفتوح |

<a id="area-replacementreason"></a>

### أسباب الاستبدال · /ReplacementReason

[/ReplacementReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-replacementreason) · [تعريف المدخل L1091](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1091) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب الاستبدال | /ReplacementReason | [القائمة L1425](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1425) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ReplacementReason | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ReplacementReasons/replacementreason.routes.ts#L5) | [ReplacementReasonsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ReplacementReasons/components/list/list.component.ts) | — | مفتوح |

<a id="area-role"></a>

### الأدوار والصلاحيات · /Role

[/Role](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-role) · [تعريف المدخل L1098](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1098) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ROLE_WORKSPACE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← الأدوار والصلاحيات | /Role | [القائمة L1451](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1451) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Role | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/role.routes.ts#L10) | [RolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/components/list/list.component.ts) | — | مفتوح |
| /Role/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/role.routes.ts#L11) | [RolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/components/list/list.component.ts) | — | مفتوح |
| /Role/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/role.routes.ts#L12) | [RolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/components/list/list.component.ts) | — | مفتوح |
| /Role/view/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/role.routes.ts#L13) | [RolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/components/list/list.component.ts) | — | مفتوح |
| /Role/edit/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/role.routes.ts#L14) | [RolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Roles/components/list/list.component.ts) | — | مفتوح |

<a id="area-saleorigin"></a>

### أصول المبيعات · /SaleOrigin

[/SaleOrigin](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-saleorigin) · [تعريف المدخل L1105](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1105) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← أصول المبيعات | /SaleOrigin | [القائمة L1398](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1398) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SaleOrigin | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/SaleOrigins/SaleOrigin/saleorigin.routes.ts#L7) | [SaleOriginsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/SaleOrigins/SaleOrigin/components/list/list.component.ts) | — | مفتوح |

<a id="area-user"></a>

### المستخدمون · /User

[/User](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-user) · [تعريف المدخل L1112](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1112) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/USERS_COMPLETION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← المستخدمين | /User | [القائمة L1450](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1450) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /User | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/user.routes.ts#L8) | [UsersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/components/list/list.component.ts) | — | مفتوح |
| /User/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/user.routes.ts#L12) | [UserDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/components/details/details.component.ts) | — | مفتوح |
| /User/create | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/user.routes.ts#L17) | [UserDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Users/components/details/details.component.ts) | — | مفتوح |

<a id="area-vehiclenotreadyreason"></a>

### أسباب عدم جاهزية المركبة · /VehicleNotReadyReason

[/VehicleNotReadyReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehiclenotreadyreason) · [تعريف المدخل L1119](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1119) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب عدم جاهزية المركبة | /VehicleNotReadyReason | [القائمة L1421](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1421) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleNotReadyReason | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/VehicleNotReadyReasons/vehiclenotreadyreason.routes.ts#L5) | [VehicleNotReadyReasonsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/VehicleNotReadyReasons/components/list/list.component.ts) | — | مفتوح |

<a id="area-voucherreason"></a>

### أسباب المستندات · /VoucherReason

[/VoucherReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-voucherreason) · [تعريف المدخل L1126](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1126) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب القسيمة | /VoucherReason | [القائمة L1429](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1429) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VoucherReason | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/VoucherReasons/voucherreason.routes.ts#L5) | [VoucherReasonsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/VoucherReasons/components/list/list.component.ts) | — | مفتوح |

<a id="area-approvaldocuments"></a>

### مستندات الموافقة · /ApprovalDocuments

[/ApprovalDocuments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-approvaldocuments) · [تعريف المدخل L1133](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1133) · [الدليل](../ERP_APPROVAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← Approval Documents | /ApprovalDocuments | [القائمة L1454](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1454) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ApprovalDocuments | واجهة | [المسار L1133](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1133) | [ApprovalDocumentsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/approval-documents/approval-documents.component.ts) | — | مفتوح |

<a id="area-settings"></a>

### إعدادات الشركة · /Settings

[/Settings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-settings) · [تعريف المدخل L1140](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1140) · [الدليل](../SETTINGS_CONSUMPTION_IMPACT_ANALYSIS.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← الإعدادات | /Settings | [القائمة L1453](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1453) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Settings | مكوّن أب | [المسار L58](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L58) | [SettingsLayoutComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/settings-layout/settings-layout.component.ts) | — | مفتوح |
| /Settings/common | واجهة | [المسار L65](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L65) | [CommonComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/common/common.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| /Settings/profile | واجهة | [المسار L73](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L73) | [ProfileComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/profile/profile.component.ts) | [profile](SETTINGS_MASTER_MATRIX.md#set-profile) | مفتوح |
| /Settings/holidaysSetting | واجهة | [المسار L81](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L81) | [HolidaysSettingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/holidays-setting/holidays-setting.component.ts) | [holidaysSetting](SETTINGS_MASTER_MATRIX.md#set-holidayssetting) | مفتوح |
| /Settings/documentNumber | واجهة | [المسار L89](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L89) | [DocumentNumberComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/document-number/document-number.component.ts) | [documentNumber](SETTINGS_MASTER_MATRIX.md#set-documentnumber) | مفتوح |
| /Settings/userManagement | واجهة | [المسار L97](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L97) | [UserManagementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/user-management/user-management.component.ts) | [userManagement](SETTINGS_MASTER_MATRIX.md#set-usermanagement) | مفتوح |
| /Settings/eSalik | واجهة | [المسار L105](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L105) | [ESalikComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/e-salik/e-salik.component.ts) | [eSalik](SETTINGS_MASTER_MATRIX.md#set-esalik) | مفتوح |
| /Settings/eDarb | واجهة | [المسار L113](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L113) | [EDarbComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/e-darb/e-darb.component.ts) | [eDarb](SETTINGS_MASTER_MATRIX.md#set-edarb) | مفتوح |
| /Settings/directDebitAuthorizationSetting | واجهة | [المسار L121](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L121) | [DDAComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/dda/dda.component.ts) | [directDebitAuthorizationSetting](SETTINGS_MASTER_MATRIX.md#set-directdebitauthorizationsetting) | مفتوح |
| /Settings/limousineSettings | واجهة | [المسار L127](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L127) | [LimousineComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/limousine/limousine.component.ts) | [limousineSettings](SETTINGS_MASTER_MATRIX.md#set-limousinesettings) | مفتوح |
| /Settings/emailSmtp | واجهة | [المسار L135](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L135) | [EmailSmtpSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/email-smtp-settings/email-smtp-settings.component.ts) | [emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) | مفتوح |
| /Settings/notificationsSettingsModel | واجهة | [المسار L141](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L141) | [NotificationsSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/notifications/notifications.component.ts) | [notificationsSettingsModel](SETTINGS_MASTER_MATRIX.md#set-notificationssettingsmodel) | مفتوح |
| /Settings/paymentGatewaySetting | واجهة | [المسار L149](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L149) | [PaymentGatewaySettingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/payment-gateway-setting/payment-gateway-setting.component.ts) | [paymentGatewaySetting](SETTINGS_MASTER_MATRIX.md#set-paymentgatewaysetting) | مفتوح |
| /Settings/approvalLevel | واجهة | [المسار L157](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L157) | [ApprovalsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/approvals/approvals.component.ts) | [approvalLevel](SETTINGS_MASTER_MATRIX.md#set-approvallevel) | مفتوح |
| /Settings/vehicleExpenses | واجهة | [المسار L165](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L165) | [VehicleExpenseSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/vehicle-expense-settings/vehicle-expense-settings.component.ts) | [vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) | مفتوح |
| /Settings/workshopSetting | واجهة | [المسار L171](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L171) | [WorkshopSettingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/workshop/workshop.component.ts) | [workshopSetting](SETTINGS_MASTER_MATRIX.md#set-workshopsetting) | مفتوح |
| /Settings/finesSettings | واجهة | [المسار L179](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L179) | [FinesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/fines/fines.component.ts) | [finesSettings](SETTINGS_MASTER_MATRIX.md#set-finessettings) | مفتوح |
| /Settings/chargeSettings | واجهة | [المسار L187](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L187) | [ChargesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/charges/charges.component.ts) | [chargeSettings](SETTINGS_MASTER_MATRIX.md#set-chargesettings) | مفتوح |
| /Settings/brokerSetting | واجهة | [المسار L195](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L195) | [BrokerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/broker/broker.component.ts) | [brokerSetting](SETTINGS_MASTER_MATRIX.md#set-brokersetting) | مفتوح |
| /Settings/nationIDFormat | واجهة | [المسار L203](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L203) | [NationIDFormatComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/nation-id-format/nation-idformat.component.ts) | [nationIDFormat](SETTINGS_MASTER_MATRIX.md#set-nationidformat) | مفتوح |
| /Settings/hrmSetting | واجهة | [المسار L211](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L211) | [HrmComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/hrm/hrm.component.ts) | [hrmSetting](SETTINGS_MASTER_MATRIX.md#set-hrmsetting) | مفتوح |
| /Settings/apiKeySetting | واجهة | [المسار L216](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L216) | [ApiKeyComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/api-key/api-key.component.ts) | [apiKeySetting](SETTINGS_MASTER_MATRIX.md#set-apikeysetting) | مفتوح |
| /Settings/enterpriseDashboard | واجهة | [المسار L224](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L224) | [EnterpriseDashboardComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/enterprise-dashboard/enterprise-dashboard.component.ts) | [enterpriseDashboard](SETTINGS_MASTER_MATRIX.md#set-enterprisedashboard) | مفتوح |
| /Settings/agreementDocument | واجهة | [المسار L230](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L230) | [AgreementDocumentComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/agreement-document/agreement-document.component.ts) | [agreementDocument](SETTINGS_MASTER_MATRIX.md#set-agreementdocument) | مفتوح |
| /Settings/formsAndFields | واجهة | [المسار L238](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L238) | [FormsAndFieldsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/forms-and-fields/forms-and-fields.component.ts) | [formsAndFields](SETTINGS_MASTER_MATRIX.md#set-formsandfields) | مفتوح |
| /Settings/fields | واجهة | [المسار L246](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L246) | [FieldsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/fields/fields.component.ts) | [fields](SETTINGS_MASTER_MATRIX.md#set-fields) | مفتوح |
| /Settings/costCenters | واجهة | [المسار L254](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L254) | [CostCentersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/cost-centers/cost-centers.component.ts) | [costCenters](SETTINGS_MASTER_MATRIX.md#set-costcenters) | مفتوح |
| /Settings/equipment | واجهة | [المسار L262](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L262) | [EquipmentComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/components/equipment/equipment.component.ts) | [equipment](SETTINGS_MASTER_MATRIX.md#set-equipment) | مفتوح |
| /Settings | تحويل | [المسار L270](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/Settings/settings.routes.ts#L270) | إلى common | — | مفتوح |

<a id="area-account"></a>

### دليل الحسابات · /Account

[/Account](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-account) · [تعريف المدخل L1147](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1147) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_CHART_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← دليل الحسابات | /Account | [القائمة L1163](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1163) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Account | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Account/account.routes.ts#L9) | [AccountsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Account/components/list/list.component.ts) | — | مفتوح |
| /Account/details/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Account/account.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Account/components/details/details.component.ts) | — | مفتوح |

<a id="area-bank"></a>

### الحسابات البنكية · /Bank

[/Bank](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bank) · [تعريف المدخل L1154](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1154) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← حسابات البنك | /Bank | [القائمة L1072](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1072) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Bank | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Bank/bank.routes.ts#L5) | [BanksComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Bank/components/list/list.component.ts) | — | مفتوح |

<a id="area-pdcreceivable"></a>

### الشيكات الواردة · /PDCReceivable

[/PDCReceivable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcreceivable) · [تعريف المدخل L1161](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1161) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/RECEIVABLE_CHEQUES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← الشيك المستحقة | /PDCReceivable | [القائمة L1078](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1078) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PDCReceivable | مكوّن أب | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts#L8) | [PDCReceivablesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/components/list/list.component.ts) | — | مفتوح |
| /PDCReceivable/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts#L11) | [PDCReceivableDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts) | — | مفتوح |
| /PDCReceivable/view/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts#L12) | [PDCReceivableDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts) | — | مفتوح |
| /PDCReceivable/edit/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts#L13) | [PDCReceivableDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts) | — | مفتوح |
| /PDCReceivable/details/:id | تحويل | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts#L14) | إلى view/:id | — | مفتوح |

<a id="area-pdcpayable"></a>

### الشيكات الصادرة · /PDCPayable

[/PDCPayable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcpayable) · [تعريف المدخل L1168](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1168) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/PAYABLE_CHEQUES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← الشيك الدائنة | /PDCPayable | [القائمة L1084](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1084) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PDCPayable | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesPayables/pdc-payable.routes.ts#L5) | [PDCPayablesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ChequesPayables/components/list/list.component.ts) | — | مفتوح |

<a id="area-cardtransactionbanktransfer"></a>

### تسويات البطاقات · /CardTransactionBankTransfer

[/CardTransactionBankTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cardtransactionbanktransfer) · [تعريف المدخل L1175](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1175) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANKING_VOUCHERS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← تحويلات بطاقات البنك | /CardTransactionBankTransfer | [القائمة L1108](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1108) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CardTransactionBankTransfer/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts#L8) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/components/details/details.component.ts) | — | مفتوح |
| /CardTransactionBankTransfer/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts#L9) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/components/details/details.component.ts) | — | مفتوح |
| /CardTransactionBankTransfer/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/components/details/details.component.ts) | — | مفتوح |
| /CardTransactionBankTransfer/details/:id | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts#L11) | إلى view/:id | — | مفتوح |
| /CardTransactionBankTransfer | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts#L12) | [CardTransactionBankTransfersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Card%20Transactions%20Bank%20Transfers/CardTransactionBankTransfer/components/list/list.component.ts) | — | مفتوح |

<a id="area-cardtransactionbanktransferdetail"></a>

### Card Transaction Bank Transfer Detail · /CardTransactionBankTransferDetail

[/CardTransactionBankTransferDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cardtransactionbanktransferdetail) · [تعريف المدخل L1182](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1182) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CardTransactionBankTransferDetail | تحويل | [المسار L1186](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1186) | إلى /CardTransactionBankTransfer | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /CardTransactionBankTransferDetail/** | تحويل | [المسار L1187](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1187) | إلى /CardTransactionBankTransfer | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-customerdeposit"></a>

### ودائع العملاء · /CustomerDeposit

[/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) · [تعريف المدخل L1190](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1190) · [الدليل](../CUSTOMER_DEPOSITS_FEATURE_REVIEW.md) · [الوصول](../Authorization/CUSTOMER_DEPOSIT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← الإيداعات | /CustomerDeposit | [القائمة L956](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L956) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerDeposit | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CustomerDeposit/customerdeposit.routes.ts#L7) | [CustomerDepositsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CustomerDeposit/components/list/list.component.ts) | — | مفتوح |

<a id="area-cashdeposit"></a>

### الإيداعات النقدية · /CashDeposit

[/CashDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashdeposit) · [تعريف المدخل L1196](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1196) · [الدليل](../CASH_DEPOSITS_FEATURE_REVIEW.md) · [الوصول](../Authorization/BANKING_VOUCHERS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← إيداعات النقد | /CashDeposit | [القائمة L1102](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1102) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CashDeposit/create | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/cashdeposit.routes.ts#L9) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/components/details/details.component.ts) | — | مفتوح |
| /CashDeposit/view/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/cashdeposit.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/components/details/details.component.ts) | — | مفتوح |
| /CashDeposit/edit/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/cashdeposit.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/components/details/details.component.ts) | — | مفتوح |
| /CashDeposit/details/:id | تحويل | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/cashdeposit.routes.ts#L12) | إلى view/:id | — | مفتوح |
| /CashDeposit | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/cashdeposit.routes.ts#L13) | [CashDepositsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Cash%20Deposits/CashDeposit/components/list/list.component.ts) | — | مفتوح |

<a id="area-companypartner"></a>

### الشركات · /CompanyPartner

[/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) · [تعريف المدخل L1203](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1203) · [الدليل](../COMPANY_INDIVIDUAL_REVIEW_NOTES_ASSESSMENT.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← الشركات | /CompanyPartner | [القائمة L22](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L22) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CompanyPartner | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts#L6) | [CompanyPartnersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/components/list/list.component.ts) | — | مفتوح |
| /CompanyPartner/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts) | — | مفتوح |
| /CompanyPartner/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts) | — | مفتوح |
| /CompanyPartner/view/:id | واجهة | [المسار L22](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts#L22) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts) | — | مفتوح |
| /CompanyPartner/edit/:id | واجهة | [المسار L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts#L28) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts) | — | مفتوح |

<a id="area-individualpartner"></a>

### الأفراد · /IndividualPartner

[/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [تعريف المدخل L1210](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1210) · [الدليل](../INDIVIDUAL_PARTNER_ANGULAR21_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← الأفراد | /IndividualPartner | [القائمة L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L16) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IndividualPartner | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts#L6) | [IndividualPartnersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/components/list/list.component.ts) | — | مفتوح |
| /IndividualPartner/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts) | — | مفتوح |
| /IndividualPartner/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts) | — | مفتوح |
| /IndividualPartner/view/:id | واجهة | [المسار L22](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts#L22) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts) | — | مفتوح |
| /IndividualPartner/edit/:id | واجهة | [المسار L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts#L28) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts) | — | مفتوح |

<a id="area-debtcollection"></a>

### تحصيل الديون · /DebtCollection

[/DebtCollection](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-debtcollection) · [تعريف المدخل L1217](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1217) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تحصيل الديون | /DebtCollection | [القائمة L52](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L52) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DebtCollection | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/debtCollection/debtCollection.routes.ts#L5) | [DebtCollectionReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/debtCollection/components/report/report.component.ts) | — | مفتوح |

<a id="area-followupreport"></a>

### تقرير المتابعة · /followUpReport

[/followUpReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-followupreport) · [تعريف المدخل L1224](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1224) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تقرير المتابعة | /followUpReport | [القائمة L58](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L58) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /followUpReport | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/followUpReport/followUpReport.routes.ts#L5) | [FollowUpReportListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/followUpReport/components/list/list.component.ts) | — | مفتوح |

<a id="area-balancessummary"></a>

### ملخص أرصدة العملاء · /BalancesSummary

[/BalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancessummary) · [تعريف المدخل L1231](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1231) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← ملخص الأرصدة | /BalancesSummary | [القائمة L34](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L34) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalancesSummary | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/BalancesSummary/balances-summary.routes.ts#L5) | [BalancesSummaryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/BalancesSummary/components/list/list.component.ts) | — | مفتوح |

<a id="area-receivableageanalysis"></a>

### أعمار ذمم العملاء · /ReceivableAgeAnalysis

[/ReceivableAgeAnalysis](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receivableageanalysis) · [تعريف المدخل L1238](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1238) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/AGE_ANALYSIS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تحليل أعمار الحسابات المستحقة | /ReceivableAgeAnalysis | [القائمة L40](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L40) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ReceivableAgeAnalysis | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/ReceivableAgeAnalysis/receivable-age-analysis.routes.ts#L5) | [ReceivableAgeAnalysisComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/ReceivableAgeAnalysis/components/list/list.component.ts) | — | مفتوح |

<a id="area-statementofaccount"></a>

### كشف حساب العميل · /StatementOfAccount

[/StatementOfAccount](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-statementofaccount) · [تعريف المدخل L1245](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1245) · [الدليل](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← كشف حساب العملاء | /StatementOfAccount | [القائمة L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L28) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StatementOfAccount | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/StatementOfAccount/statementofaccount.routes.ts#L5) | [CustomerStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Customers/StatementOfAccount/components/list/list.component.ts) | — | مفتوح |

<a id="area-processpayroll"></a>

### معالجة الرواتب · /ProcessPayroll

[/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [تعريف المدخل L1252](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1252) · [الدليل](../HRM_PAYROLL_CALCULATION_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة الرواتب | /ProcessPayroll | [القائمة L749](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L749) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessPayroll | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/PayrollProcess/payroll-process.routes.ts#L8) | [PayrollProcessComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/PayrollProcess/components/process/payroll-process.component.ts) | — | مفتوح |

<a id="area-hrm-reports"></a>

### تقرير · /HRM/Reports

[/HRM/Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrm-reports) · [تعريف المدخل L1257](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1257) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← تقارير الموارد البشرية ← تقرير | /HRM/Reports | [القائمة L821](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L821) |
| الموارد البشرية ← تقارير الموارد البشرية ← تقرير ساعات السائقين | /HRM/Reports/DriverTimeSheet | [القائمة L822](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L822) |
| التقارير ← الموظفون والسائقون ← تقرير ساعات السائقين | /HRM/Reports/DriverTimeSheet | [القائمة L1353](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1353) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /HRM/Reports | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Reports/reports.routes.ts#L6) | [PayrollsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Reports/components/payrolls-report.component.ts) | — | مفتوح |
| /HRM/Reports/DriverTimeSheet | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Reports/reports.routes.ts#L7) | [DriverTimeSheetReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Reports/components/driver-time-sheet-report.component.ts) | — | مفتوح |

<a id="area-processedpayrolls"></a>

### مسيرات الرواتب المحفوظة · /ProcessedPayrolls

[/ProcessedPayrolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processedpayrolls) · [تعريف المدخل L1262](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1262) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← مسيرات الرواتب المحفوظة | /ProcessedPayrolls | [القائمة L759](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L759) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessedPayrolls | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/Payrolls/payrolls.routes.ts#L5) | [PayrollsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/Payrolls/components/list/list.component.ts) | — | مفتوح |

<a id="area-processleavesalary"></a>

### معالجة راتب الموظف خارج العمل · /ProcessLeaveSalary

[/ProcessLeaveSalary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processleavesalary) · [تعريف المدخل L1267](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1267) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة راتب الموظف خارج العمل | /ProcessLeaveSalary | [القائمة L754](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L754) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessLeaveSalary | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/leaveSalaryPayrollProcess/leave-salary-payroll-process.routes.ts#L9) | [PayrollProcessComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/PayrollProcess/components/process/payroll-process.component.ts) | — | مفتوح |

<a id="area-finalsettlementprocess"></a>

### معالجة التسوية النهائية · /FinalSettlementProcess

[/FinalSettlementProcess](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-finalsettlementprocess) · [تعريف المدخل L1273](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1273) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة التسوية النهائية | /FinalSettlementProcess | [القائمة L764](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L764) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FinalSettlementProcess | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/FinalSettlementProcess/final-settlement-process.routes.ts#L6) | [FinalSettlementProcessComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/FinalSettlementProcess/components/process/final-settlement-process.component.ts) | — | مفتوح |

<a id="area-payslips"></a>

### قسائم الرواتب · /PaySlips

[/PaySlips](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payslips) · [تعريف المدخل L1279](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1279) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← قسائم الرواتب | /PaySlips | [القائمة L769](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L769) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaySlips | واجهة | [المسار L3](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/PaySlips/pay-slips.routes.ts#L3) | [PaySlipsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/PaySlips/components/list/pay-slips.component.ts) | — | مفتوح |

<a id="area-attendance"></a>

### الحضور والانصراف · /Attendance

[/Attendance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-attendance) · [تعريف المدخل L1284](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1284) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← الحضور والانصراف | /Attendance | [القائمة L790](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L790) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Attendance | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts#L7) | [AttendancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts) | — | مفتوح |
| /Attendance/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts#L8) | [AttendancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts) | — | مفتوح |
| /Attendance/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts#L9) | [AttendancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts) | — | مفتوح |
| /Attendance/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts#L10) | [AttendancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts) | — | مفتوح |
| /Attendance/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts#L11) | [AttendancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts) | — | مفتوح |

<a id="area-deduction"></a>

### الاستقطاعات · /Deduction

[/Deduction](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deduction) · [تعريف المدخل L1291](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1291) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الاستقطاعات ← الاستقطاعات | /Deduction | [القائمة L811](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L811) |
| الموارد البشرية ← الاستقطاعات ← إنشاء خصم | /Deduction/create | [القائمة L812](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L812) |
| الموارد البشرية ← الاستقطاعات ← استيراد الخصومات | /Deduction/import | [القائمة L813](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L813) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Deduction | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L7) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |
| /Deduction/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L8) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |
| /Deduction/import | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L9) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |
| /Deduction/view/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L10) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |
| /Deduction/edit/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L11) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |
| /Deduction/details/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts#L12) | [DeductionsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts) | — | مفتوح |

<a id="area-holiday"></a>

### العطلات · /Holiday

[/Holiday](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-holiday) · [تعريف المدخل L1298](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1298) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← تقويم العطلات | /Holiday | [القائمة L781](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L781) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Holiday | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts#L5) | [HolidaysComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts) | — | مفتوح |
| /Holiday/create | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts#L6) | [HolidaysComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts) | — | مفتوح |
| /Holiday/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts#L7) | [HolidaysComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts) | — | مفتوح |
| /Holiday/edit/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts#L8) | [HolidaysComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts) | — | مفتوح |

<a id="area-leave"></a>

### الإجازات · /Leave

[/Leave](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leave) · [تعريف المدخل L1305](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1305) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← لوحة الإجازات | /Leave/dashboard | [القائمة L777](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L777) |
| الموارد البشرية ← الإجازات ← الإجازات | /Leave | [القائمة L778](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L778) |
| الموارد البشرية ← الإجازات ← إنشاء إجازة | /Leave/create | [القائمة L779](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L779) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Leave | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L10) | [LeavesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/components/list/list.component.ts) | — | مفتوح |
| /Leave/view/:id | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L15) | [LeaveDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts) | — | مفتوح |
| /Leave/create | واجهة | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L21) | [LeaveDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts) | — | مفتوح |
| /Leave/edit/:id | واجهة | [المسار L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L27) | [LeaveDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts) | — | مفتوح |
| /Leave/details/:id | تحويل | [المسار L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L28) | إلى view/:id | — | مفتوح |
| /Leave/dashboard | واجهة | [المسار L29](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/leave.routes.ts#L29) | [LeaveDashboardComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/Leave/components/dashboard/dashboard.component.ts) | — | مفتوح |

<a id="area-leavetype"></a>

### أنواع الإجازات · /LeaveType

[/LeaveType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leavetype) · [تعريف المدخل L1312](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1312) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← أنواع الإجازات | /LeaveType | [القائمة L780](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L780) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaveType | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts#L5) | [LeaveTypeListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts) | — | مفتوح |
| /LeaveType/create | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts#L6) | [LeaveTypeListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts) | — | مفتوح |
| /LeaveType/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts#L7) | [LeaveTypeListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts) | — | مفتوح |
| /LeaveType/edit/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts#L8) | [LeaveTypeListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts) | — | مفتوح |

<a id="area-overtime"></a>

### معالجة العمل الإضافي · /Overtime

[/Overtime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-overtime) · [تعريف المدخل L1319](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1319) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← العمل الإضافي ← معالجة العمل الإضافي | /Overtime | [القائمة L803](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L803) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Overtime | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts#L9) | [OvertimesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/components/list/list.component.ts) | — | مفتوح |
| /Overtime/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts) | — | مفتوح |
| /Overtime/view/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts) | — | مفتوح |
| /Overtime/edit/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts) | — | مفتوح |
| /Overtime/details/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts) | — | مفتوح |

<a id="area-shift"></a>

### الورديات · /Shift

[/Shift](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-shift) · [تعريف المدخل L1326](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1326) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← الورديات | /Shift | [القائمة L789](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L789) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Shift | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/shift.routes.ts#L7) | [ShiftsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts) | — | مفتوح |
| /Shift/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/shift.routes.ts#L8) | [ShiftsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts) | — | مفتوح |
| /Shift/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/shift.routes.ts#L9) | [ShiftsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts) | — | مفتوح |
| /Shift/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/shift.routes.ts#L10) | [ShiftsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts) | — | مفتوح |
| /Shift/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/shift.routes.ts#L11) | [ShiftsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts) | — | مفتوح |

<a id="area-stafftimesheets"></a>

### Staff Timesheets · /StaffTimesheets

[/StaffTimesheets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stafftimesheets) · [تعريف المدخل L1333](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1333) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffTimesheets | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L7) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheets/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L8) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheets/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L9) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheets/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L10) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |
| /StaffTimesheets/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts#L11) | [StaffTimesheetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts) | — | مفتوح |

<a id="area-loanemi"></a>

### أقساط القروض · /LoanEMI

[/LoanEMI](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loanemi) · [تعريف المدخل L1340](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1340) · [Vehicle finance](IMPACT_IMPORTS_AND_CONTROLS.md#detail-193)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← أقساط القروض | /LoanEMI | [القائمة L1127](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1127) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LoanEMI | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/loanemi.routes.ts#L5) | [LoanEMIsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/components/list/list.component.ts) | — | مفتوح |

<a id="area-loans"></a>

### القروض · /Loans

[/Loans](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loans) · [تعريف المدخل L1347](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1347) · [Vehicle finance](IMPACT_IMPORTS_AND_CONTROLS.md#detail-194)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← القروض | /Loans | [القائمة L1121](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1121) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Loans | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/loanemi.routes.ts#L13) | [LoanEMIsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/components/list/list.component.ts) | — | مفتوح |

<a id="area-loandetails"></a>

### تفاصيل القروض · /LoanDetails

[/LoanDetails](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loandetails) · [تعريف المدخل L1354](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1354) · [Vehicle finance](IMPACT_IMPORTS_AND_CONTROLS.md#detail-195)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← تفاصيل القروض | /LoanDetails | [القائمة L1133](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1133) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LoanDetails | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/loanemi.routes.ts#L17) | [LoanEMIsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Loan/Loan%20EMI's/LoanEMI/components/list/list.component.ts) | — | مفتوح |

<a id="area-bill"></a>

### فواتير الموردين · /Bill

[/Bill](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bill) · [تعريف المدخل L1361](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1361) · [الدليل](../BILL_MULTI_PURCHASE_ORDER_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← فواتير الموردين | /Bill | [القائمة L919](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L919) |
| السندات ← المشتريات والموردون ← create | /Bill/create | [القائمة L925](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L925) |
| السندات ← الرسوم والمخالفات ← ترحيل رسوم الطرق الشهري | /Bill | [القائمة L1039](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1039) |
| السندات ← الرسوم والمخالفات ← ترحيل رسوم درب الشهري | /Bill | [القائمة L1045](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1045) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Bill | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts#L5) | [BillsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/components/list/list.component.ts) | — | مفتوح |
| /Bill/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts#L10) | [BillDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts) | — | مفتوح |
| /Bill/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts#L16) | [BillDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts) | — | مفتوح |
| /Bill/edit/:id | واجهة | [المسار L22](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts#L22) | [BillDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts) | — | مفتوح |

<a id="area-journalvoucher"></a>

### سندات القيد · /JournalVoucher

[/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher) · [تعريف المدخل L1368](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1368) · [الدليل](../JVS_CURRENT_STATE.md) · [الوصول](../Authorization/JOURNAL_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← قيود اليومية | /JournalVoucher | [القائمة L974](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L974) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JournalVoucher | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts#L6) | [JournalVouchersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/components/list/list.component.ts) | — | مفتوح |
| /JournalVoucher/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts#L11) | [JournalVoucherDComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/components/details/details.component.ts) | — | مفتوح |
| /JournalVoucher/create | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts#L17) | [JournalVoucherDComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/components/details/details.component.ts) | — | مفتوح |
| /JournalVoucher/view/:id | واجهة | [المسار L23](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts#L23) | [JournalVoucherDComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/components/details/details.component.ts) | — | مفتوح |
| /JournalVoucher/edit/:id | واجهة | [المسار L24](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts#L24) | [JournalVoucherDComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/JVs/components/details/details.component.ts) | — | مفتوح |

<a id="area-creditnote"></a>

### إشعارات الدائن · /CreditNote

[/CreditNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-creditnote) · [تعريف المدخل L1375](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1375) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← إشعارات الدائن | /CreditNote | [القائمة L876](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L876) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CreditNote | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts#L8) | [CreditNoteComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/components/list/list.component.ts) | — | مفتوح |
| /CreditNote/details/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts#L13) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/components/details/details.component.ts) | — | مفتوح |
| /CreditNote/create | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/CreditNote/components/details/details.component.ts) | — | مفتوح |

<a id="area-debitnote"></a>

### إشعارات المدين · /DebitNote

[/DebitNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-debitnote) · [تعريف المدخل L1382](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1382) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← إشعارات المدين | /DebitNote | [القائمة L882](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L882) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DebitNote | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts#L6) | [DebitNotesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/components/list/list.component.ts) | — | مفتوح |
| /DebitNote/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/components/details/details.component.ts) | — | مفتوح |
| /DebitNote/create | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/DebitNotes/DebitNote/components/details/details.component.ts) | — | مفتوح |

<a id="area-goodsreceivednote"></a>

### أذونات استلام البضائع · /GoodsReceivedNote

[/GoodsReceivedNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-goodsreceivednote) · [تعريف المدخل L1389](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1389) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← أذونات استلام البضائع | /GoodsReceivedNote | [القائمة L912](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L912) |
| السندات ← المشتريات والموردون ← إنشاء إشعار استلام | /GoodsReceivedNote/create | [القائمة L918](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L918) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /GoodsReceivedNote | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts#L5) | [GrnsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/list/list.component.ts) | — | مفتوح |
| /GoodsReceivedNote/create | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts#L6) | [GrnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts) | — | مفتوح |
| /GoodsReceivedNote/view/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts#L7) | [GrnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts) | — | مفتوح |
| /GoodsReceivedNote/edit/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts#L8) | [GrnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts) | — | مفتوح |
| /GoodsReceivedNote/details/:id | تحويل | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts#L9) | إلى view/:id | — | مفتوح |

<a id="area-invoice"></a>

### الفواتير · /Invoice

[/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [تعريف المدخل L1396](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1396) · [الدليل](../RENTAL_INVOICE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← الفواتير | /Invoice | [القائمة L870](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L870) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Invoice | واجهة | [المسار L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L27) | [InvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/list/list.component.ts) | — | مفتوح |
| /Invoice/rental/details/:id | واجهة | [المسار L33](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L33) | [CoreInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/rental/edit/:id | واجهة | [المسار L39](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L39) | [CoreInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/rental/create | واجهة | [المسار L45](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L45) | [RentalGenerationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/rental-generation/rental-generation.component.ts) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/excess-kms/create | واجهة | [المسار L51](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L51) | [ExcessKmsGenerationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/excess-kms-generation/excess-kms-generation.component.ts) | — | مفتوح |
| /Invoice/excess-kms/details/:id | واجهة | [المسار L55](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L55) | [CoreInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts) | — | مفتوح |
| /Invoice/lease/details/:id | واجهة | [المسار L59](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L59) | [CoreInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts) | — | مفتوح |
| /Invoice/lease/edit/:id | واجهة | [المسار L65](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L65) | [CoreInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts) | — | مفتوح |
| /Invoice/lease/create | واجهة | [المسار L71](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L71) | [LeaseGenerationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/lease-generation/lease-generation.component.ts) | — | مفتوح |
| /Invoice/workshop/details/:id | واجهة | [المسار L77](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L77) | [WorkshopInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/workshop-editor/workshop-editor.component.ts) | — | مفتوح |
| /Invoice/workshop/edit/:id | واجهة | [المسار L83](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L83) | [WorkshopInvoiceEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/workshop-editor/workshop-editor.component.ts) | — | مفتوح |
| /Invoice/tax-advance | تحويل | [المسار L89](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L89) | إلى openUnifiedList('taxAdvance') | — | مفتوح |
| /Invoice/misc | تحويل | [المسار L90](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L90) | إلى openUnifiedList('miscellaneous') | — | مفتوح |
| /Invoice/limousine | تحويل | [المسار L92](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L92) | إلى openUnifiedList() | — | مفتوح |
| /Invoice/tax-advance/details/:id | واجهة | [المسار L93](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L93) | [TaxAdvanceDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/tax-advance-details/tax-advance-details.component.ts) | [المقدم](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) | مفتوح |
| /Invoice/tax-advance/create | واجهة | [المسار L98](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L98) | [TaxAdvanceDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/components/tax-advance-details/tax-advance-details.component.ts) | [المقدم](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) | مفتوح |
| /Invoice/equipment-rental/create | تحويل | [المسار L104](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L104) | إلى /EquipmentRentalInvoice/create | — | مفتوح |
| /Invoice/equipment-rental/details/:id | تحويل | [المسار L105](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L105) | إلى /EquipmentRentalInvoice/view/:id | — | مفتوح |
| /Invoice/limousine-bulk/create | تحويل | [المسار L106](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L106) | إلى /LimousineInvoice/create | — | مفتوح |
| /Invoice/limousine-bulk/details/:id | تحويل | [المسار L107](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L107) | إلى /LimousineInvoice/view/:id | — | مفتوح |
| /Invoice/limousine-single/create | تحويل | [المسار L108](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L108) | إلى /LimousineInvoice/create | — | مفتوح |
| /Invoice/limousine-single/details/:id | تحويل | [المسار L109](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L109) | إلى /LimousineInvoice/view/:id | — | مفتوح |
| /Invoice/transportation/create | تحويل | [المسار L110](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L110) | إلى /TransportationInvoice/create | — | مفتوح |
| /Invoice/transportation/details/:id | تحويل | [المسار L111](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L111) | إلى /TransportationInvoice/view/:id | — | مفتوح |
| /Invoice/misc/create | تحويل | [المسار L112](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L112) | إلى /MiscellaneousInvoice/create | — | مفتوح |
| /Invoice/misc/details/:id | تحويل | [المسار L113](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts#L113) | إلى /MiscellaneousInvoice/details/:id | — | مفتوح |

<a id="area-invoicebase"></a>

### Invoice Base · /InvoiceBase

[/InvoiceBase](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoicebase) · [تعريف المدخل L1403](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1403) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /InvoiceBase | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts#L6) | [InvoiceBasesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/InvoiceBase/components/list/list.component.ts) | — | مفتوح |
| /InvoiceBase/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/InvoiceBase/components/details/details.component.ts) | — | مفتوح |
| /InvoiceBase/create | تحويل | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts#L14) | إلى ./ | — | مفتوح |

<a id="area-miscellaneousinvoice"></a>

### Miscellaneous Invoice · /MiscellaneousInvoice

[/MiscellaneousInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-miscellaneousinvoice) · [تعريف المدخل L1410](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1410) · [الدليل](../MISCELLANEOUS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MiscellaneousInvoice | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts#L8) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams: { ...queryParams, sourceKind: 'miscellaneous', _invoiceList: 'true' } }) | — | مفتوح |
| /MiscellaneousInvoice/create | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts) | — | مفتوح |
| /MiscellaneousInvoice/details/:id | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts#L11) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts) | — | مفتوح |
| /MiscellaneousInvoice/edit/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts#L12) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts) | — | مفتوح |

<a id="area-miscinvoiceitem"></a>

### Misc Invoice Item · /MiscInvoiceItem

[/MiscInvoiceItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-miscinvoiceitem) · [تعريف المدخل L1417](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1417) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MiscInvoiceItem/** | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Invoices/MiscInvoiceItem/miscinvoiceitem.routes.ts#L8) | إلى /MiscellaneousInvoice | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-payment"></a>

### سندات الصرف · /Payment

[/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [تعريف المدخل L1424](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1424) · [الدليل](../PAYMENTS_FEATURE_REVIEW.md) · [الوصول](../Authorization/PAYMENT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← المدفوعات | /Payment | [القائمة L950](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L950) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Payment | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts#L9) | [PaymentsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/components/list/list.component.ts) | — | مفتوح |
| /Payment/details/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts#L14) | [PaymentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts) | — | مفتوح |
| /Payment/create | واجهة | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts#L20) | [PaymentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts) | — | مفتوح |
| /Payment/view/:id | واجهة | [المسار L26](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts#L26) | [PaymentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts) | — | مفتوح |
| /Payment/edit/:id | واجهة | [المسار L27](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts#L27) | [PaymentDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts) | — | مفتوح |

<a id="area-paymentdetail"></a>

### Payment Detail · /PaymentDetail

[/PaymentDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-paymentdetail) · [تعريف المدخل L1431](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1431) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaymentDetail/** | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Payments/PaymentDetail/paymentdetail.routes.ts#L8) | إلى /Payment | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-purchaseorder"></a>

### أوامر الشراء · /PurchaseOrder

[/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder) · [تعريف المدخل L1438](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1438) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← أوامر الشراء | /PurchaseOrder | [القائمة L906](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L906) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseOrder | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts#L6) | [PurchaseOrdersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/list/list.component.ts) | — | مفتوح |
| /PurchaseOrder/create | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts#L7) | [PurchaseOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts) | — | مفتوح |
| /PurchaseOrder/view/:id | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts#L8) | [PurchaseOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts) | — | مفتوح |
| /PurchaseOrder/edit/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts#L9) | [PurchaseOrderDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts) | — | مفتوح |
| /PurchaseOrder/details/:id | تحويل | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts#L10) | إلى view/:id | — | مفتوح |

<a id="area-purchaserequest"></a>

### طلبات الشراء · /PurchaseRequest

[/PurchaseRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaserequest) · [تعريف المدخل L1445](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1445) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← طلبات الشراء | /PurchaseRequest | [القائمة L900](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L900) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseRequest | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts#L6) | [PurchaseRequestsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/list/list.component.ts) | — | مفتوح |
| /PurchaseRequest/create | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts#L8) | [PurchaseRequestDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts) | — | مفتوح |
| /PurchaseRequest/view/:id | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts#L12) | [PurchaseRequestDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts) | — | مفتوح |
| /PurchaseRequest/edit/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts#L16) | [PurchaseRequestDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts) | — | مفتوح |
| /PurchaseRequest/details/:id | تحويل | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts#L20) | إلى view/:id | — | مفتوح |

<a id="area-purchaserequestdetail"></a>

### Purchase Request Detail · /PurchaseRequestDetail

[/PurchaseRequestDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaserequestdetail) · [تعريف المدخل L1452](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1452) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseRequestDetail | تحويل | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequestDetail/purchaserequestdetail.routes.ts#L5) | إلى /PurchaseRequest | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /PurchaseRequestDetail/** | تحويل | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequestDetail/purchaserequestdetail.routes.ts#L6) | إلى /PurchaseRequest | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-purchasereturn"></a>

### مرتجعات الشراء · /PurchaseReturn

[/PurchaseReturn](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasereturn) · [تعريف المدخل L1459](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1459) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← مرتجعات الشراء | /PurchaseReturn | [القائمة L926](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L926) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseReturn | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L7) | [PurchaseReturnsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/list/list.component.ts) | — | مفتوح |
| /PurchaseReturn/goods/create | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L12) | [GoodsReturnEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts) | — | مفتوح |
| /PurchaseReturn/goods/view/:id | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L13) | [GoodsReturnEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts) | — | مفتوح |
| /PurchaseReturn/goods/edit/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L14) | [GoodsReturnEditorComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts) | — | مفتوح |
| /PurchaseReturn/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L15) | [PurchaseReturnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts) | — | مفتوح |
| /PurchaseReturn/view/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L16) | [PurchaseReturnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts) | — | مفتوح |
| /PurchaseReturn/edit/:id | واجهة | [المسار L17](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L17) | [PurchaseReturnDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts) | — | مفتوح |
| /PurchaseReturn/details/:id | تحويل | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts#L18) | إلى view/:id | — | مفتوح |

<a id="area-purchasereturndetail"></a>

### Purchase Return Detail · /PurchaseReturnDetail

[/PurchaseReturnDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasereturndetail) · [تعريف المدخل L1466](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1466) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseReturnDetail | تحويل | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturnDetail/purchasereturndetail.routes.ts#L5) | إلى /PurchaseReturn | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |
| /PurchaseReturnDetail/** | تحويل | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturnDetail/purchasereturndetail.routes.ts#L6) | إلى /PurchaseReturn | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-receipt"></a>

### سندات القبض · /Receipt

[/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [تعريف المدخل L1473](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1473) · [الدليل](../RECEIPTS_FULL_STACK_REVIEW.md) · [الوصول](../Authorization/RECEIPT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← المقبوضات | /Receipt | [القائمة L944](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L944) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Receipt | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts#L6) | [ReceiptsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/components/list/list.component.ts) | — | مفتوح |
| /Receipt/details/:id | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts#L11) | إلى view/:id | — | مفتوح |
| /Receipt/create | واجهة | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts#L15) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts) | — | مفتوح |
| /Receipt/view/:id | واجهة | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts#L20) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts) | — | مفتوح |
| /Receipt/edit/:id | واجهة | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts#L21) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts) | — | مفتوح |

<a id="area-salaryvoucher"></a>

### سندات الرواتب · /SalaryVoucher

[/SalaryVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salaryvoucher) · [تعريف المدخل L1480](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1480) · [الدليل](../SALARY_VOUCHERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← سندات الرواتب | /SalaryVoucher | [القائمة L980](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L980) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalaryVoucher | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L7) | [PayrollsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Payroll/Payrolls/components/list/list.component.ts) | — | مفتوح |
| /SalaryVoucher/legacy | واجهة | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L13) | [SalaryVouchersComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/list/list.component.ts) | — | مفتوح |
| /SalaryVoucher/view/:id | واجهة | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L14) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/details/details.component.ts) | — | مفتوح |
| /SalaryVoucher/edit/:id | تحويل | [المسار L15](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L15) | إلى view/:id | — | مفتوح |
| /SalaryVoucher/details/:id | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L16) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/details/details.component.ts) | — | مفتوح |
| /SalaryVoucher/create | تحويل | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts#L20) | إلى legacy | — | مفتوح |

<a id="area-trafficfine"></a>

### المخالفات المرورية · /TrafficFine

[/TrafficFine](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-trafficfine) · [تعريف المدخل L1487](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1487) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الرسوم والمخالفات ← المخالفات المرورية | /TrafficFine | [القائمة L1051](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1051) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TrafficFine | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts#L8) | [TrafficFinesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/list/list.component.ts) | — | مفتوح |
| /TrafficFine/details/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts#L9) | [TrafficFineDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts) | — | مفتوح |
| /TrafficFine/edit/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts#L10) | [TrafficFineDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts) | — | مفتوح |
| /TrafficFine/create | واجهة | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts#L11) | [TrafficFineDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts) | — | مفتوح |

<a id="area-cashflowstatement"></a>

### التدفقات النقدية · /CashFlowStatement

[/CashFlowStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashflowstatement) · [تعريف المدخل L1494](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1494) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قائمة التدفق النقدي | /CashFlowStatement | [القائمة L1204](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1204) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CashFlowStatement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/CashFlowStatement/cash-flow-statement.routes.ts#L5) | [CashFlowStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/CashFlowStatement/components/list/list.component.ts) | — | مفتوح |

<a id="area-balancesheet"></a>

### الميزانية العمومية · /BalanceSheet

[/BalanceSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheet) · [تعريف المدخل L1501](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1501) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← الميزانيات العمومية ← الميزانية العمومية | /BalanceSheet | [القائمة L1200](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1200) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalanceSheet | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BalanceSheet/balance-sheet.routes.ts#L5) | [BalanceSheetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BalanceSheet/components/list/list.component.ts) | — | مفتوح |

<a id="area-balancesheetmonthwise"></a>

### الميزانية الشهرية · /BalanceSheetMonthWise

[/BalanceSheetMonthWise](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheetmonthwise) · [تعريف المدخل L1508](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1508) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← الميزانيات العمومية ← الميزانية العمومية حسب الشهر | /BalanceSheetMonthWise | [القائمة L1201](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1201) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalanceSheetMonthWise | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BalanceSheetMonthWise/balance-sheet-month-wise.routes.ts#L5) | [BalanceSheetMonthWiseComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BalanceSheetMonthWise/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatement"></a>

### قائمة الدخل · /IncomeStatement

[/IncomeStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatement) · [تعريف المدخل L1515](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1515) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل | /IncomeStatement | [القائمة L1187](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1187) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatement/income-statement.routes.ts#L5) | [IncomeStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatement/components/list/list.component.ts) | — | مفتوح |

<a id="area-vehicleincomestatement"></a>

### قائمة دخل المركبات · /VehicleIncomeStatement

[/VehicleIncomeStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehicleincomestatement) · [تعريف المدخل L1522](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1522) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان دخل المركبة | /VehicleIncomeStatement | [القائمة L1194](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1194) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleIncomeStatement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/VehicleIncomeStatement/vehicle-income-statement.routes.ts#L5) | [VehicleIncomeStatementComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/VehicleIncomeStatement/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomecomparison"></a>

### مقارنة الدخل · /IncomeComparison

[/IncomeComparison](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomecomparison) · [تعريف المدخل L1529](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1529) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← تقرير مقارنة الدخل | /IncomeComparison | [القائمة L1193](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1193) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeComparison | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeComparison/income-comparison.routes.ts#L5) | [IncomeComparisonComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeComparison/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatement2"></a>

### قائمة الدخل البديلة · /IncomeStatement2

[/IncomeStatement2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatement2) · [تعريف المدخل L1536](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1536) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل 2 | /IncomeStatement2 | [القائمة L1188](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1188) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatement2 | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatement2/income-statement2.routes.ts#L5) | [IncomeStatement2Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatement2/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatementytd"></a>

### قائمة الدخل من بداية السنة · /IncomeStatementYtd

[/IncomeStatementYtd](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementytd) · [تعريف المدخل L1543](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1543) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل حتى تاريخه | /IncomeStatementYtd | [القائمة L1189](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1189) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementYtd | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementYtd/income-statement-ytd.routes.ts#L5) | [IncomeStatementYtdComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementYtd/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatementytd2"></a>

### قائمة الدخل البديلة من بداية السنة · /IncomeStatementYtd2

[/IncomeStatementYtd2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementytd2) · [تعريف المدخل L1550](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1550) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل حتى تاريخه 2 | /IncomeStatementYtd2 | [القائمة L1190](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1190) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementYtd2 | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementYtd2/income-statement-ytd2.routes.ts#L5) | [IncomeStatementYtd2Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementYtd2/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatementfy"></a>

### قائمة الدخل للسنة المالية · /IncomeStatementFy

[/IncomeStatementFy](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementfy) · [تعريف المدخل L1557](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1557) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل السنة المالية | /IncomeStatementFy | [القائمة L1191](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1191) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementFy | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementFy/income-statement-fy.routes.ts#L5) | [IncomeStatementFyComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementFy/components/list/list.component.ts) | — | مفتوح |

<a id="area-incomestatementfy2"></a>

### قائمة الدخل البديلة للسنة المالية · /IncomeStatementFy2

[/IncomeStatementFy2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementfy2) · [تعريف المدخل L1564](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1564) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل السنة المالية 2 | /IncomeStatementFy2 | [القائمة L1192](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1192) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementFy2 | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementFy2/income-statement-fy2.routes.ts#L5) | [IncomeStatementFy2Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/IncomeStatementFy2/components/list/list.component.ts) | — | مفتوح |

<a id="area-ledger"></a>

### الأستاذ العام · /Ledger

[/Ledger](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-ledger) · [تعريف المدخل L1571](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1571) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/LEDGER_TRIAL_BALANCE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← دفتر الأستاذ | /Ledger | [القائمة L1179](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1179) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Ledger | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Ledger/ledger.routes.ts#L5) | [LedgerComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Ledger/components/ledger/ledger.component.ts) | — | مفتوح |

<a id="area-department"></a>

### الأقسام · /Department

[/Department](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-department) · [تعريف المدخل L1578](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1578) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الأقسام | /Department | [القائمة L839](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L839) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Department | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Departments/Department/department.routes.ts#L8) | [DepartmentsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Departments/Department/components/list/list.component.ts) | — | مفتوح |

<a id="area-leaveopeningbalance"></a>

### الرصيد الافتتاحي للإجازات · /LeaveOpeningBalance

[/LeaveOpeningBalance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaveopeningbalance) · [تعريف المدخل L1585](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1585) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الرصيد الافتتاحي للإجازات | /LeaveOpeningBalance | [القائمة L844](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L844) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaveOpeningBalance | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Leave%20Opening%20Balance/LeaveOpeningBalance/leave-opening-balance.routes.ts#L7) | [LeaveOpeningBalancesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Leave%20Opening%20Balance/LeaveOpeningBalance/components/list/list.component.ts) | — | مفتوح |

<a id="area-accountlinking"></a>

### ربط حسابات الموارد البشرية · /AccountLinking

[/AccountLinking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountlinking) · [تعريف المدخل L1591](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1591) · [المجال](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_CONTRACT_FREEZE.md) · [الوصول](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← ربط الحسابات | /AccountLinking | [القائمة L845](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L845) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /AccountLinking | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Account%20Linking/LinkAccounts/linkaccounts.routes.ts#L7) | [HrmAccountLinkingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Account%20Linking/LinkAccounts/components/list/list.component.ts) | — | مفتوح |
| /AccountLinking/** | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Account%20Linking/LinkAccounts/linkaccounts.routes.ts#L8) | إلى ./ | — | مفتوح |

<a id="area-setting"></a>

### Setting · /Setting

[/Setting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-setting) · [تعريف المدخل L1598](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1598) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Setting | تحويل | [المسار L1598](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1598) | إلى HrmSetting | — | [تحقق الديمو](PHASE_R_REDIRECTS.md#hosted) |

<a id="area-standalone-hrmsetting"></a>

### الموارد البشرية التفصيلية · /HrmSetting

[/HrmSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrmsetting) · [تعريف المدخل L1603](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1603) · [المجال](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الإعدادات | /HrmSetting | [القائمة L850](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L850) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /HrmSetting | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Settings/HrmSetting/hrmsetting.routes.ts#L5) | [HrmSettingsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Settings/HrmSetting/components/list/list.component.ts) | — | مفتوح |
| /HrmSetting/** | تحويل | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Settings/HrmSetting/hrmsetting.routes.ts#L10) | إلى ./ | — | مفتوح |

<a id="area-staffrole"></a>

### الأدوار الوظيفية · /StaffRole

[/StaffRole](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffrole) · [تعريف المدخل L1610](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1610) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← أدوار الموظفين | /StaffRole | [القائمة L834](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L834) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffRole | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Staff%20Roles/StaffRole/staffrole.routes.ts#L7) | [StaffRolesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Staff%20Roles/StaffRole/components/list/list.component.ts) | — | مفتوح |
| /StaffRole/** | تحويل | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/HRM/Administration/Staff%20Roles/StaffRole/staffrole.routes.ts#L12) | إلى ./ | — | مفتوح |

<a id="area-fiscalyear"></a>

### السنوات المالية · /FiscalYear

[/FiscalYear](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fiscalyear) · [تعريف المدخل L1617](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1617) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/FISCAL_YEAR_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← السنوات المالية | /FiscalYear | [القائمة L1151](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1151) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FiscalYear | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FiscalYears/fiscalYear.routes.ts#L7) | [FiscalYearsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/FiscalYears/components/list/list.component.ts) | — | مفتوح |

<a id="area-monthclose"></a>

### إقفال الشهر · /MonthClose

[/MonthClose](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-monthclose) · [تعريف المدخل L1624](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1624) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/MONTH_CLOSE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إقفال الشهر | /MonthClose | [القائمة L1169](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1169) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MonthClose | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/MonthClose/month-close.routes.ts#L8) | [MonthCloseListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/MonthClose/components/list/list.component.ts) | — | مفتوح |

<a id="area-asset"></a>

### الأصول الثابتة · /asset

[/asset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-asset) · [تعريف المدخل L1631](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1631) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← الأصول | /asset | [القائمة L1217](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1217) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /asset | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/asset.routes.ts#L9) | [AssetsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/components/list/list.component.ts) | — | مفتوح |
| /asset/details/:id | تحويل | [المسار L13](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/asset.routes.ts#L13) | إلى view/:id | — | مفتوح |
| /asset/create | واجهة | [المسار L18](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/asset.routes.ts#L18) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/components/details/details.component.ts) | — | مفتوح |
| /asset/view/:id | واجهة | [المسار L24](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/asset.routes.ts#L24) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/components/details/details.component.ts) | — | مفتوح |
| /asset/edit/:id | واجهة | [المسار L30](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/asset.routes.ts#L30) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/asset/components/details/details.component.ts) | — | مفتوح |

<a id="area-assettype"></a>

### أنواع الأصول · /assetType

[/assetType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-assettype) · [تعريف المدخل L1638](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1638) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/ASSET_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← أنواع الأصول | /assetType | [القائمة L1216](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1216) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /assetType | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/assetType/assettype.routes.ts#L5) | [AssetTypesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/assetType/components/list/list.component.ts) | — | مفتوح |

<a id="area-depreciation"></a>

### تشغيل الإهلاك · /depreciation

[/depreciation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciation) · [تعريف المدخل L1645](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1645) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← الإهلاك | /depreciation | [القائمة L1218](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1218) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciation | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciation/depreciation.routes.ts#L7) | [DepreciationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciation/components/list/list.component.ts) | — | مفتوح |

<a id="area-depreciationsummary"></a>

### ملخص الإهلاك · /depreciationSummary

[/depreciationSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationsummary) · [تعريف المدخل L1652](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1652) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← ملخص الإهلاك | /depreciationSummary | [القائمة L1219](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1219) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationSummary | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationSummary/depreciation-summary.routes.ts#L5) | [DepreciationSummaryComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationSummary/components/list/list.component.ts) | — | مفتوح |

<a id="area-depreciationdetail"></a>

### تفاصيل الإهلاك · /depreciationDetail

[/depreciationDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationdetail) · [تعريف المدخل L1659](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1659) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← تفاصيل الإهلاك | /depreciationDetail | [القائمة L1223](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1223) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationDetail | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationDetail/depreciation-detail.routes.ts#L5) | [DepreciationDetailComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationDetail/components/list/list.component.ts) | — | مفتوح |

<a id="area-depreciationreportfy"></a>

### تقرير الإهلاك للسنة المالية · /depreciationReportFy

[/depreciationReportFy](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationreportfy) · [تعريف المدخل L1666](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1666) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← تقرير الإهلاك للسنة المالية | /depreciationReportFy | [القائمة L1227](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1227) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationReportFy | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationReportFy/depreciation-report-fy.routes.ts#L5) | [DepreciationReportFyComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Assets/depreciationReportFy/components/list/list.component.ts) | — | مفتوح |

<a id="area-reports"></a>

### التقارير · /Reports

[/Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-reports) · [تعريف المدخل L1673](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1673) · [سياق الوحدة](../REPORTS_MENU_ENTRY_TO_CLOSE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← ميزان المراجعة | /Reports/TrialBalance | [القائمة L1178](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1178) |
| التقارير ← المركبات والأسطول ← أرباح وخسائر المركبات | /Reports/VehicleProfitAndLoss | [القائمة L1244](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1244) |
| التقارير ← المركبات والأسطول ← سعر المركبة حسب مجموعة التعريفة | /Reports/VehiclePriceBasedOnTariffGroup | [القائمة L1245](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1245) |
| التقارير ← المركبات والأسطول ← تقرير إيرادات المركبات | /Reports/VehiclesRevenue | [القائمة L1246](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1246) |
| التقارير ← المركبات والأسطول ← أرباح وخسائر المركبات حسب رقم الهيكل | /Reports/VehicleProfitAndLossByChasisNo | [القائمة L1247](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1247) |
| التقارير ← المركبات والأسطول ← تقرير مشتريات المركبات | /Reports/VehiclesPurchase | [القائمة L1248](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1248) |
| التقارير ← المركبات والأسطول ← تقرير حالة المركبات | /Reports/VehicleStatusReport | [القائمة L1249](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1249) |
| التقارير ← المركبات والأسطول ← تقرير حالة المركبات 2 | /Reports/VehicleStatusReport2 | [القائمة L1250](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1250) |
| التقارير ← المركبات والأسطول ← تقرير استخدام المركبات وإيراداتها | /Reports/VehicleUtilizationRevenue | [القائمة L1251](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1251) |
| التقارير ← المركبات والأسطول ← استخدام المركبات التجارية وغير التجارية | /Reports/VehicleUtilizationReport | [القائمة L1252](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1252) |
| التقارير ← المركبات والأسطول ← تقرير الاستخدام التفصيلي للمركبات | /Reports/DetailedVehicleUtilizationReport | [القائمة L1253](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1253) |
| التقارير ← المركبات والأسطول ← تقرير المركبات غير المستخدمة | /Reports/IdleVehicleReport | [القائمة L1254](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1254) |
| التقارير ← المركبات والأسطول ← تقرير تقادم المركبات | /Reports/VehicleAgeingReport | [القائمة L1255](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1255) |
| التقارير ← المركبات والأسطول ← المركبات المستحقة للبيع أو الخروج من الأسطول | /Reports/DueForSaleVehicleReport | [القائمة L1256](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1256) |
| التقارير ← المركبات والأسطول ← المفوتر مقابل المقطوع للمركبة (Vehicle Charged Vs Driven) | /Reports/VehicleChargedVsDriven | [القائمة L1257](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1257) |
| التقارير ← المركبات والأسطول ← تقرير الكيلومترات غير المدرة للإيرادات | /Reports/NonRevenueKmsReport | [القائمة L1258](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1258) |
| التقارير ← المركبات والأسطول ← تقرير استثناءات المسافة | /Reports/MileageExceptionReport | [القائمة L1259](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1259) |
| التقارير ← المركبات والأسطول ← تقرير المركبات الدائمة الجاهزة للانطلاق | /Reports/PermanentVehiclesReadyToGoReport | [القائمة L1260](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1260) |
| التقارير ← الإيجارات والعقود ← تقرير تفاصيل تأجير المركبات | /Reports/VehicleRentalDetails | [القائمة L1268](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1268) |
| التقارير ← الإيجارات والعقود ← Agreements Report | /Reports/AgreementsReport | [القائمة L1269](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1269) |
| التقارير ← الإيجارات والعقود ← CIDReport | /Reports/CIDReport | [القائمة L1270](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1270) |
| التقارير ← الإيجارات والعقود ← المبالغ المستحقة على العقود | /Reports/OutstandingAgreements | [القائمة L1271](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1271) |
| التقارير ← الإيجارات والعقود ← الاتفاقيات المتأخرة | /Reports/OverdueAgreementsReport | [القائمة L1272](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1272) |
| التقارير ← الإيجارات والعقود ← تقرير الفواتير المستحقة للاتفاقيات | /Reports/AgreementOutstandingInvoices | [القائمة L1273](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1273) |
| التقارير ← الإيجارات والعقود ← مركبات الإيجار البديلة أثناء الصيانة | /Reports/RentalServiceReplacementReport | [القائمة L1274](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1274) |
| التقارير ← الإيجارات والعقود ← تقرير مستحقات عقود التأجير في نهاية الشهر | /Reports/MonthEndLeaseAgreementOutstanding | [القائمة L1275](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1275) |
| التقارير ← الإيجارات والعقود ← تقرير سجل استبدال المركبات بفئة أعلى | /Reports/HigherCategoryVehicleReplacementHistoryReport | [القائمة L1276](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1276) |
| التقارير ← المبيعات والإيرادات ← تقرير الأعمال اليومي | /Reports/DailyBusiness | [القائمة L1284](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1284) |
| التقارير ← المبيعات والإيرادات ← تقرير المبيعات | /Reports/Sale | [القائمة L1285](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1285) |
| التقارير ← المبيعات والإيرادات ← تقرير المبيعات حسب الفاتورة | /Reports/SaleReportBaseOnInvoice | [القائمة L1286](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1286) |
| التقارير ← المبيعات والإيرادات ← تقرير فواتير مندوب المبيعات | /Reports/SalesPersonInvoices | [القائمة L1287](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1287) |
| التقارير ← المبيعات والإيرادات ← Salesperson Discount | /Reports/SalespersonDiscount | [القائمة L1288](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1288) |
| التقارير ← المبيعات والإيرادات ← التقرير اليومي | /Reports/DailyReport | [القائمة L1289](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1289) |
| التقارير ← المبيعات والإيرادات ← تقرير الإيرادات اليومية | /Reports/DailyRevenueReport | [القائمة L1290](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1290) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب نوع المركبة | /Reports/RevenueByVehicleType | [القائمة L1291](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1291) |
| التقارير ← المبيعات والإيرادات ← تقرير الإيرادات اليومية لليموزين | /Reports/LimoDailyRevenueReport | [القائمة L1292](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1292) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب بطاقة التعريفة | /Reports/RevenueByTariffCard | [القائمة L1293](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1293) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب الفرع | /Reports/RevenueByBranch | [القائمة L1294](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1294) |
| التقارير ← المبيعات والإيرادات ← تحليل الإيرادات | /Reports/RevenueAnalysis | [القائمة L1295](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1295) |
| التقارير ← المبيعات والإيرادات ← المبيعات الإضافية | /Reports/IncrementalSales | [القائمة L1296](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1296) |
| التقارير ← المبيعات والإيرادات ← تقرير أداء المبيعات | /Reports/SalesPerformance | [القائمة L1297](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1297) |
| التقارير ← المبيعات والإيرادات ← تقرير أداء المبيعات في وقت محدد | /Reports/PointInTimeSalesPerformance | [القائمة L1298](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1298) |
| التقارير ← المبيعات والإيرادات ← تقرير الفوترة الشهرية | /Reports/MonthlyInvoicingReport | [القائمة L1299](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1299) |
| التقارير ← التحصيل والمديونيات ← التحصيل | /Reports/Collection | [القائمة L1307](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1307) |
| التقارير ← التحصيل والمديونيات ← التحصيل والمبالغ المستردة | /Reports/CollectionAndRefunds | [القائمة L1308](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1308) |
| التقارير ← التحصيل والمديونيات ← التحصيل والمبالغ المستردة 2 | /Reports/CollectionAndRefunds2 | [القائمة L1309](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1309) |
| التقارير ← التحصيل والمديونيات ← تقرير التحصيل حسب العميل | /Reports/CustomerWiseCollection | [القائمة L1310](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1310) |
| التقارير ← التحصيل والمديونيات ← تقرير المستحقات المسددة في السنة المالية التالية | /Reports/OutstandingsClearedInNextFy | [القائمة L1311](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1311) |
| التقارير ← التحصيل والمديونيات ← تقرير تسوية المدينين | /Reports/DebitorReconciliation | [القائمة L1312](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1312) |
| التقارير ← المالية والمصروفات ← الأرباح والخسائر | /Reports/ProfitAndLoss | [القائمة L1320](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1320) |
| التقارير ← المالية والمصروفات ← Tax Collection | /Reports/TaxCollection | [القائمة L1321](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1321) |
| التقارير ← المالية والمصروفات ← Tax Return | /Reports/TaxReturn | [القائمة L1322](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1322) |
| التقارير ← المالية والمصروفات ← Amortization Report | /Reports/AmortizationReport | [القائمة L1323](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1323) |
| التقارير ← المالية والمصروفات ← Vehicle Expense | /Reports/VehicleExpense | [القائمة L1324](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1324) |
| التقارير ← المالية والمصروفات ← Vehicle Expense Type | /Reports/VehicleExpenseType | [القائمة L1325](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1325) |
| التقارير ← المالية والمصروفات ← Amortization Fy | /Reports/AmortizationFy | [القائمة L1328](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1328) |
| التقارير ← المالية والمصروفات ← تقرير المصروفات حسب الحساب | /Reports/ExpenseReportByAccount | [القائمة L1329](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1329) |
| التقارير ← الموظفون والسائقون ← تقرير أداء الموظفين | /Reports/StaffPerformanceReport | [القائمة L1351](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1351) |
| التقارير ← الموظفون والسائقون ← الرحلات ذات العمل الإضافي | /Reports/TripsWithOvertimeReport | [القائمة L1352](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1352) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| <a id="r-reports-amortizationfy"></a>/Reports/AmortizationFy | واجهة | [المسار L42](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L42) | [AmortizationFyComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/AmortizationFy/amortization-fy.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-amortizationreport"></a>/Reports/AmortizationReport | واجهة | [المسار L46](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L46) | [AmortizationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/AmortizationReport/amortization-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleageingreport"></a>/Reports/VehicleAgeingReport | واجهة | [المسار L50](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L50) | [VehicleAgeingReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleAgeingReport/vehicle-ageing-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclechargedvsdriven"></a>/Reports/VehicleChargedVsDriven | واجهة | [المسار L51](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L51) | [VehicleChargedVsDrivenComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleChargedVsDriven/vehicle-charged-vs-driven.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-nonrevenuekmsreport"></a>/Reports/NonRevenueKmsReport | واجهة | [المسار L52](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L52) | [NonRevenueKmsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/NonRevenueKmsReport/non-revenue-kms-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-mileageexceptionreport"></a>/Reports/MileageExceptionReport | واجهة | [المسار L53](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L53) | [MileageExceptionReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/MileageExceptionReport/mileage-exception-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-idlevehiclereport"></a>/Reports/IdleVehicleReport | واجهة | [المسار L54](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L54) | [IdleVehicleReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/IdleVehicleReport/idle-vehicle-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-rentalservicereplacementreport"></a>/Reports/RentalServiceReplacementReport | واجهة | [المسار L55](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L55) | [RentalServiceReplacementReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/RentalServiceReplacementReport/rental-service-replacement-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-highercategoryvehiclereplacementhistoryreport"></a>/Reports/HigherCategoryVehicleReplacementHistoryReport | واجهة | [المسار L56](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L56) | [HigherCategoryReplacementReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/HigherCategoryVehicleReplacementHistoryReport/higher-category-replacement-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dueforsalevehiclereport"></a>/Reports/DueForSaleVehicleReport | واجهة | [المسار L61](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L61) | [DueForSaleVehicleReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DueForSaleVehicleReport/due-for-sale-vehicle-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-permanentvehiclesreadytogoreport"></a>/Reports/PermanentVehiclesReadyToGoReport | واجهة | [المسار L62](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L62) | [PermanentVehiclesReadyToGoReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/PermanentVehiclesReadyToGoReport/permanent-vehicles-ready-to-go-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-detailedvehicleutilizationreport"></a>/Reports/DetailedVehicleUtilizationReport | واجهة | [المسار L63](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L63) | [DetailedVehicleUtilizationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DetailedVehicleUtilizationReport/detailed-vehicle-utilization-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleutilizationreport"></a>/Reports/VehicleUtilizationReport | واجهة | [المسار L64](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L64) | [VehicleUtilizationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleUtilizationReport/vehicle-utilization-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclestatusreport2"></a>/Reports/VehicleStatusReport2 | واجهة | [المسار L65](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L65) | [VehicleStatusReport2Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleStatusReport2/vehicle-status-report2.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclestatusreport"></a>/Reports/VehicleStatusReport | واجهة | [المسار L66](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L66) | [VehicleStatusReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleStatusReport/vehicle-status-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebyvehicletype"></a>/Reports/RevenueByVehicleType | واجهة | [المسار L67](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L67) | [RevenueByVehicleTypeComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/RevenueByVehicleType/revenue-by-vehicle-type.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailyrevenuereport"></a>/Reports/DailyRevenueReport | واجهة | [المسار L71](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L71) | [DailyRevenueReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DailyRevenueReport/daily-revenue-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebybranch"></a>/Reports/RevenueByBranch | واجهة | [المسار L72](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L72) | [RevenueByBranchComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/RevenueByBranch/revenue-by-branch.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenueanalysis"></a>/Reports/RevenueAnalysis | واجهة | [المسار L76](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L76) | [RevenueAnalysisComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/RevenueAnalysis/revenue-analysis.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebytariffcard"></a>/Reports/RevenueByTariffCard | واجهة | [المسار L80](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L80) | [RevenueByTariffCardComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/RevenueByTariffCard/revenue-by-tariff-card.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-limodailyrevenuereport"></a>/Reports/LimoDailyRevenueReport | واجهة | [المسار L84](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L84) | [LimoDailyRevenueReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/LimoDailyRevenueReport/limo-daily-revenue-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleutilizationrevenue"></a>/Reports/VehicleUtilizationRevenue | واجهة | [المسار L88](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L88) | [VehicleUtilizationRevenueComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleUtilizationRevenue/vehicle-utilization-revenue.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-agreementoutstandinginvoices"></a>/Reports/AgreementOutstandingInvoices | واجهة | [المسار L89](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L89) | [AgreementOutstandingInvoicesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/AgreementOutstandingInvoices/agreement-outstanding-invoices.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-monthendleaseagreementoutstanding"></a>/Reports/MonthEndLeaseAgreementOutstanding | واجهة | [المسار L90](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L90) | [MonthEndLeaseOutstandingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/MonthEndLeaseOutstanding/month-end-lease-outstanding.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-outstandingagreements"></a>/Reports/OutstandingAgreements | واجهة | [المسار L95](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L95) | [OutstandingAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/OutstandingAgreements/outstanding-agreements.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-staffperformancereport"></a>/Reports/StaffPerformanceReport | واجهة | [المسار L96](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L96) | [StaffPerformanceReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/StaffPerformanceReport/staff-performance-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-tripswithovertimereport"></a>/Reports/TripsWithOvertimeReport | واجهة | [المسار L97](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L97) | [TripsWithOvertimeReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/TripsWithOvertime/trips-with-overtime-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailyreport"></a>/Reports/DailyReport | واجهة | [المسار L98](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L98) | [DailyReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DailyReport/daily-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-agreementsreport"></a>/Reports/AgreementsReport | واجهة | [المسار L99](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L99) | [AgreementsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/AgreementsReport/agreements-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-cidreport"></a>/Reports/CIDReport | واجهة | [المسار L100](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L100) | [CIDReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/CIDReport/cid-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-overdueagreementsreport"></a>/Reports/OverdueAgreementsReport | واجهة | [المسار L101](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L101) | [OverdueAgreementsReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/OverdueAgreementsReport/overdue-agreements-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleexpense"></a>/Reports/VehicleExpense | واجهة | [المسار L102](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L102) | [VehicleExpenseComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleExpense/vehicle-expense.component.ts) | [vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) | مفتوح |
| <a id="r-reports-vehicleexpensetype"></a>/Reports/VehicleExpenseType | واجهة | [المسار L103](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L103) | [VehicleExpenseTypeComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleExpenseType/vehicle-expense-type.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-expensereportbyaccount"></a>/Reports/ExpenseReportByAccount | واجهة | [المسار L104](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L104) | [ExpenseReportByAccountComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/ExpenseReportByAccount/expense-report-by-account.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleprofitandloss"></a>/Reports/VehicleProfitAndLoss | واجهة | [المسار L109](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L109) | [VehicleProfitAndLossComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleProfitAndLoss/components/vehicle-profit-and-loss.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-trialbalance"></a>/Reports/TrialBalance | واجهة | [المسار L110](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L110) | [TrialBalanceListComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/TrailBalance/components/list/list.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclepricebasedontariffgroup"></a>/Reports/VehiclePriceBasedOnTariffGroup | واجهة | [المسار L111](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L111) | [VehiclePriceBasedOnTariffGroupComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehiclePriceBasedOnTariffGroup/components/vehicle-price-based-on-tariff-group.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclesrevenue"></a>/Reports/VehiclesRevenue | واجهة | [المسار L112](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L112) | [VehiclesRevenueComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehiclesRevenue/components/vehicles-revenue.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclerentaldetails"></a>/Reports/VehicleRentalDetails | واجهة | [المسار L113](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L113) | [VehicleRentalDetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleRentalDetails/components/vehicle-rental-details.component.ts) | [emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) | مفتوح |
| <a id="r-reports-vehicleprofitandlossbychasisno"></a>/Reports/VehicleProfitAndLossByChasisNo | واجهة | [المسار L114](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L114) | [VehicleProfitAndLossByChasisNoComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehicleProfitAndLossByChasisNo/components/vehicle-profit-and-loss-by-chasis-no.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-profitandloss"></a>/Reports/ProfitAndLoss | واجهة | [المسار L115](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L115) | [ProfitAndLossComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/ProfitAndLoss/components/profit-and-loss.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collection"></a>/Reports/Collection | واجهة | [المسار L116](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L116) | [CollectionComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/Collection/components/collection.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-monthlyinvoicingreport"></a>/Reports/MonthlyInvoicingReport | واجهة | [المسار L117](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L117) | [MonthlyInvoicingComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/MonthlyInvoicing/monthly-invoicing.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-debitorreconciliation"></a>/Reports/DebitorReconciliation | واجهة | [المسار L121](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L121) | [DebitorReconciliationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DebitorReconciliation/debitor-reconciliation.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-outstandingsclearedinnextfy"></a>/Reports/OutstandingsClearedInNextFy | واجهة | [المسار L125](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L125) | [OutstandingsClearedComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/OutstandingsCleared/outstandings-cleared.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collectionandrefunds"></a>/Reports/CollectionAndRefunds | واجهة | [المسار L129](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L129) | [CollectionAndRefundsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/CollectionAndRefunds/components/collection-and-refunds.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collectionandrefunds2"></a>/Reports/CollectionAndRefunds2 | واجهة | [المسار L130](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L130) | [CollectionAndRefunds2Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/CollectionAndRefunds2/components/collection-and-refunds2.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-customerwisecollection"></a>/Reports/CustomerWiseCollection | واجهة | [المسار L131](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L131) | [CustomerWiseCollectionComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/CustomerWiseCollection/components/customer-wise-collection.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailybusiness"></a>/Reports/DailyBusiness | واجهة | [المسار L132](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L132) | [DaiyBusinessComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/DailyBusiness/components/daily-business.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-sale"></a>/Reports/Sale | واجهة | [المسار L133](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L133) | [SaleReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/SaleReport/components/sale-report.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salereportbaseoninvoice"></a>/Reports/SaleReportBaseOnInvoice | واجهة | [المسار L134](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L134) | [SaleReportBaseOnInvoiceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/SaleReportBaseOnInvoice/components/sale-report-base-on-invoice.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salespersoninvoices"></a>/Reports/SalesPersonInvoices | واجهة | [المسار L135](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L135) | [SalesPersonInvoiceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/SalesPersonInvoices/components/sales-person-invoices.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclespurchase"></a>/Reports/VehiclesPurchase | واجهة | [المسار L136](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L136) | [VehiclePurchaseComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/VehiclePurchase/components/vehicle-purchase.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salespersondiscount"></a>/Reports/SalespersonDiscount | واجهة | [المسار L137](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L137) | [SalespersonDiscountComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/SalespersonDiscount/salesperson-discount.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-incrementalsales"></a>/Reports/IncrementalSales | واجهة | [المسار L138](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L138) | [IncrementalSalesComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/IncrementalSales/incremental-sales.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salesperformance"></a>/Reports/SalesPerformance | واجهة | [المسار L142](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L142) | [SalesPerformanceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/SalesPerformance/sales-performance.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-pointintimesalesperformance"></a>/Reports/PointInTimeSalesPerformance | واجهة | [المسار L146](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L146) | [PointInTimeSalesPerformanceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/PointInTimeSalesPerformance/point-in-time-sales-performance.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection-creditnotes"></a>/Reports/TaxCollection/CreditNotes | واجهة | [المسار L151](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L151) | [TaxCollectionComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/TaxCollection/tax-collection.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection-debitnotes"></a>/Reports/TaxCollection/DebitNotes | واجهة | [المسار L152](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L152) | [TaxCollectionComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/TaxCollection/tax-collection.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection"></a>/Reports/TaxCollection | واجهة | [المسار L153](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L153) | [TaxCollectionComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/TaxCollection/tax-collection.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxreturn"></a>/Reports/TaxReturn | واجهة | [المسار L154](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/reports.routes.ts#L154) | [TaxReturnComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Reports/TaxReturn/tax-return.component.ts) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |

<a id="area-openingbalances"></a>

### الأرصدة الافتتاحية · /openingBalances

[/openingBalances](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-openingbalances) · [تعريف المدخل L1680](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1680) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/OPENING_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← الأرصدة الافتتاحية | /openingBalances | [القائمة L1164](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1164) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /openingBalances | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/openingBalances/openingBalances.routes.ts#L8) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/openingBalances/components/details/details.component.ts) | — | مفتوح |

<a id="area-designations"></a>

### المسميات الوظيفية · /Designations

[/Designations](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-designations) · [تعريف المدخل L1687](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1687) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← التسميات | /Designations | [القائمة L144](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L144) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Designations | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/designations/designation.routes.ts#L6) | [DesignationsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/designations/list/list.component.ts) | — | مفتوح |
| /Designations/** | تحويل | [المسار L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/designations/designation.routes.ts#L11) | إلى ./ | — | مفتوح |

<a id="area-audittrail"></a>

### سجل التدقيق · /auditTrail

[/auditTrail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-audittrail) · [تعريف المدخل L1694](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1694) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجل التدقيق | /auditTrail | [القائمة L1469](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1469) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /auditTrail | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/auditTrail/audittrail.routes.ts#L5) | [AuditTrailComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/auditTrail/list/list.component.ts) | — | مفتوح |

<a id="area-closedleaseagreements"></a>

### closed Lease Agreements · /closedLeaseAgreements

[/closedLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-closedleaseagreements) · [تعريف المدخل L1701](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1701) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /closedLeaseAgreements | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts#L8) | [LeaseAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/list/list.component.ts) | — | مفتوح |
| /closedLeaseAgreements/view/:id | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts#L9) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts) | — | مفتوح |
| /closedLeaseAgreements/details/:id | واجهة | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts#L10) | [DetailsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts) | — | مفتوح |

<a id="area-messagelogs"></a>

### سجلات الرسائل · /messageLogs

[/messageLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-messagelogs) · [تعريف المدخل L1708](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1708) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجلات الرسائل | /messageLogs | [القائمة L1470](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1470) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /messageLogs | واجهة | [المسار L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/messageLogs/messageLogs.routes.ts#L6) | [MessageLogsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/messageLogs/list/list.component.ts) | — | مفتوح |

<a id="area-datareset"></a>

### مسح البيانات · /DataReset

[/DataReset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-datareset) · [تعريف المدخل L1715](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1715) · [الدليل](../COMPANY_DATA_RESET_MAINTENANCE_EVOLUTION_PLAN.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← مسح البيانات | /DataReset | [القائمة L1455](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1455) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataReset | واجهة | [المسار L1715](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1715) | [DataResetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/DataReset/data-reset.component.ts) | — | مفتوح |

<a id="area-errorlogs"></a>

### سجلات الأخطاء · /errorLogs

[/errorLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-errorlogs) · [تعريف المدخل L1723](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1723) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجلات الأخطاء | /errorLogs | [القائمة L1471](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1471) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /errorLogs | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts#L5) | [ErrorLogsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ErrorLogs/list/list.component.ts) | — | مفتوح |
| /errorLogs/details/:id | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts#L7) | [ErrorLogsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ErrorLogs/list/list.component.ts) | — | مفتوح |
| /errorLogs/create | تحويل | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts#L8) | إلى ./ | — | مفتوح |

<a id="area-staffalerts"></a>

### التنبيهات · /staffAlerts

[/staffAlerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffalerts) · [تعريف المدخل L1730](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1730) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← التنبيهات | /staffAlerts | [القائمة L150](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L150) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /staffAlerts | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/alerts/alerts.routes.ts#L5) | [AlertsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Staff/alerts/components/alerts/list.component.ts) | — | مفتوح |

<a id="area-bankreconciliation"></a>

### التسوية البنكية · /BankReconciliation

[/BankReconciliation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bankreconciliation) · [تعريف المدخل L1737](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1737) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_RECONCILIATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← التسوية البنكية | /BankReconciliation | [القائمة L1090](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1090) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BankReconciliation | واجهة | [المسار L9](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Bank%20Reconciliation/BankReconciliation.routes.ts#L9) | [BankReconciliationcomponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/Bank%20Reconciliation/components/list/list.component.ts) | — | مفتوح |

<a id="area-reconciliationreport"></a>

### تقرير التسويات البنكية · /reconciliationReport

[/reconciliationReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-reconciliationreport) · [تعريف المدخل L1744](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1744) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_RECONCILIATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← تقرير التسوية | /reconciliationReport | [القائمة L1096](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1096) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /reconciliationReport | واجهة | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ReconciliationReport/ReconciliationReport.routes.ts#L8) | [ReconciliationReportComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Banking/ReconciliationReport/components/reconciliation-report/list.component.ts) | — | مفتوح |

<a id="area-budget"></a>

### الموازنة · /Budget

[/Budget](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-budget) · [تعريف المدخل L1751](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1751) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/BUDGET_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← الميزانية | /Budget | [القائمة L1168](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1168) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Budget | واجهة | [المسار L7](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Budget/budget.routes.ts#L7) | [BudgetComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/Budget/components/budget/budget.component.ts) | — | مفتوح |

<a id="area-budgetvariance"></a>

### انحراف الموازنة · /BudgetVariance

[/BudgetVariance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-budgetvariance) · [تعريف المدخل L1758](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1758) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← تباين الميزانية | /BudgetVariance | [القائمة L1181](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1181) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BudgetVariance | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BudgetVariance/budget-variance.routes.ts#L5) | [BudgetVarianceComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Accounts/BudgetVariance/components/budget-variance/budget-variance.component.ts) | — | مفتوح |

<a id="area-supportrequest"></a>

### طلبات الدعم · /SupportRequest

[/SupportRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supportrequest) · [تعريف المدخل L1765](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1765) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الدعم الفني ← طلبات الدعم | /SupportRequest | [القائمة L1539](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1539) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupportRequest | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Support/SupportRequest/supportrequest.routes.ts#L5) | [SupportRequestsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Support/SupportRequest/components/list/list.component.ts) | — | مفتوح |

<a id="area-supportslaagreement"></a>

### اتفاقيات مستوى خدمة الدعم · /SupportSlaAgreement

[/SupportSlaAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supportslaagreement) · [تعريف المدخل L1772](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/pages/routing.ts#L1772) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الدعم الفني ← اتفاقيات مستوى خدمة الدعم | /SupportSlaAgreement | [القائمة L1543](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts#L1543) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupportSlaAgreement | واجهة | [المسار L5](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Support/SupportSlaAgreement/support-sla-agreement.routes.ts#L5) | [SupportSlaAgreementsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/Support/SupportSlaAgreement/components/list/list.component.ts) | — | مفتوح |

<a id="area-auth"></a>

### الدخول والتسجيل · /auth

[/auth](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-auth) · [تعريف المدخل L6](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/app.routes.ts#L6) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /auth | مكوّن أب | [المسار L10](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L10) | [AuthComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth.component.ts) | — | مفتوح |
| /auth | تحويل | [المسار L14](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L14) | إلى login | — | مفتوح |
| /auth/login | واجهة | [المسار L19](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L19) | [LoginComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/components/login/login.component.ts) | — | مفتوح |
| /auth/registration | واجهة | [المسار L24](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L24) | [RegistrationComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/components/registration/registration.component.ts) | — | مفتوح |
| /auth/forgot-password | واجهة | [المسار L28](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L28) | [ForgotPasswordComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/components/forgot-password/forgot-password.component.ts) | — | مفتوح |
| /auth/logout | واجهة | [المسار L32](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L32) | [LogoutComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/components/logout/logout.component.ts) | — | مفتوح |
| /auth | تحويل | [المسار L36](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L36) | إلى login | — | مفتوح |
| /auth/** | تحويل | [المسار L37](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/auth/auth-routing.module.ts#L37) | إلى login | — | مفتوح |

<a id="area-error"></a>

### صفحات الخطأ · /error

[/error](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-error) · [تعريف المدخل L11](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/app.routes.ts#L11) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /error | مكوّن أب | [المسار L8](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors-routing.module.ts#L8) | [ErrorsComponent](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors.component.ts) | — | مفتوح |
| /error/404 | واجهة | [المسار L12](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors-routing.module.ts#L12) | [Error404Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/error404/error404.component.ts) | — | مفتوح |
| /error/500 | واجهة | [المسار L16](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors-routing.module.ts#L16) | [Error500Component](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/error500/error500.component.ts) | — | مفتوح |
| /error | تحويل | [المسار L20](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors-routing.module.ts#L20) | إلى 404 | — | مفتوح |
| /error/** | تحويل | [المسار L21](https://github.com/hhelwany/SiGmaAngularFrontEnd/blob/e49c832c081e09b9c620f729b67185b1c44f521c/src/app/modules/errors/errors-routing.module.ts#L21) | إلى 404 | — | مفتوح |

<a id="platform"></a>

## بوابة المنصة ومناظر MVC

[Portal ledger](PLATFORM_QA_MATRIX.md#portal) · [Temporary MVC retirement inventory](PLATFORM_QA_MATRIX.md#mvc). PORT links select the status row. MVC links retain historical dependencies. Both admin entries require separate evidence.

تُراجع في مسار منفصل مع [حالة المنصة](../SUBSCRIPTION_PLATFORM_CURRENT_STATE.md) و[انتقال الشركة إلى نظام التشغيل](../SUBSCRIPTION_ONBOARDING_ERP_HANDOFF_CONTRACT_FREEZE.md). تحقق من أثر حالة الشركة وخطتها في الدخول والوحدات. لا تخلط فاتورة اشتراك المنصة بفاتورة مستأجر سيارة. اسم منظر MVC لا يثبت رابطًا عامًا متاحًا.

| المسار في البوابة | التعريف | المكوّن أو التحويل | QA |
| --- | --- | --- | --- |
| <a id="reg-port-01"></a>/ | [المصدر L5](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/app.routes.ts#L5) | [LandingComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/pages/landing/landing.component.ts) | [PORT-01](PLATFORM_QA_MATRIX.md#port-01) |
| <a id="reg-port-02"></a>/admin/login | [المصدر L6](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/app.routes.ts#L6) | [LoginComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/auth/components/login/login.component.ts) | [PORT-02](PLATFORM_QA_MATRIX.md#port-02) |
| <a id="reg-port-03"></a>/admin | [المصدر L7](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/app.routes.ts#L7) | [LayoutComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/layout/layout.component.ts) | [PORT-03](PLATFORM_QA_MATRIX.md#port-03) |
| <a id="reg-port-04"></a>/admin | [المصدر L9](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L9) | [RegistrationHomeComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/home/registration-home.component.ts) | [PORT-04](PLATFORM_QA_MATRIX.md#port-04) |
| <a id="reg-port-05"></a>/admin/overview | [المصدر L10](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L10) | [OperationsOverviewComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Operations/components/overview/operations-overview.component.ts) | [PORT-05](PLATFORM_QA_MATRIX.md#port-05) |
| <a id="reg-port-06"></a>/admin/tenants | [المصدر L11](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L11) | [TenantDirectoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts) | [PORT-06](PLATFORM_QA_MATRIX.md#port-06) |
| <a id="reg-port-07"></a>/admin/trial-requests | [المصدر L12](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L12) | [TenantDirectoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts) | [PORT-07](PLATFORM_QA_MATRIX.md#port-07) |
| <a id="reg-port-08"></a>/admin/archived-companies | [المصدر L13](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L13) | [TenantDirectoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts) | [PORT-08](PLATFORM_QA_MATRIX.md#port-08) |
| <a id="reg-port-09"></a>/admin/tenants/new | [المصدر L14](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L14) | [RegistrationCreatePageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts) | [PORT-09](PLATFORM_QA_MATRIX.md#port-09) |
| <a id="reg-port-10"></a>/admin/tenants/:tenantId/complete-request | [المصدر L15](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L15) | [RegistrationCreatePageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts) | [PORT-10](PLATFORM_QA_MATRIX.md#port-10) |
| <a id="reg-port-11"></a>/admin/tenants/:tenantId | [المصدر L16](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L16) | [CompanyDetailsComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/company-details/company-details.component.ts) | [PORT-11](PLATFORM_QA_MATRIX.md#port-11) |
| <a id="reg-port-12"></a>/admin/tenant-registrations | [المصدر L17](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L17) | [RegistrationQueueComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/queue/registration-queue.component.ts) | [PORT-12](PLATFORM_QA_MATRIX.md#port-12) |
| <a id="reg-port-13"></a>/admin/tenant-registrations/:registrationId/resume | [المصدر L18](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L18) | [RegistrationCreatePageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts) | [PORT-13](PLATFORM_QA_MATRIX.md#port-13) |
| <a id="reg-port-14"></a>/admin/tenant-registrations/:registrationId | [المصدر L19](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L19) | [RegistrationDetailsComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/details/registration-details.component.ts) | [PORT-14](PLATFORM_QA_MATRIX.md#port-14) |
| <a id="reg-port-15"></a>/admin/quotes | [المصدر L7](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts#L7) | [QuoteListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Quotes/components/list/quote-list.component.ts) | [PORT-15](PLATFORM_QA_MATRIX.md#port-15) |
| <a id="reg-port-16"></a>/admin/quotes/:quoteId/onboard | [المصدر L8](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts#L8) | [RegistrationCreatePageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts) | [PORT-16](PLATFORM_QA_MATRIX.md#port-16) |
| <a id="reg-port-17"></a>/admin/quotes/:quoteId | [المصدر L9](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts#L9) | [QuoteDetailsComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Quotes/components/details/quote-details.component.ts) | [PORT-17](PLATFORM_QA_MATRIX.md#port-17) |
| <a id="reg-port-18"></a>/admin/catalogue | [المصدر L4](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts#L4) | [CatalogueListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/components/list/catalogue-list.component.ts) | [PORT-18](PLATFORM_QA_MATRIX.md#port-18) |
| <a id="reg-port-19"></a>/admin/catalogue/:productId/plans/new | [المصدر L5](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts#L5) | [PlanBuilderPageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/components/plan-builder/plan-builder-page.component.ts) | [PORT-19](PLATFORM_QA_MATRIX.md#port-19) |
| <a id="reg-port-20"></a>/admin/catalogue/:productId/plans/:planId/edit | [المصدر L6](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts#L6) | [PlanBuilderPageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/components/plan-builder/plan-builder-page.component.ts) | [PORT-20](PLATFORM_QA_MATRIX.md#port-20) |
| <a id="reg-port-21"></a>/admin/catalogue/:productId | [المصدر L7](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts#L7) | [CatalogueDetailsPageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Catalogue/components/details/catalogue-details-page.component.ts) | [PORT-21](PLATFORM_QA_MATRIX.md#port-21) |
| <a id="reg-port-22"></a>/admin/subscriptions | [المصدر L4](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Subscriptions/subscription-operations.routes.ts#L4) | [SubscriptionListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Subscriptions/components/operator-list/subscription-list.component.ts) | [PORT-22](PLATFORM_QA_MATRIX.md#port-22) |
| <a id="reg-port-23"></a>/admin/subscriptions/:subscriptionId | [المصدر L5](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Subscriptions/subscription-operations.routes.ts#L5) | [SubscriptionDetailsPageComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Subscriptions/components/operator-details/subscription-details-page.component.ts) | [PORT-23](PLATFORM_QA_MATRIX.md#port-23) |
| <a id="reg-port-24"></a>/admin/finance | [المصدر L4](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts#L4) | invoices | [PORT-24](PLATFORM_QA_MATRIX.md#port-24) |
| <a id="reg-port-25"></a>/admin/finance/invoices | [المصدر L5](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts#L5) | [InvoiceListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/components/list/invoice-list.component.ts) | [PORT-25](PLATFORM_QA_MATRIX.md#port-25) |
| <a id="reg-port-26"></a>/admin/finance/invoices/:invoiceId | [المصدر L6](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts#L6) | [InvoiceDetailsComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/components/details/invoice-details.component.ts) | [PORT-26](PLATFORM_QA_MATRIX.md#port-26) |
| <a id="reg-port-27"></a>/admin/finance/payments | [المصدر L7](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts#L7) | [FinanceRegisterComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/components/register/finance-register.component.ts) | [PORT-27](PLATFORM_QA_MATRIX.md#port-27) |
| <a id="reg-port-28"></a>/admin/finance/refunds | [المصدر L8](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts#L8) | [FinanceRegisterComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Finance/components/register/finance-register.component.ts) | [PORT-28](PLATFORM_QA_MATRIX.md#port-28) |
| <a id="reg-port-29"></a>/admin/audit | [المصدر L24](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L24) | [AuditListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Audit/components/list/audit-list.component.ts) | [PORT-29](PLATFORM_QA_MATRIX.md#port-29) |
| <a id="reg-port-30"></a>/admin/add-ons | [المصدر L25](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L25) | [InventoryListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts) | [PORT-30](PLATFORM_QA_MATRIX.md#port-30) |
| <a id="reg-port-31"></a>/admin/coupons | [المصدر L26](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L26) | [InventoryListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts) | [PORT-31](PLATFORM_QA_MATRIX.md#port-31) |
| <a id="reg-port-32"></a>/admin/company-domains | [المصدر L27](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L27) | [InventoryListComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts) | [PORT-32](PLATFORM_QA_MATRIX.md#port-32) |
| <a id="reg-port-33"></a>/admin/usage-history | [المصدر L28](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L28) | [UsageHistoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts) | [PORT-33](PLATFORM_QA_MATRIX.md#port-33) |
| <a id="reg-port-34"></a>/admin/usage-snapshots | [المصدر L29](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L29) | [UsageHistoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts) | [PORT-34](PLATFORM_QA_MATRIX.md#port-34) |
| <a id="reg-port-35"></a>/admin/usage-violations | [المصدر L30](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L30) | [UsageHistoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts) | [PORT-35](PLATFORM_QA_MATRIX.md#port-35) |
| <a id="reg-port-36"></a>/admin/provisioning-steps | [المصدر L31](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L31) | [UsageHistoryComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts) | [PORT-36](PLATFORM_QA_MATRIX.md#port-36) |
| <a id="reg-port-37"></a>/admin/guide | [المصدر L32](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts#L32) | [RegistrationGuideComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/UserGuide/registration-guide.component.ts) | [PORT-37](PLATFORM_QA_MATRIX.md#port-37) |
| <a id="reg-port-38"></a>/** | [المصدر L14](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/app.routes.ts#L14) | [NotFoundComponent](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGmaCustomerPortal/src/app/modules/errors/not-found.component.ts) | [PORT-38](PLATFORM_QA_MATRIX.md#port-38) |

| منظر MVC مؤقت | الدليل | مرجع قبل الإزالة |
| --- | --- | --- |
| <a id="reg-mvc-01"></a>Account/Login | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Account/Login.cshtml) | [MVC-01](PLATFORM_QA_MATRIX.md#mvc-01) |
| <a id="reg-mvc-02"></a>Admin/Form | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Admin/Form.cshtml) | [MVC-02](PLATFORM_QA_MATRIX.md#mvc-02) |
| <a id="reg-mvc-03"></a>Admin/Index | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Admin/Index.cshtml) | [MVC-03](PLATFORM_QA_MATRIX.md#mvc-03) |
| <a id="reg-mvc-04"></a>Admin/Resource | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Admin/Resource.cshtml) | [MVC-04](PLATFORM_QA_MATRIX.md#mvc-04) |
| <a id="reg-mvc-05"></a>Home/Index | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Home/Index.cshtml) | [MVC-05](PLATFORM_QA_MATRIX.md#mvc-05) |
| <a id="reg-mvc-06"></a>Home/Privacy | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Home/Privacy.cshtml) | [MVC-06](PLATFORM_QA_MATRIX.md#mvc-06) |
| <a id="reg-mvc-07"></a>Shared/Error | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/Shared/Error.cshtml) | [MVC-07](PLATFORM_QA_MATRIX.md#mvc-07) |
| <a id="reg-mvc-08"></a>TenantRegistration/Create | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/TenantRegistration/Create.cshtml) | [MVC-08](PLATFORM_QA_MATRIX.md#mvc-08) |
| <a id="reg-mvc-09"></a>TenantRegistration/Guide | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/TenantRegistration/Guide.cshtml) | [MVC-09](PLATFORM_QA_MATRIX.md#mvc-09) |
| <a id="reg-mvc-10"></a>TenantRegistration/Result | [المصدر](https://github.com/hhelwany/SiGma/blob/75fd812295ad4df990a5d6532f6268551969661f/SiGma.CustomerMVC/Views/TenantRegistration/Result.cshtml) | [MVC-10](PLATFORM_QA_MATRIX.md#mvc-10) |
