# فهرس الشاشات ومسارات الوصول

| البند | القيمة |
|---|---|
| Status | Draft |
| Owner verification pending | yes |
| تاريخ لقطة المصدر | 14 ديسمبر 2026 |

[الخطة](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [الشاشات](SYSTEM_SCREEN_REVIEW_TRACKER.md) · [المسارات](ROUTE_AND_MENU_INVENTORY.md) · [الإعدادات](SETTINGS_MASTER_MATRIX.md) · [الحقول](SETTINGS_FIELD_INVENTORY.md) · [الأثر بين الشاشات](CROSS_SCREEN_IMPACT_REGISTER.md) · [القرارات](BUSINESS_RULES_DECISION_REGISTER.md) · [الاختبارات](END_TO_END_TEST_SCENARIOS.md)

يتضمن 692 تسجيلًا في Angular موزعة على 610 تسجيلًا بمكوّن و82 تحويلًا. عدد ملفات المكوّنات المميزة 404. مكوّنات الآباء مدرجة عند امتلاكها واجهة، لذا لا يُستخدم هذا الرقم لعد شاشات الأعمال. يشمل الحصر صفّي التحويل العامين في pages/routing.ts ويستبعد غلاف العرض الخارجي وتكرار التحويل العام في app.routes.ts. [جذور التطبيق](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/app.routes.ts>) و[الغلاف](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/layout.module.ts>).

### مقارنة القائمة والسجل

- طوبق 333 رابطًا في [القائمة](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts>) مع 329 وجهة مميزة، بما فيها 33 وجهة تقابل النمط /UserGuide/:sectionId. تكررت روابط /Bill و/HRM/Reports/DriverTimeSheet و/DataEntryCorrection. افحص السياق والفلاتر لكل مدخل.
- لا يظهر رابط مباشر أو فرعي في القائمة الثابتة لـ 30 جذرًا. شمل ذلك النوافذ التي تصل إليها من مستند آخر والتحويلات والمداخل التقنية. تظل صلاحيات الظهور والتنقل الفعلي نقاط اختبار. لا يعد غياب الرابط سببًا للحذف.
- الصفوف النشطة في جرد الوصول السابق وعددها 256 تطابقت مع جذور التطبيق بعد استبعاد الصفوف المعتزلة. يحتاج /ApprovalDocuments و/DataReset إلى ربط بجرد الوصول. الأخير يخضع لسياسة مسؤول الشركة وفق [تفاصيل المسح](DATA_RESET_COVERAGE.md) ولا يضاف تلقائيًا إلى منح الأدوار. لا يُجرى مسح بيانات عند المراجعة. مدخلا الدخول والأخطاء خارج المقارنة.
- [بوابة المنصة وشاشات MVC](#platform) مسجلتان على حدة. لا تتضمن هذه الأرقام النوافذ غير الموجّهة داخل كل مكوّن. تُحصر أثناء مراجعة الإجراء المالك.

| المدخل | المصدر | النوع | QA |
| --- | --- | --- | --- |
| / | [routing L1779](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1779>) | تحويل إلى /dashboard | مفتوح |
| /** | [routing L1780](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1780>) | تحويل إلى error/404 | مفتوح |

<a id="area-access"></a>

### حالة الوصول · /access

[/access](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-access) · [تعريف المدخل L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:5>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /access | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:5>) | [AccessStatusComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/shared/components/access-status/access-status.component.ts>) | — | مفتوح |

<a id="area-monthlyposting"></a>

### الترحيل الشهري · /MonthlyPosting

[/MonthlyPosting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-monthlyposting) · [تعريف المدخل L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:11>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/MONTHLY_POSTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المخصصات ← الترحيل الشهري | /MonthlyPosting | [القائمة L1013](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1013>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MonthlyPosting | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/MonthlyPosting/monthly-posting.routes.ts:5>) | [MonthlyPostingWorkspaceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/MonthlyPosting/components/workspace/monthly-posting-workspace.component.ts>) | — | مفتوح |

<a id="area-accruals"></a>

### استحقاق الإيراد · /Accruals

[/Accruals](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accruals) · [تعريف المدخل L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:16>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/ACCRUALS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المستحقات | /Accruals | [القائمة L1021](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1021>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Accruals | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Accruals/accruals.routes.ts:5>) | [AccrualsWorkspaceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Accruals/components/workspace/accruals-workspace.component.ts>) | — | مفتوح |

<a id="area-amortization"></a>

### الإطفاء · /Amortization

[/Amortization](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-amortization) · [تعريف المدخل L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:21>) · [الدليل](../AMORTIZATION_CURRENT_STATE.md) · [الوصول](../Authorization/AMORTIZATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← الإطفاء ← Amortization | /Amortization | [القائمة L991](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:991>) |
| السندات ← القيود والتسويات ← الإطفاء ← plans | /Amortization/plans | [القائمة L992](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:992>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Amortization/plans | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts:6>) | [AmortizationPlanListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan-list.component.ts>) | — | مفتوح |
| /Amortization/plans/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts:7>) | [AmortizationPlanEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts>) | — | مفتوح |
| /Amortization/plans/view/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts:8>) | [AmortizationPlanEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts>) | — | مفتوح |
| /Amortization/plans/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan.routes.ts:9>) | [AmortizationPlanEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/plans/amortization-plan-editor.component.ts>) | — | مفتوح |
| /Amortization | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/amortization.routes.ts:6>) | [AmortizationWorkspaceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Amortization/components/workspace/amortization-workspace.component.ts>) | — | مفتوح |

<a id="area-userguide"></a>

### دليل المستخدم · /UserGuide

[/UserGuide](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-userguide) · [تعريف المدخل L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:26>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← دليل العملاء | /UserGuide/customers | [القائمة L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:64>) |
| الموردين ← دليل الموردين | /UserGuide/suppliers | [القائمة L101](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:101>) |
| الموظفون ← دليل الموظفين | /UserGuide/staff | [القائمة L156](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:156>) |
| المبيعات ← دليل المبيعات | /UserGuide/sales | [القائمة L193](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:193>) |
| الأسطول ← دليل الأسطول | /UserGuide/fleet | [القائمة L308](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:308>) |
| التأجير ← دليل التأجير | /UserGuide/rental | [القائمة L369](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:369>) |
| التأجير طويل المدى ← دليل التأجير طويل الأجل | /UserGuide/lease | [القائمة L436](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:436>) |
| تأجير المعدات ← دليل تأجير المعدات | /UserGuide/equipment-rental | [القائمة L462](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:462>) |
| النقل ← دليل النقل | /UserGuide/transportation | [القائمة L487](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:487>) |
| الحركات ← دليل الاستخدام | /UserGuide/movements | [القائمة L518](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:518>) |
| الورشة ← دليل الورشة | /UserGuide/workshop | [القائمة L576](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:576>) |
| المخزون ← دليل المخزون | /UserGuide/stock | [القائمة L686](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:686>) |
| الليموزين ← دليل الليموزين | /UserGuide/limousine | [القائمة L731](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:731>) |
| الموارد البشرية ← دليل الموارد البشرية | /UserGuide/hrm | [القائمة L853](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:853>) |
| السندات ← الفواتير والإشعارات ← دليل المستخدم | /UserGuide/vouchers-invoices | [القائمة L888](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:888>) |
| السندات ← المشتريات والموردون ← دليل المستخدم | /UserGuide/vouchers-purchasing | [القائمة L932](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:932>) |
| السندات ← القبض والدفع ← دليل المستخدم | /UserGuide/vouchers-cash | [القائمة L962](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:962>) |
| السندات ← القيود والتسويات ← دليل المستخدم | /UserGuide/vouchers-journals | [القائمة L1027](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1027>) |
| السندات ← الرسوم والمخالفات ← دليل المستخدم | /UserGuide/vouchers-fees | [القائمة L1057](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1057>) |
| الخدمات المصرفية ← دليل الاستخدام | /UserGuide/banking | [القائمة L1071](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1071>) |
| الحسابات ← إعدادات الحسابات ← دليل الإعدادات المالية | /UserGuide/admin-finance | [القائمة L1160](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1160>) |
| الحسابات ← دليل الاستخدام | /UserGuide/accounts | [القائمة L1207](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1207>) |
| الأصول ← دليل الاستخدام | /UserGuide/assets | [القائمة L1215](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1215>) |
| التقارير ← دليل الاستخدام | /UserGuide/reports | [القائمة L1356](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1356>) |
| الإدارة ← الشركة والبيانات الأساسية ← دليل الاستخدام | /UserGuide/admin-company | [القائمة L1373](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1373>) |
| الإدارة ← العملاء والتواصل ← دليل الاستخدام | /UserGuide/admin-customers | [القائمة L1403](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1403>) |
| الإدارة ← التشغيل والقوائم المساعدة ← دليل الاستخدام | /UserGuide/admin-operations | [القائمة L1437](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1437>) |
| الإدارة ← المستخدمون والنظام ← دليل الاستخدام | /UserGuide/admin-system | [القائمة L1456](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1456>) |
| الإدارة ← المراقبة والسجلات ← دليل الاستخدام | /UserGuide/admin-monitoring | [القائمة L1472](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1472>) |
| الإدارة ← استيراد البيانات ← دليل الاستخدام | /UserGuide/admin-import | [القائمة L1524](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1524>) |
| الدعم الفني ← دليل الاستخدام | /UserGuide/support | [القائمة L1547](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1547>) |
| تصحيحات إدخال البيانات ← دليل الاستخدام | /UserGuide/data-entry-corrections | [القائمة L1563](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1563>) |
| الفوترة ← دليل الفوترة | /UserGuide/billing | [القائمة L1572](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1572>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /UserGuide | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/UserGuide/user-guide.routes.ts:5>) | [GuideReaderComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/UserGuide/components/reader/guide-reader.component.ts>) | — | مفتوح |
| /UserGuide/:sectionId | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/UserGuide/user-guide.routes.ts:6>) | [GuideReaderComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/UserGuide/components/reader/guide-reader.component.ts>) | — | مفتوح |

<a id="area-dashboard"></a>

### لوحة المتابعة · /dashboard

[/dashboard](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dashboard) · [تعريف المدخل L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:31>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| لوحة القيادة | /dashboard | [القائمة L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:4>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /dashboard | واجهة | [المسار L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:31>) | [DashboardComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/dashboard/dashboard.component.ts>) | — | مفتوح |

<a id="area-accountsetting"></a>

### تصنيف الحسابات · /AccountSetting

[/AccountSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountsetting) · [تعريف المدخل L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:36>) · [المجال](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md) · [الوصول](../Authorization/ACCOUNT_SETTING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Account Setting | /AccountSetting | [القائمة L1155](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1155>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /AccountSetting | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/account-setting.routes.ts:7>) | [AccountSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/AccountSetting/components/list/list.component.ts>) | — | مفتوح |

<a id="area-provision"></a>

### المخصصات · /Provision

[/Provision](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-provision) · [تعريف المدخل L41](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:41>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← المخصصات ← المخصصات | /Provision | [القائمة L1001](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1001>) |
| السندات ← القيود والتسويات ← المخصصات ← create | /Provision/create | [القائمة L1007](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1007>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Provision | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts:9>) | [ProvisionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/components/list/list.component.ts>) | — | مفتوح |
| /Provision/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts:10>) | [ProvisionDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts>) | — | مفتوح |
| /Provision/view/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts:11>) | [ProvisionDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts>) | — | مفتوح |
| /Provision/edit/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts:12>) | [ProvisionDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/components/details/details.component.ts>) | — | مفتوح |
| /Provision/details/:id | تحويل | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Provisions/Provision/provision.routes.ts:13>) | إلى view/:id | — | مفتوح |

<a id="area-billinginvoice"></a>

### تقرير الفوترة والمحرر المنفرد · /BillingInvoice

[/BillingInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-billinginvoice) · [تعريف المدخل L48](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:48>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/BILLING_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الفوترة ← الفواتير | /BillingInvoice | [القائمة L1571](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1571>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BillingInvoice | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts:7>) | [BillingInvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/components/list/list.component.ts>) | — | مفتوح |
| /BillingInvoice/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/components/details/details.component.ts>) | — | مفتوح |
| /BillingInvoice/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/billinginvoice.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillingInvoice/components/details/details.component.ts>) | — | مفتوح |

<a id="area-billsettings"></a>

### فواتير الموردين · /BillSettings

[/BillSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-billsettings) · [تعريف المدخل L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:55>) · [المجال](../Authorization/BILL_SETTINGS_EDITOR_ACCESS_HANDOFF.md) · [الوصول](../Authorization/BILLING_ACCESS_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BillSettings | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/billsettings.routes.ts:8>) | [BillSettingssComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/components/list/list.component.ts>) | — | مفتوح |
| /BillSettings/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/billsettings.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/components/details/details.component.ts>) | — | مفتوح |
| /BillSettings/create | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/billsettings.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Billing/BillSettings/components/details/details.component.ts>) | — | مفتوح |

<a id="area-dataentrycorrection"></a>

### طلبات تصحيح الإدخال · /DataEntryCorrection

[/DataEntryCorrection](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dataentrycorrection) · [تعريف المدخل L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:62>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DATA_ENTRY_CORRECTIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تصحيحات إدخال البيانات | /DataEntryCorrection | [القائمة L1555](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1555>) |
| تصحيحات إدخال البيانات ← تصحيحات إدخال البيانات | /DataEntryCorrection | [القائمة L1561](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1561>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataEntryCorrection | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrection/dataentrycorrection.routes.ts:6>) | [DataEntryCorrectionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrection/components/list/list.component.ts>) | — | مفتوح |
| /DataEntryCorrection/create | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrection/dataentrycorrection.routes.ts:7>) | إلى ./ | — | مفتوح |
| /DataEntryCorrection/details/:id | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrection/dataentrycorrection.routes.ts:8>) | إلى ./ | — | مفتوح |

<a id="area-dataentrycorrectionmodel"></a>

### نماذج التصحيح · /DataEntryCorrectionModel

[/DataEntryCorrectionModel](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dataentrycorrectionmodel) · [تعريف المدخل L69](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:69>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DATA_ENTRY_CORRECTIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تصحيحات إدخال البيانات ← نماذج التصحيح | /DataEntryCorrectionModel | [القائمة L1562](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1562>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataEntryCorrectionModel | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts:6>) | [DataEntryCorrectionModelsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrectionModel/components/list/list.component.ts>) | — | مفتوح |
| /DataEntryCorrectionModel/create | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts:7>) | إلى ./ | — | مفتوح |
| /DataEntryCorrectionModel/details/:id | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Data Entry Corrections/DataEntryCorrectionModel/dataentrycorrectionmodel.routes.ts:8>) | إلى ./ | — | مفتوح |

<a id="area-deliverynote"></a>

### إذن التسليم · /DeliveryNote

[/DeliveryNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deliverynote) · [تعريف المدخل L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:76>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← سندات تسليم المعدات | /DeliveryNote | [القائمة L457](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:457>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DeliveryNote | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/DeliveryNote/deliverynote.routes.ts:7>) | [DeliveryNotesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/DeliveryNote/components/list/list.component.ts>) | — | مفتوح |

<a id="area-equipment"></a>

### Equipment · /Equipment

[/Equipment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipment) · [تعريف المدخل L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:83>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Equipment | تحويل | [المسار L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/Equipment/equipment.routes.ts:4>) | إلى /Fleet | — | مفتوح |
| /Equipment/details/:id | تحويل | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/Equipment/equipment.routes.ts:9>) | إلى /Fleet/view/:id | — | مفتوح |
| /Equipment/create | تحويل | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/Equipment/equipment.routes.ts:14>) | إلى /Fleet/create | — | مفتوح |
| /Equipment/view/:id | تحويل | [المسار L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/Equipment/equipment.routes.ts:19>) | إلى /Fleet/view/:id | — | مفتوح |
| /Equipment/edit/:id | تحويل | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/Equipment/equipment.routes.ts:20>) | إلى /Fleet/edit/:id | — | مفتوح |

<a id="area-fleet"></a>

### أسطول البيع · /Fleet

[/Fleet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleet) · [تعريف المدخل L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:90>) · [سياق الوحدة](../SALES_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← الأسطول | /Fleet | [القائمة L169](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:169>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Fleet | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/fleet.routes.ts:10>) | [FleetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/components/list/list.component.ts>) | — | مفتوح |
| /Fleet/details/:id | تحويل | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/fleet.routes.ts:15>) | إلى view/:id | — | مفتوح |
| /Fleet/view/:id | واجهة | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/fleet.routes.ts:20>) | [EquipmentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/components/details/details.component.ts>) | — | مفتوح |
| /Fleet/edit/:id | واجهة | [المسار L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/fleet.routes.ts:26>) | [EquipmentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/components/details/details.component.ts>) | — | مفتوح |
| /Fleet/create | واجهة | [المسار L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/fleet.routes.ts:32>) | [EquipmentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/Fleet/components/details/details.component.ts>) | — | مفتوح |

<a id="area-equipmentrentalinvoice"></a>

### فاتورة تأجير المعدات · /EquipmentRentalInvoice

[/EquipmentRentalInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalinvoice) · [تعريف المدخل L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:97>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentRentalInvoice | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:7>) | إلى /Invoice?_invoiceList=true&sourceKind=equipmentRental | — | مفتوح |
| /EquipmentRentalInvoice/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:8>) | [EquipmentInvoiceDueComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/components/due/due.component.ts>) | — | مفتوح |
| /EquipmentRentalInvoice/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:10>) | [EquipmentInvoiceEntryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/components/entry/entry.component.ts>) | — | مفتوح |
| /EquipmentRentalInvoice/edit/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:11>) | [EquipmentInvoiceEntryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/components/entry/entry.component.ts>) | — | مفتوح |
| /EquipmentRentalInvoice/view/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/equipmentrentalinvoice.routes.ts:12>) | [EquipmentInvoiceEntryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalInvoice/components/entry/entry.component.ts>) | — | مفتوح |

<a id="area-timesheet"></a>

### كشف ساعات التشغيل · /TimeSheet

[/TimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-timesheet) · [تعريف المدخل L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:104>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/DELIVERY_NOTE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← سجلات وقت المعدات | /TimeSheet | [القائمة L461](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:461>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TimeSheet | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/timesheet.routes.ts:6>) | [TimeSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/components/list/list.component.ts>) | — | مفتوح |
| /TimeSheet/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/timesheet.routes.ts:7>) | [TimeSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/components/list/list.component.ts>) | — | مفتوح |
| /TimeSheet/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/timesheet.routes.ts:8>) | [TimeSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/components/list/list.component.ts>) | — | مفتوح |
| /TimeSheet/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/timesheet.routes.ts:9>) | [TimeSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/components/list/list.component.ts>) | — | مفتوح |
| /TimeSheet/view/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/timesheet.routes.ts:10>) | [TimeSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/TimeSheet/components/list/list.component.ts>) | — | مفتوح |

<a id="area-servicechecklistitem1"></a>

### Service Checklist Item1 · /ServiceChecklistItem1

[/ServiceChecklistItem1](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-servicechecklistitem1) · [تعريف المدخل L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:112>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ServiceChecklistItem1 | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts:6>) | [ServiceChecklistItem1sComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/components/list/list.component.ts>) | — | مفتوح |
| /ServiceChecklistItem1/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/components/details/details.component.ts>) | — | مفتوح |
| /ServiceChecklistItem1/create | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/servicechecklistitem1.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceChecklistItem1/components/details/details.component.ts>) | — | مفتوح |

<a id="area-serviceitem"></a>

### بنود الخدمة · /ServiceItem

[/ServiceItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-serviceitem) · [تعريف المدخل L119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:119>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← عناصر الخدمة | /ServiceItem | [القائمة L242](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:242>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ServiceItem | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceItem/serviceitem.routes.ts:5>) | [ServiceItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceItem/components/list/list.component.ts>) | — | مفتوح |

<a id="area-sourcecode"></a>

### رموز المصدر · /SourceCode

[/SourceCode](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-sourcecode) · [تعريف المدخل L126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:126>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← رموز المصادر | /SourceCode | [القائمة L218](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:218>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SourceCode | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/SourceCode/sourcecode.routes.ts:5>) | [SourceCodesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/SourceCode/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetvehicle"></a>

### المركبات · /FleetVehicle

[/FleetVehicle](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicle) · [تعريف المدخل L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:133>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← المركبات | /FleetVehicle | [القائمة L206](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:206>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicle | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:12>) | [VehiclesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/list/list.component.ts>) | — | مفتوح |
| /FleetVehicle/tariff/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:13>) | [VehicleTariffComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/tariff/tariff.component.ts>) | — | مفتوح |
| /FleetVehicle/create | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:14>) | [VehicleDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/details/details.component.ts>) | — | مفتوح |
| /FleetVehicle/view/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:15>) | [VehicleDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/details/details.component.ts>) | — | مفتوح |
| /FleetVehicle/edit/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:16>) | [VehicleDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/details/details.component.ts>) | — | مفتوح |
| /FleetVehicle/details/:id | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/fleet-vehicle.routes.ts:17>) | [VehicleDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Vehicle/components/details/details.component.ts>) | — | مفتوح |

<a id="area-fleetvehicletype"></a>

### أنواع المركبات ومجموعاتها · /FleetVehicleType

[/FleetVehicleType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicletype) · [تعريف المدخل L140](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:140>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← أنواع المركبات | /FleetVehicleType | [القائمة L212](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:212>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleType | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleType/fleet-vehicle-types.routes.ts:6>) | [VehicleTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleType/components/list/list.component.ts>) | — | مفتوح |

<a id="area-vehicleqrlabel"></a>

### ملصقات المركبات · /VehicleQRLabel

[/VehicleQRLabel](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehicleqrlabel) · [تعريف المدخل L147](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:147>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_QR_LABEL_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← ملصقات رمز الاستجابة السريعة للمركبات | /VehicleQRLabel | [القائمة L224](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:224>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleQRLabel | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts:9>) | [VehicleQRLabelsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/components/list/list.component.ts>) | — | مفتوح |
| /VehicleQRLabel/create | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts>) | — | مفتوح |
| /VehicleQRLabel/view/:id | واجهة | [المسار L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts:19>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts>) | — | مفتوح |
| /VehicleQRLabel/edit/:id | واجهة | [المسار L25](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts:25>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/components/details/details.component.ts>) | — | مفتوح |
| /VehicleQRLabel/details/:id | تحويل | [المسار L31](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleQRLabel/vehicleqrlabel.routes.ts:31>) | إلى view/:id | — | مفتوح |

<a id="area-repairvehicledamages"></a>

### إصلاح أضرار المركبات · /RepairVehicleDamages

[/RepairVehicleDamages](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-repairvehicledamages) · [تعريف المدخل L154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:154>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← إصلاح أضرار المركبات | /RepairVehicleDamages | [القائمة L230](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:230>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RepairVehicleDamages | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/RepairVehicleDamages/fleet-repair-vehicle-damages.routes.ts:6>) | [RepairVehicleDamagesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/RepairVehicleDamages/components/fleet-repair-vehicle-damages.component.ts>) | — | مفتوح |

<a id="area-repaireddamageshistory"></a>

### سجل الأضرار التي تم إصلاحها · /RepairedDamagesHistory

[/RepairedDamagesHistory](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-repaireddamageshistory) · [تعريف المدخل L161](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:161>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجل الأضرار التي تم إصلاحها | /RepairedDamagesHistory | [القائمة L236](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:236>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RepairedDamagesHistory | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/RepairedDamagesHistory/repaired-damages-history.routes.ts:5>) | [RepairedDamagesHistoryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/RepairedDamagesHistory/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetvehicleservice"></a>

### تعريفات خدمات المركبات · /FleetVehicleService

[/FleetVehicleService](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicleservice) · [تعريف المدخل L168](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:168>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/VEHICLE_SERVICE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← الخدمات | /FleetVehicleService | [القائمة L248](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:248>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleService | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts:8>) | [VehicleServicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/components/list/list.component.ts>) | — | مفتوح |
| /FleetVehicleService/create | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts:9>) | [ServiceChecklistDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/components/details/details.component.ts>) | — | مفتوح |
| /FleetVehicleService/view/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts:10>) | [ServiceChecklistDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/components/details/details.component.ts>) | — | مفتوح |
| /FleetVehicleService/edit/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/fleet-vehicle-service.routes.ts:11>) | [ServiceChecklistDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/VehicleService/components/details/details.component.ts>) | — | مفتوح |

<a id="area-fleetalerts"></a>

### تنبيهات الأسطول · /FleetAlerts

[/FleetAlerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetalerts) · [تعريف المدخل L175](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:175>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/FLEET_ALERTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← التنبيهات | /FleetAlerts | [القائمة L254](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:254>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetAlerts | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Alerts/fleet-alerts.routes.ts:7>) | [FleetAlertsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Alerts/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetservicelog"></a>

### سجل الخدمة · /FleetServiceLog

[/FleetServiceLog](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetservicelog) · [تعريف المدخل L182](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:182>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/SERVICE_LOG_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجل الخدمات | /FleetServiceLog | [القائمة L260](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:260>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetServiceLog | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceLog/fleet-servicelog.routes.ts:7>) | [FleetServiceLogComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceLog/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetservicebookings"></a>

### حجوزات خدمة المركبات · /FleetServiceBookings

[/FleetServiceBookings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetservicebookings) · [تعريف المدخل L189](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:189>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/SERVICE_BOOKING_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← حجوزات خدمة المركبات | /FleetServiceBookings | [القائمة L266](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:266>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetServiceBookings | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceBookings/fleet-service-bookings.routes.ts:7>) | [VehicleServiceBookingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/ServiceBookings/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetaccidents"></a>

### الحوادث · /FleetAccidents

[/FleetAccidents](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetaccidents) · [تعريف المدخل L196](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:196>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/ACCIDENTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← الحوادث | /FleetAccidents | [القائمة L272](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:272>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetAccidents | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts:8>) | [AccidentsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/components/list/list.component.ts>) | — | مفتوح |
| /FleetAccidents/create | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts:9>) | [AccidentEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts>) | — | مفتوح |
| /FleetAccidents/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts:10>) | [AccidentEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts>) | — | مفتوح |
| /FleetAccidents/view/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/fleet-accidents.routes.ts:11>) | [AccidentEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/Accidents/components/editor/editor.component.ts>) | — | مفتوح |

<a id="area-fleetdailyservicelogs"></a>

### تقرير سجلات الخدمة اليومية · /FleetDailyServiceLogs

[/FleetDailyServiceLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdailyservicelogs) · [تعريف المدخل L203](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:203>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/DAILY_SERVICE_LOGS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← سجلات الخدمة اليومية | /FleetDailyServiceLogs | [القائمة L278](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:278>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDailyServiceLogs | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DailyServiceLogs/fleet-daily-service-logs.routes.ts:6>) | [DailyServiceLogsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DailyServiceLogs/components/report/report.component.ts>) | — | مفتوح |

<a id="area-fleetdownloadprocessfines"></a>

### تنزيل/معالجة المخالفات · /FleetDownloadProcessFines

[/FleetDownloadProcessFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessfines) · [تعريف المدخل L210](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:210>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة المخالفات | /FleetDownloadProcessFines | [القائمة L284](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:284>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessFines | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessFines/fleet-download-process-fines.routes.ts:5>) | [FleetDownloadProcessFinesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessFines/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetdownloadprocesstolls"></a>

### تنزيل/معالجة رسوم الطرق · /FleetDownloadProcessTolls

[/FleetDownloadProcessTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocesstolls) · [تعريف المدخل L217](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:217>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة رسوم الطرق | /FleetDownloadProcessTolls | [القائمة L290](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:290>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessTolls | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessTolls/fleet-download-process-tolls.routes.ts:5>) | [FleetDownloadProcessTollsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessTolls/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetdownloadprocessdarbtolls"></a>

### تنزيل/معالجة رسوم درب · /FleetDownloadProcessDarbTolls

[/FleetDownloadProcessDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetdownloadprocessdarbtolls) · [تعريف المدخل L224](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:224>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تنزيل/معالجة رسوم درب | /FleetDownloadProcessDarbTolls | [القائمة L296](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:296>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetDownloadProcessDarbTolls | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessDarbTolls/fleet-download-process-darb-tolls.routes.ts:5>) | [FleetDownloadProcessDarbTollsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/DownloadProcessDarbTolls/components/list/list.component.ts>) | — | مفتوح |

<a id="area-fleetvehicletracker"></a>

### تتبع المركبات · /FleetVehicleTracker

[/FleetVehicleTracker](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fleetvehicletracker) · [تعريف المدخل L231](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:231>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأسطول ← تتبع المركبات | /FleetVehicleTracker | [القائمة L302](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:302>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FleetVehicleTracker | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/vehicle-tracker/fleet-vehicle-tracker.routes.ts:5>) | [FleetVehicleTrackerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Fleet/vehicle-tracker/components/vehicle-tracker.component.ts>) | — | مفتوح |

<a id="area-leaseagreement"></a>

### الاتفاقيات · /LeaseAgreement

[/LeaseAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseagreement) · [تعريف المدخل L238](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:238>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← الاتفاقيات | /LeaseAgreement | [القائمة L418](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:418>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseAgreement | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts:8>) | [LeaseAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/list/list.component.ts>) | — | مفتوح |
| /LeaseAgreement/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts>) | — | مفتوح |
| /LeaseAgreement/view/:id | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts>) | — | مفتوح |
| /LeaseAgreement/edit/:id | واجهة | [المسار L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/leaseagreement.routes.ts:24>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts>) | — | مفتوح |

<a id="area-leasecustomersms"></a>

### إرسال رسالة نصية لعميل التأجير · /LeaseCustomerSms

[/LeaseCustomerSms](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecustomersms) · [تعريف المدخل L245](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:245>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← إرسال رسالة نصية لعميل التأجير | /LeaseCustomerSms | [القائمة L430](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:430>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCustomerSms | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCustomerSms/lease-customer-sms.routes.ts:6>) | [LeaseCustomerSmsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCustomerSms/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leasemasteragreement"></a>

### الاتفاقية الرئيسية · /LeaseMasterAgreement

[/LeaseMasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasemasteragreement) · [تعريف المدخل L252](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:252>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← الاتفاقية الرئيسية | /LeaseMasterAgreement | [القائمة L412](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:412>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseMasterAgreement/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseMasterAgreement/leasemasteragreement.routes.ts:9>) | [LeaseMasterAgreementDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseMasterAgreement/components/details/details.component.ts>) | — | مفتوح |
| /LeaseMasterAgreement | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseMasterAgreement/leasemasteragreement.routes.ts:15>) | [LeaseMasterAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseMasterAgreement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leaseclause"></a>

### أنواع البنود والبنود · /LeaseClause

[/LeaseClause](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseclause) · [تعريف المدخل L259](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:259>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_CLAUSE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← البنود | /LeaseClause | [القائمة L424](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:424>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseClause | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseClause/leaseclause.routes.ts:5>) | [LeaseClausesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseClause/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leasecostparameter"></a>

### عناصر تكلفة التأجير · /LeaseCostParameter

[/LeaseCostParameter](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecostparameter) · [تعريف المدخل L266](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:266>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_COST_PARAMETER_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← معلمات التكلفة | /LeaseCostParameter | [القائمة L388](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:388>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCostParameter | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostParameter/leasecostparameter.routes.ts:6>) | [LeaseCostParametersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostParameter/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leasecostsetting"></a>

### تكلفة التأجير الطويل · /LeaseCostSetting

[/LeaseCostSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasecostsetting) · [تعريف المدخل L273](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:273>) · [المجال](../LEASE_COST_SETTING_DISCOVERY_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← إعدادات التكلفة | /LeaseCostSetting | [القائمة L394](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:394>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseCostSetting | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/leasecostsetting.routes.ts:7>) | [LeaseCostSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseCostSetting/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leaseinquiry"></a>

### استفسار · /LeaseInquiry

[/LeaseInquiry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaseinquiry) · [تعريف المدخل L280](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:280>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← استفسار | /LeaseInquiry | [القائمة L400](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:400>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseInquiry | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseInquiry/leaseinquiry.routes.ts:7>) | [LeaseInquiriesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseInquiry/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leasequotation"></a>

### عرض سعر · /LeaseQuotation

[/LeaseQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasequotation) · [تعريف المدخل L287](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:287>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← عرض سعر | /LeaseQuotation | [القائمة L406](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:406>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseQuotation | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts:9>) | [LeaseQuotationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/components/list/list.component.ts>) | — | مفتوح |
| /LeaseQuotation/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LeaseQuotation/view/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LeaseQuotation/edit/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LeaseQuotation/details/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/leasequotation.routes.ts:15>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseQuotation/components/details/details.component.ts>) | — | مفتوح |

<a id="area-leasetariff"></a>

### تعرفة التأجير طويل الأجل · /LeaseTariff

[/LeaseTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leasetariff) · [تعريف المدخل L294](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:294>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md) · [الوصول](../Authorization/LEASE_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير طويل المدى ← التعريفة | /LeaseTariff | [القائمة L382](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:382>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaseTariff | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts:10>) | [TariffsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/components/list/list.component.ts>) | — | مفتوح |
| /LeaseTariff/create/:vehicleTypeId | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts:11>) | [LeaseTariffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts>) | — | مفتوح |
| /LeaseTariff/edit/:vehicleTypeId | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts:12>) | [LeaseTariffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts>) | — | مفتوح |
| /LeaseTariff/view/:vehicleTypeId | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/leasetariff.routes.ts:13>) | [LeaseTariffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseTariff/components/details/details.component.ts>) | — | مفتوح |

<a id="area-limoquotation"></a>

### عرض سعر ليموزين · /LimoQuotation

[/LimoQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limoquotation) · [تعريف المدخل L302](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:302>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← عرض سعر ليموزين | /LimoQuotation | [القائمة L709](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:709>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimoQuotation | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts:12>) | [LimoQuotationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/components/list/list.component.ts>) | — | مفتوح |
| /LimoQuotation/create | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts:13>) | [LimoQuotationDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LimoQuotation/view/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts:14>) | [LimoQuotationDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LimoQuotation/edit/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts:15>) | [LimoQuotationDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts>) | — | مفتوح |
| /LimoQuotation/details/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/limoquotation.routes.ts:16>) | [LimoQuotationDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimoQuotation/components/details/details.component.ts>) | — | مفتوح |

<a id="area-driverstracker"></a>

### تتبع السائقين · /DriversTracker

[/DriversTracker](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-driverstracker) · [تعريف المدخل L309](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:309>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تتبع السائقين | /DriversTracker | [القائمة L711](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:711>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DriversTracker | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/DriversTracker/fleet-drivers-tracker.routes.ts:6>) | [FleetDriversTrackerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/DriversTracker/components/drivers-tracker.component.ts>) | — | مفتوح |

<a id="area-limousineinvoice"></a>

### Limousine Invoice · /LimousineInvoice

[/LimousineInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineinvoice) · [تعريف المدخل L316](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:316>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineInvoice | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts:11>) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams }) | — | مفتوح |
| /LimousineInvoice/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts>) | — | مفتوح |
| /LimousineInvoice/view/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts>) | — | مفتوح |
| /LimousineInvoice/details/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/limousineinvoice.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/LimousineInvoice/components/details/details.component.ts>) | — | مفتوح |

<a id="area-location"></a>

### مواقع الرحلات · /Location

[/Location](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-location) · [تعريف المدخل L323](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:323>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LOCATION_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← المواقع | /Location | [القائمة L699](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:699>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Location | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/Location/location.routes.ts:5>) | [LocationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/Location/components/list/list.component.ts>) | — | مفتوح |

<a id="area-limousinetariff"></a>

### تعرفة الليموزين · /LimousineTariff

[/LimousineTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousinetariff) · [تعريف المدخل L330](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:330>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LIMOUSINE_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تعريفة الليموزين | /LimousineTariff | [القائمة L701](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:701>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineTariff | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/limousineTariff/LimousineTariff.routes.ts:5>) | [LimousineTariffEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/limousineTariff/components/limousine-tariff/limousine-tariff-editor.component.ts>) | — | مفتوح |

<a id="area-limousinetariffreport"></a>

### تقرير تعرفة الليموزين · /LimousineTariffReport

[/LimousineTariffReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousinetariffreport) · [تعريف المدخل L337](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:337>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/LIMOUSINE_TARIFF_REPORT_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← تقرير التعريفة | /LimousineTariffReport | [القائمة L705](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:705>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineTariffReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/limousineTariffReport/limousineTariffReport.routes.ts:5>) | [LimousineTariffReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/limousineTariffReport/components/limousine-tariff-report.component.ts>) | — | مفتوح |

<a id="area-limousineutilizationreport"></a>

### تقرير الاستخدام · /LimousineUtilizationReport

[/LimousineUtilizationReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-limousineutilizationreport) · [تعريف المدخل L344](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:344>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← التقارير ← تقرير الاستخدام | /LimousineUtilizationReport | [القائمة L720](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:720>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LimousineUtilizationReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/UtilizationReport/utilization-report.routes.ts:5>) | [UtilizationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/UtilizationReport/components/utilization-report.component.ts>) | — | مفتوح |

<a id="area-chauffeurforcedallocationsreport"></a>

### تقرير التخصيصات القسرية للسائقين · /ChauffeurForcedAllocationsReport

[/ChauffeurForcedAllocationsReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-chauffeurforcedallocationsreport) · [تعريف المدخل L351](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:351>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← التقارير ← تقرير التخصيصات القسرية للسائقين | /ChauffeurForcedAllocationsReport | [القائمة L724](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:724>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChauffeurForcedAllocationsReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/ChauffeurForcedAllocationsReport/chauffeur-forced-allocations-report.routes.ts:5>) | [ChauffeurForcedAllocationsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/ChauffeurForcedAllocationsReport/components/chauffeur-forced-allocations-report.component.ts>) | — | مفتوح |

<a id="area-triptype"></a>

### أنواع الرحلات · /TripType

[/TripType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-triptype) · [تعريف المدخل L358](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:358>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/TRIP_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← أنواع الرحلات | /TripType | [القائمة L700](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:700>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripType | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripTypes/trip-type.routes.ts:5>) | [TripTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripTypes/components/list/list.component.ts>) | — | مفتوح |

<a id="area-tripbooking"></a>

### الرحلات · /TripBooking

[/TripBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripbooking) · [تعريف المدخل L365](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:365>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الليموزين ← الرحلات | /TripBooking | [القائمة L710](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:710>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripBooking | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts:15>) | [TripBookingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/components/list/list.component.ts>) | — | مفتوح |
| /TripBooking/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/components/details/details.component.ts>) | — | مفتوح |
| /TripBooking/view/:id | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts:17>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/components/details/details.component.ts>) | — | مفتوح |
| /TripBooking/edit/:id | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/components/details/details.component.ts>) | — | مفتوح |
| /TripBooking/details/:id | واجهة | [المسار L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/tripbooking.routes.ts:19>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripBooking/components/details/details.component.ts>) | — | مفتوح |

<a id="area-tripgridcustomization"></a>

### إعدادات جدول الرحلات · /TripGridCustomization

[/TripGridCustomization](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tripgridcustomization) · [تعريف المدخل L372](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:372>) · [سياق الوحدة](../LIMOUSINE_CURRENT_STATE.md) · [الوصول](../Authorization/TRIP_GRID_CUSTOMIZATION_ACCESS_FINAL_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TripGridCustomization | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripGridCustomization/tripgridcustomization.routes.ts:7>) | [TripGridCustomizationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Limousine/TripGridCustomization/components/list/list.component.ts>) | — | مفتوح |

<a id="area-custodymovement"></a>

### حركات العهدة · /CustodyMovement

[/CustodyMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-custodymovement) · [تعريف المدخل L379](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:379>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات العهدة | /CustodyMovement | [القائمة L505](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:505>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustodyMovement | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts:6>) | [CustodyMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts>) | — | مفتوح |
| /CustodyMovement/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts:7>) | [CustodyMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts>) | — | مفتوح |
| /CustodyMovement/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/custodymovement.routes.ts:8>) | [CustodyMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/CustodyMovement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-deliverymovement"></a>

### حركات التسليم · /DeliveryMovement

[/DeliveryMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deliverymovement) · [تعريف المدخل L386](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:386>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات التسليم | /DeliveryMovement | [القائمة L509](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:509>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DeliveryMovement | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts:6>) | [DeliveryMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts>) | — | مفتوح |
| /DeliveryMovement/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts:7>) | [DeliveryMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts>) | — | مفتوح |
| /DeliveryMovement/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/deliverymovement.routes.ts:8>) | [DeliveryMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/DeliveryMovement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-nrm"></a>

### حركات NRM · /NRM

[/NRM](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-nrm) · [تعريف المدخل L393](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:393>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات NRM | /NRM | [القائمة L500](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:500>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /NRM | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/nrm.routes.ts:6>) | [NRMListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/components/list/list.component.ts>) | — | مفتوح |
| /NRM/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/nrm.routes.ts:7>) | [NRMListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/components/list/list.component.ts>) | — | مفتوح |
| /NRM/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/nrm.routes.ts:8>) | [NRMListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/NRM/components/list/list.component.ts>) | — | مفتوح |

<a id="area-workshop"></a>

### Workshop · /Workshop

[/Workshop](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshop) · [تعريف المدخل L398](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:398>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Workshop | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/workshop.routes.ts:6>) | [WorkshopsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/components/list/list.component.ts>) | — | مفتوح |
| /Workshop/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/workshop.routes.ts:7>) | [WorkshopsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/components/list/list.component.ts>) | — | مفتوح |
| /Workshop/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/workshop.routes.ts:8>) | [WorkshopsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/Workshop/components/list/list.component.ts>) | — | مفتوح |

<a id="area-workshopmovement"></a>

### حركات الورشة · /WorkshopMovement

[/WorkshopMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshopmovement) · [تعريف المدخل L405](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:405>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات الورشة | /WorkshopMovement | [القائمة L501](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:501>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /WorkshopMovement | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts:6>) | [WorkshopMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts>) | — | مفتوح |
| /WorkshopMovement/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts:7>) | [WorkshopMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts>) | — | مفتوح |
| /WorkshopMovement/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/workshopmovement.routes.ts:8>) | [WorkshopMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/WorkshopMovement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-collectionmovement"></a>

### حركات الاستلام · /collectionMovement

[/collectionMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-collectionmovement) · [تعريف المدخل L412](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:412>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← حركات الاستلام | /collectionMovement | [القائمة L513](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:513>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /collectionMovement | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts:7>) | [CollectionMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/components/list/list.component.ts>) | — | مفتوح |
| /collectionMovement/details/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts:9>) | [CollectionMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/components/list/list.component.ts>) | — | مفتوح |
| /collectionMovement/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/collection-movement.routes.ts:10>) | [CollectionMovementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/collectionMovement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-logsmovement"></a>

### سجل الحركات الموحّد · /logsMovement

[/logsMovement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-logsmovement) · [تعريف المدخل L419](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:419>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/LOGS_MOVEMENT_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحركات ← سجل الحركات | /logsMovement | [القائمة L517](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:517>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /logsMovement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/logsMovement/logs-movement-routes.ts:5>) | [LogsMovementListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Movements/logsMovement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-rentalagreement"></a>

### اتفاقيات التأجير · /RentalAgreement

[/RentalAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalagreement) · [تعريف المدخل L427](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:427>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← اتفاقيات التأجير | /RentalAgreement | [القائمة L357](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:357>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalAgreement | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/agreement.routes.ts:9>) | [AgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/components/list/list.component.ts>) | — | مفتوح |
| /RentalAgreement/create | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/agreement.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/components/details/details.component.ts>) | — | مفتوح |
| /RentalAgreement/view/:id | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/agreement.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/components/details/details.component.ts>) | — | مفتوح |
| /RentalAgreement/edit/:id | واجهة | [المسار L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/agreement.routes.ts:23>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/components/details/details.component.ts>) | — | مفتوح |
| /RentalAgreement/details/:id | تحويل | [المسار L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Agreement/agreement.routes.ts:28>) | إلى view/:id | — | مفتوح |

<a id="area-drivertimesheet"></a>

### سجل ساعات السائقين · /DriverTimeSheet

[/DriverTimeSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-drivertimesheet) · [تعريف المدخل L434](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:434>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← سجل ساعات السائقين | /DriverTimeSheet | [القائمة L363](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:363>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DriverTimeSheet | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/DriverTimeSheet/driver-time-sheet.routes.ts:7>) | [DriverTimeSheetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/DriverTimeSheet/components/list/list.component.ts>) | — | مفتوح |

<a id="area-rentalbooking"></a>

### الحجوزات · /RentalBooking

[/RentalBooking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalbooking) · [تعريف المدخل L441](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:441>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← الحجوزات | /RentalBooking | [القائمة L345](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:345>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalBooking | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/booking.routes.ts:9>) | [BookingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/components/list/list.component.ts>) | — | مفتوح |
| /RentalBooking/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/booking.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/components/details/details.component.ts>) | — | مفتوح |
| /RentalBooking/view/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/booking.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/components/details/details.component.ts>) | — | مفتوح |
| /RentalBooking/edit/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/booking.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/components/details/details.component.ts>) | — | مفتوح |
| /RentalBooking/details/:id | تحويل | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/Booking/booking.routes.ts:13>) | إلى view/:id | — | مفتوح |

<a id="area-rentaltariff"></a>

### تعرفة الإيجار · /RentalTariff

[/RentalTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentaltariff) · [تعريف المدخل L448](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:448>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/RENTAL_TARIFF_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← تعريفات التأجير | /RentalTariff | [القائمة L321](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:321>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalTariff | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalTariff/tariff.routes.ts:8>) | [TariffsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalTariff/components/list/list.component.ts>) | — | مفتوح |

<a id="area-tariffcard"></a>

### بطاقات التعرفة · /TariffCard

[/TariffCard](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-tariffcard) · [تعريف المدخل L455](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:455>) · [الدليل](../TARIFF_CARD_BRANCH_SETTINGS_UI_CONTRACT_FREEZE.md) · [الوصول](../Authorization/TARIFF_CARD_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← بطاقات التعريفة | /TariffCard | [القائمة L327](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:327>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TariffCard | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/TariffCard/tariffcard.routes.ts:8>) | [TariffCardsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/TariffCard/components/list/list.component.ts>) | — | مفتوح |

<a id="area-rentalquotation"></a>

### عروض أسعار التأجير · /RentalQuotation

[/RentalQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalquotation) · [تعريف المدخل L462](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:462>) · [الدليل](../RENTAL_QUOTATION_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← عروض أسعار التأجير | /RentalQuotation | [القائمة L333](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:333>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalQuotation | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts:8>) | [RentalQuotationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/components/list/list.component.ts>) | — | مفتوح |
| /RentalQuotation/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts>) | — | مفتوح |
| /RentalQuotation/view/:id | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts:17>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts>) | — | مفتوح |
| /RentalQuotation/edit/:id | واجهة | [المسار L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/rentalquotation.routes.ts:22>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalQuotation/components/details/details.component.ts>) | — | مفتوح |

<a id="area-equipmentquotation"></a>

### عروض أسعار تأجير المعدات · /EquipmentQuotation

[/EquipmentQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentquotation) · [تعريف المدخل L469](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:469>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_QUOTATION_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← عروض الأسعار | /EquipmentQuotation | [القائمة L449](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:449>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentQuotation | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/equipmentrental.routes.ts:7>) | [EquipmentQuotationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/components/list/list.component.ts>) | — | مفتوح |
| /EquipmentQuotation/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/equipmentrental.routes.ts:8>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentQuotation/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/equipmentrental.routes.ts:9>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentQuotation/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/equipmentrental.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentQuotation/details/:id | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentQuotation/equipmentrental.routes.ts:11>) | إلى view/:id | — | مفتوح |

<a id="area-equipmentrentalorder"></a>

### أوامر تأجير المعدات التاريخية · /EquipmentRentalOrder

[/EquipmentRentalOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentrentalorder) · [تعريف المدخل L476](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:476>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_RENTAL_ORDER_ACCESS_RECONCILIATION.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentRentalOrder | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts:7>) | [EquipmentRentalOrderListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/components/list/list.component.ts>) | — | مفتوح |
| /EquipmentRentalOrder/create | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts:8>) | إلى /DeliveryNote | — | مفتوح |
| /EquipmentRentalOrder/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts:9>) | [EquipmentRentalOrderEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentRentalOrder/edit/:id | تحويل | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentRentalOrder/equipment-rental-order.routes.ts:10>) | إلى /DeliveryNote | — | مفتوح |

<a id="area-equipmentmasteragreement"></a>

### الاتفاقيات الرئيسية لتأجير المعدات · /EquipmentMasterAgreement

[/EquipmentMasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-equipmentmasteragreement) · [تعريف المدخل L480](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:480>) · [سياق الوحدة](../EQUIPMENT_RENTAL_CURRENT_STATE.md) · [الوصول](../Authorization/EQUIPMENT_MASTER_AGREEMENT_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| تأجير المعدات ← الاتفاقية الرئيسية | /EquipmentMasterAgreement | [القائمة L453](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:453>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EquipmentMasterAgreement | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts:7>) | [EquipmentMasterAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/components/list/list.component.ts>) | — | مفتوح |
| /EquipmentMasterAgreement/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts:12>) | [EquipmentMasterAgreementDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentMasterAgreement/view/:id | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts:18>) | [EquipmentMasterAgreementDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/components/details/details.component.ts>) | — | مفتوح |
| /EquipmentMasterAgreement/edit/:id | واجهة | [المسار L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/equipmentmasteragreement.routes.ts:24>) | [EquipmentMasterAgreementDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Equipment Rental/EquipmentMasterAgreement/components/details/details.component.ts>) | — | مفتوح |

<a id="area-masteragreement"></a>

### الاتفاقيات الرئيسية · /MasterAgreement

[/MasterAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-masteragreement) · [تعريف المدخل L487](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:487>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← الاتفاقيات الرئيسية | /MasterAgreement | [القائمة L339](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:339>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MasterAgreement/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts:9>) | [CreateComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/components/create/create.component.ts>) | — | مفتوح |
| /MasterAgreement/create | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts:14>) | [CreateComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/components/create/create.component.ts>) | — | مفتوح |
| /MasterAgreement | واجهة | [المسار L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/masteragreement.routes.ts:19>) | [MasterAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/MasterAgreement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-rentalplanner"></a>

### مخطط التأجير · /RentalPlanner

[/RentalPlanner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-rentalplanner) · [تعريف المدخل L494](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:494>) · [سياق الوحدة](../RENTAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| التأجير ← مخطط التأجير | /RentalPlanner | [القائمة L351](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:351>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /RentalPlanner | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalPlanner/rental-planner.routes.ts:5>) | [RentalPlannerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Rental/RentalPlanner/components/list/list.component.ts>) | — | مفتوح |

<a id="area-salesagreement"></a>

### اتفاقيات المبيعات · /SalesAgreement

[/SalesAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesagreement) · [تعريف المدخل L501](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:501>) · [سياق الوحدة](../SALES_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← اتفاقيات المبيعات | /SalesAgreement | [القائمة L181](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:181>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalesAgreement | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts:12>) | [SalesAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/components/list/list.component.ts>) | — | مفتوح |
| /SalesAgreement/create | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts>) | — | مفتوح |
| /SalesAgreement/edit/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts>) | — | مفتوح |
| /SalesAgreement/view/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts:15>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/components/details/details.component.ts>) | — | مفتوح |
| /SalesAgreement/details/:id | تحويل | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesAgreement/salesagreement.routes.ts:16>) | إلى view/:id | — | مفتوح |

<a id="area-dueinstallments"></a>

### الأقساط المستحقة · /DueInstallments

[/DueInstallments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-dueinstallments) · [تعريف المدخل L508](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:508>) · [سياق الوحدة](../SALES_CURRENT_STATE.md) · [الوصول](../Authorization/DUE_INSTALLMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← الأقساط المستحقة | /DueInstallments | [القائمة L187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:187>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DueInstallments | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/DueInstallments/due-installments.routes.ts:5>) | [DueInstallmentsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/DueInstallments/components/list/list.component.ts>) | — | مفتوح |

<a id="area-salesquotation"></a>

### عرض أسعار المبيعات · /SalesQuotation

[/SalesQuotation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salesquotation) · [تعريف المدخل L515](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:515>) · [سياق الوحدة](../SALES_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المبيعات ← عرض أسعار المبيعات | /SalesQuotation | [القائمة L175](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:175>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalesQuotation | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts:9>) | [SalesQuotationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/components/list/list.component.ts>) | — | مفتوح |
| /SalesQuotation/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts:15>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts>) | — | مفتوح |
| /SalesQuotation/view/:id | واجهة | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts:21>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts>) | — | مفتوح |
| /SalesQuotation/edit/:id | واجهة | [المسار L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts:27>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts>) | — | مفتوح |
| /SalesQuotation/details/:id | واجهة | [المسار L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/salesquotation.routes.ts:33>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Sales/SalesQuotation/components/details/details.component.ts>) | — | مفتوح |

<a id="area-staff"></a>

### ملفات الموظفين · /Staff

[/Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staff) · [تعريف المدخل L522](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:522>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← الموظف | /Staff | [القائمة L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:114>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Staff | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/staff.routes.ts:10>) | [StaffComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/components/list/list.component.ts>) | — | مفتوح |
| /Staff/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/staff.routes.ts:15>) | [StaffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/components/details/details.component.ts>) | — | مفتوح |
| /Staff/view/:id | واجهة | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/staff.routes.ts:21>) | [StaffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/components/details/details.component.ts>) | — | مفتوح |
| /Staff/edit/:id | واجهة | [المسار L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/staff.routes.ts:27>) | [StaffDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/Staff/components/details/details.component.ts>) | — | مفتوح |

<a id="area-staffstatement"></a>

### كشف حساب الموظف · /StaffStatement

[/StaffStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffstatement) · [تعريف المدخل L529](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:529>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← بيان حساب الموظف | /StaffStatement | [القائمة L120](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:120>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffStatement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffStatementOfAccount/staffstatementofaccount.routes.ts:5>) | [StaffStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffStatementOfAccount/components/list/list.component.ts>) | — | مفتوح |

<a id="area-alerts"></a>

### التنبيهات · /Alerts

[/Alerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-alerts) · [تعريف المدخل L536](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:536>) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← التنبيهات | /Alerts | [القائمة L46](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:46>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Alerts | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/alerts/alerts.routes.ts:5>) | [AlertsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/alerts/components/list/list.component.ts>) | — | مفتوح |

<a id="area-staffbalancessummary"></a>

### ملخص أرصدة الموظفين · /StaffBalancesSummary

[/StaffBalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffbalancessummary) · [تعريف المدخل L543](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:543>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← ملخص أرصدة الموظفين | /StaffBalancesSummary | [القائمة L126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:126>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffBalancesSummary | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffBalancesSummary/staff-balances-summary.routes.ts:5>) | [StaffBalancesSummaryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffBalancesSummary/components/list/list.component.ts>) | — | مفتوح |

<a id="area-stafftimesheet"></a>

### سجل ساعات الموظفين · /StaffTimesheet

[/StaffTimesheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stafftimesheet) · [تعريف المدخل L550](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:550>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← سجل ساعات الموظفين | /StaffTimesheet | [القائمة L791](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:791>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffTimesheet | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:7>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheet/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:8>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheet/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:9>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheet/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:10>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheet/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:11>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |

<a id="area-staffovertime"></a>

### الوقت الإضافي للموظفين · /StaffOverTime

[/StaffOverTime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffovertime) · [تعريف المدخل L557](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:557>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← الوقت الإضافي للموظفين | /StaffOverTime | [القائمة L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:132>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffOverTime | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffOverTime/staffovertime.routes.ts:8>) | [StaffOverTimeComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffOverTime/components/list/list.component.ts>) | — | مفتوح |

<a id="area-staffdutyschedule"></a>

### جدول عمل الموظفين · /StaffDutySchedule

[/StaffDutySchedule](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffdutyschedule) · [تعريف المدخل L564](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:564>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← جدول عمل الموظفين | /StaffDutySchedule | [القائمة L138](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:138>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffDutySchedule | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffDutySchedule/staffdutyschedule.routes.ts:8>) | [StaffDutyScheduleComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/StaffDutySchedule/components/list/list.component.ts>) | — | مفتوح |

<a id="area-item"></a>

### الأصناف · /Item

[/Item](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-item) · [تعريف المدخل L571](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:571>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← الأصناف | /Item | [القائمة L600](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:600>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Item/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/item.routes.ts:11>) | [ItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/components/list/list.component.ts>) | — | مفتوح |
| /Item/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/item.routes.ts:12>) | [ItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/components/list/list.component.ts>) | — | مفتوح |
| /Item | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/item.routes.ts:13>) | [ItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/Item/components/list/list.component.ts>) | — | مفتوح |

<a id="area-unitsofmeasures"></a>

### وحدات القياس · /UnitsOfMeasures

[/UnitsOfMeasures](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-unitsofmeasures) · [تعريف المدخل L576](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:576>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← وحدات القياس | /UnitsOfMeasures | [القائمة L588](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:588>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /UnitsOfMeasures/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts:15>) | [UnitsOfMeasuresComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts>) | — | مفتوح |
| /UnitsOfMeasures/details/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts:16>) | [UnitsOfMeasuresComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts>) | — | مفتوح |
| /UnitsOfMeasures | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/units-of-measures.routes.ts:17>) | [UnitsOfMeasuresComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/UnitsOfMeasures/components/list/list.component.ts>) | — | مفتوح |

<a id="area-itemissue"></a>

### صرف الأصناف · /ItemIssue

[/ItemIssue](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissue) · [تعريف المدخل L583](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:583>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_ISSUE_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← صرف الأصناف | /ItemIssue | [القائمة L612](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:612>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssue/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/itemissue.routes.ts:11>) | [ItemIssuesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/components/list/list.component.ts>) | — | مفتوح |
| /ItemIssue/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/itemissue.routes.ts:12>) | [ItemIssuesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/components/list/list.component.ts>) | — | مفتوح |
| /ItemIssue | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/itemissue.routes.ts:13>) | [ItemIssuesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssue/components/list/list.component.ts>) | — | مفتوح |

<a id="area-itemtypes"></a>

### أنواع الأصناف · /ItemTypes

[/ItemTypes](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemtypes) · [تعريف المدخل L590](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:590>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← أنواع الأصناف | /ItemTypes | [القائمة L594](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:594>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemTypes/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/item-types.routes.ts:15>) | [ItemTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/components/list/list.component.ts>) | — | مفتوح |
| /ItemTypes/details/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/item-types.routes.ts:16>) | [ItemTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/components/list/list.component.ts>) | — | مفتوح |
| /ItemTypes | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/item-types.routes.ts:17>) | [ItemTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemType/components/list/list.component.ts>) | — | مفتوح |

<a id="area-itemissueitem"></a>

### Item Issue Item · /ItemIssueItem

[/ItemIssueItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissueitem) · [تعريف المدخل L597](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:597>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssueItem/** | تحويل | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemIssueItem/itemissueitem.routes.ts:6>) | إلى () => inject(Router).parseUrl('/ItemIssue') | — | مفتوح |

<a id="area-itemrequisition"></a>

### طلبات الأصناف · /ItemRequisition

[/ItemRequisition](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemrequisition) · [تعريف المدخل L604](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:604>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_REQUISITION_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← طلبات الأصناف | /ItemRequisition | [القائمة L606](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:606>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemRequisition/purchase-request/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts:13>) | [ItemRequisitionPurchaseRequestComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/components/purchase-request/purchase-request.component.ts>) | — | مفتوح |
| /ItemRequisition/create | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts:14>) | [ItemRequisitionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts>) | — | مفتوح |
| /ItemRequisition/details/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts:15>) | [ItemRequisitionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts>) | — | مفتوح |
| /ItemRequisition | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/itemrequisition.routes.ts:16>) | [ItemRequisitionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisition/components/list/list.component.ts>) | — | مفتوح |

<a id="area-itemrequisitionitem"></a>

### Item Requisition Item · /ItemRequisitionItem

[/ItemRequisitionItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemrequisitionitem) · [تعريف المدخل L611](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:611>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemRequisitionItem/** | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemRequisitionItem/itemrequisitionitem.routes.ts:7>) | إلى /ItemRequisition | — | مفتوح |

<a id="area-itemreturn"></a>

### مرتجعات الأصناف · /ItemReturn

[/ItemReturn](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemreturn) · [تعريف المدخل L618](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:618>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_RETURN_STOCK_TRANSFER_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← إرجاع الأصناف | /ItemReturn | [القائمة L618](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:618>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemReturn/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts:11>) | [ItemReturnsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/components/list/list.component.ts>) | — | مفتوح |
| /ItemReturn/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts:12>) | [ItemReturnsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/components/list/list.component.ts>) | — | مفتوح |
| /ItemReturn | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/itemreturn.routes.ts:13>) | [ItemReturnsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturn/components/list/list.component.ts>) | — | مفتوح |

<a id="area-itemreturnitem"></a>

### Item Return Item · /ItemReturnItem

[/ItemReturnItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemreturnitem) · [تعريف المدخل L625](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:625>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemReturnItem/** | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/ItemReturnItem/itemreturnitem.routes.ts:7>) | إلى /ItemReturn | — | مفتوح |

<a id="area-stocktransfer"></a>

### تحويل المخزون · /StockTransfer

[/StockTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocktransfer) · [تعريف المدخل L632](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:632>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/ITEM_RETURN_STOCK_TRANSFER_ACCESS_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← تحويل المخزون | /StockTransfer | [القائمة L624](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:624>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockTransfer/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts:11>) | [StockTransfersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/components/list/list.component.ts>) | — | مفتوح |
| /StockTransfer/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts:12>) | [StockTransfersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/components/list/list.component.ts>) | — | مفتوح |
| /StockTransfer | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/stocktransfer.routes.ts:13>) | [StockTransfersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransfer/components/list/list.component.ts>) | — | مفتوح |

<a id="area-stocktransferitem"></a>

### Stock Transfer Item · /StockTransferItem

[/StockTransferItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocktransferitem) · [تعريف المدخل L639](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:639>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockTransferItem/** | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Stock/StockTransferItem/stocktransferitem.routes.ts:7>) | إلى /StockTransfer | — | مفتوح |

<a id="area-purchaseordersdetailreport"></a>

### تفاصيل أوامر الشراء · /PurchaseOrdersDetailReport

[/PurchaseOrdersDetailReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseordersdetailreport) · [تعريف المدخل L646](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:646>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل أوامر الشراء | /PurchaseOrdersDetailReport | [القائمة L647](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:647>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseOrdersDetailReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/purchaseOrdersDetailReport/purchaseOrdersDetailReport.routes.ts:5>) | [PurchaseOrdersDetailReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/purchaseOrdersDetailReport/component/purchase-orders-detail-report/purchase-orders-detail-report.component.ts>) | — | مفتوح |

<a id="area-grnpendingreport"></a>

### الاستلامات المعلقة · /GrnPendingReport

[/GrnPendingReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-grnpendingreport) · [تعريف المدخل L653](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:653>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير استلامات البضائع المعلقة | /GrnPendingReport | [القائمة L671](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:671>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /GrnPendingReport | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/GetGrnPendingReport/GetGrnPendingReport.routes.ts:7>) | [GetGrnPendingReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/GetGrnPendingReport/component/get-grn-pending-report/get-grn-pending-report.component.ts>) | — | مفتوح |

<a id="area-itemsreturnreport"></a>

### مرتجعات الأصناف · /ItemsReturnReport

[/ItemsReturnReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemsreturnreport) · [تعريف المدخل L660](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:660>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير إرجاع الأصناف | /ItemsReturnReport | [القائمة L665](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:665>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemsReturnReport | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/itemsReturnReport/itemsReturnReport.routes.ts:6>) | [ItemsReturnReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/itemsReturnReport/component/items-return-report/items-return-report.component.ts>) | — | مفتوح |

<a id="area-detailedstockreport"></a>

### المخزون التفصيلي · /DetailedStockReport

[/DetailedStockReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-detailedstockreport) · [تعريف المدخل L667](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:667>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل المخزون | /DetailedStockReport | [القائمة L641](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:641>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DetailedStockReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/DetailedStockReport/DetailedStockReport.routes.ts:5>) | [DetailedStockReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/DetailedStockReport/component/detailed-stock-report/detailed-stock-report.component.ts>) | — | مفتوح |

<a id="area-stocksummary"></a>

### ملخص المخزون · /StockSummary

[/StockSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stocksummary) · [تعريف المدخل L674](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:674>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← ملخص المخزون | /StockSummary | [القائمة L635](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:635>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StockSummary | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/StockSummary/StockSummary.routes.ts:5>) | [StockSummaryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/StockSummary/component/stock-summary/stock-summary.component.ts>) | — | مفتوح |

<a id="area-partsmovingreport"></a>

### حركة الأصناف · /PartsMovingReport

[/PartsMovingReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-partsmovingreport) · [تعريف المدخل L681](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:681>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير حركة قطع الغيار | /PartsMovingReport | [القائمة L677](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:677>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PartsMovingReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/GetPartsMovingReport/GetPartsMovingReport.routes.ts:5>) | [GetPartsMovingReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/GetPartsMovingReport/component/get-parts-moving-report/get-parts-moving-report.component.ts>) | — | مفتوح |

<a id="area-itemissuereport"></a>

### صرف الأصناف · /ItemIssueReport

[/ItemIssueReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-itemissuereport) · [تعريف المدخل L688](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:688>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تقرير صرف الأصناف | /ItemIssueReport | [القائمة L659](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:659>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ItemIssueReport | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/itemsIssueReport/itemsIssueReport.routes.ts:6>) | [ItemsIssueReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/itemsIssueReport/component/items-issue-report/items-issue-report.component.ts>) | — | مفتوح |

<a id="area-purchasedetailsreport"></a>

### تفاصيل المشتريات · /PurchaseDetailsReport

[/PurchaseDetailsReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasedetailsreport) · [تعريف المدخل L695](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:695>) · [سياق الوحدة](../STOCK_REPORTS_CURRENT_STATE.md) · [الوصول](../Authorization/STOCK_REPORTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| المخزون ← التقارير ← تفاصيل المشتريات | /PurchaseDetailsReport | [القائمة L653](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:653>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseDetailsReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/purchaseDetailsReport/purchaseDetailsReport.routes.ts:5>) | [PurchaseDetailsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/stockReports/purchaseDetailsReport/component/purchase-details-report/purchase-details-report.component.ts>) | — | مفتوح |

<a id="area-supplier"></a>

### الموردين · /Supplier

[/Supplier](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplier) · [تعريف المدخل L702](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:702>) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← الموردين | /Supplier | [القائمة L77](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:77>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Supplier | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/Supplier/supplier.routes.ts:7>) | [SuppliersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/Supplier/components/list/list.component.ts>) | — | مفتوح |

<a id="area-supplierstatement"></a>

### كشف حساب المورد · /SupplierStatement

[/SupplierStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplierstatement) · [تعريف المدخل L709](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:709>) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← كشف حساب المورد | /SupplierStatement | [القائمة L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:83>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupplierStatement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/SupplierStatementOfAccount/supplierstatementofaccount.routes.ts:5>) | [SupplierStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/SupplierStatementOfAccount/components/list/list.component.ts>) | — | مفتوح |

<a id="area-supplierbalancessummary"></a>

### ملخص أرصدة الموردين · /SupplierBalancesSummary

[/SupplierBalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supplierbalancessummary) · [تعريف المدخل L716](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:716>) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← ملخص أرصدة الموردين | /SupplierBalancesSummary | [القائمة L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:89>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupplierBalancesSummary | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/SupplierBalancesSummary/supplier-balances-summary.routes.ts:5>) | [SupplierBalancesSummaryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/SupplierBalancesSummary/components/list/list.component.ts>) | — | مفتوح |

<a id="area-payableageanalysis"></a>

### أعمار ذمم الموردين · /PayableAgeAnalysis

[/PayableAgeAnalysis](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payableageanalysis) · [تعريف المدخل L723](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:723>) · [سياق الوحدة](../SUPPLIERS_CURRENT_STATE.md) · [الوصول](../Authorization/AGE_ANALYSIS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموردين ← تحليل أعمار الذمم الدائنة | /PayableAgeAnalysis | [القائمة L95](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:95>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PayableAgeAnalysis | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/PayableAgeAnalysis/payable-age-analysis.routes.ts:5>) | [PayableAgeAnalysisComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Suppliers/PayableAgeAnalysis/components/list/list.component.ts>) | — | مفتوح |

<a id="area-transaction"></a>

### Transaction · /Transaction

[/Transaction](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transaction) · [تعريف المدخل L730](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:730>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Transaction | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/transaction.routes.ts:6>) | [TransactionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/components/list/list.component.ts>) | — | مفتوح |
| /Transaction/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/transaction.routes.ts:7>) | [TransactionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/components/list/list.component.ts>) | — | مفتوح |
| /Transaction/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/transaction.routes.ts:8>) | [TransactionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/components/list/list.component.ts>) | — | مفتوح |
| /Transaction/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/transaction.routes.ts:9>) | [TransactionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/components/list/list.component.ts>) | — | مفتوح |
| /Transaction/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/transaction.routes.ts:10>) | [TransactionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Transaction/components/list/list.component.ts>) | — | مفتوح |

<a id="area-transactionitem"></a>

### Transaction Item · /TransactionItem

[/TransactionItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transactionitem) · [تعريف المدخل L737](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:737>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransactionItem | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts:6>) | [TransactionItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts>) | — | مفتوح |
| /TransactionItem/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts:7>) | [TransactionItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts>) | — | مفتوح |
| /TransactionItem/details/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts:8>) | [TransactionItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts>) | — | مفتوح |
| /TransactionItem/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts:9>) | [TransactionItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts>) | — | مفتوح |
| /TransactionItem/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/transactionitem.routes.ts:10>) | [TransactionItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransactionItem/components/list/list.component.ts>) | — | مفتوح |

<a id="area-transportationagreements"></a>

### اتفاقيات النقل · /TransportationAgreements

[/TransportationAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationagreements) · [تعريف المدخل L744](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:744>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← اتفاقيات النقل | /TransportationAgreements | [القائمة L475](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:475>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationAgreements | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts:5>) | [TransportationAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreements/details/:id | تحويل | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts:6>) | إلى view/:id | — | مفتوح |
| /TransportationAgreements/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts:7>) | [TransportationAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreements/view/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts:8>) | [TransportationAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreements/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/transportationagreement.routes.ts:9>) | [TransportationAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-transportationagreementitem"></a>

### Transportation Agreement Item · /TransportationAgreementItem

[/TransportationAgreementItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationagreementitem) · [تعريف المدخل L751](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:751>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationAgreementItem | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts:5>) | [TransportationAgreementItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreementItem/create | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts:6>) | [TransportationAgreementItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreementItem/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts:7>) | [TransportationAgreementItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreementItem/view/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts:8>) | [TransportationAgreementItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts>) | — | مفتوح |
| /TransportationAgreementItem/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/transportationagreementitem.routes.ts:9>) | [TransportationAgreementItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationAgreementItem/components/list/list.component.ts>) | — | مفتوح |

<a id="area-transportationtripsheets"></a>

### كشف الرحلات · /TransportationTripSheets

[/TransportationTripSheets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationtripsheets) · [تعريف المدخل L758](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:758>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← كشف الرحلات | /TransportationTripSheets | [القائمة L479](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:479>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationTripSheets | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts:6>) | [TransportationTripSheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TripSheet/components/list/list.component.ts>) | — | مفتوح |
| /TransportationTripSheets/details/:id | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts:11>) | إلى ./ | — | مفتوح |
| /TransportationTripSheets/create | تحويل | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TripSheet/tripsheet.routes.ts:16>) | إلى ./ | — | مفتوح |

<a id="area-transportationtrips"></a>

### رحلات النقل · /TransportationTrips

[/TransportationTrips](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationtrips) · [تعريف المدخل L765](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:765>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| النقل ← رحلات النقل | /TransportationTrips | [القائمة L483](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:483>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationTrips | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/trips.routes.ts:5>) | [TransportationTripsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/components/list/list.component.ts>) | — | مفتوح |
| /TransportationTrips/details/:id | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/trips.routes.ts:6>) | [TransportationTripsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/components/list/list.component.ts>) | — | مفتوح |
| /TransportationTrips/view/:id | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/trips.routes.ts:7>) | إلى details/:id | — | مفتوح |
| /TransportationTrips/create | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/Trips/trips.routes.ts:8>) | إلى ./ | — | مفتوح |

<a id="area-transportationinvoice"></a>

### Transportation Invoice · /TransportationInvoice

[/TransportationInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-transportationinvoice) · [تعريف المدخل L772](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:772>) · [سياق الوحدة](../TRANSPORTATION_MODULE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TransportationInvoice | تحويل | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts:7>) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams: { ...queryParams, sourceKind: 'transportation', _invoiceList: 'true' } }) | — | مفتوح |
| /TransportationInvoice/create | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts:9>) | [TransportationInvoiceGenerationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/components/generation/generation.component.ts>) | — | مفتوح |
| /TransportationInvoice/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts:10>) | [TransportationInvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts>) | — | مفتوح |
| /TransportationInvoice/view/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts:11>) | [TransportationInvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts>) | — | مفتوح |
| /TransportationInvoice/edit/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/transportationinvoice.routes.ts:12>) | [TransportationInvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Transportation/TransportationInvoice/components/list/list.component.ts>) | — | مفتوح |

<a id="area-job"></a>

### الأعمال · /Job

[/Job](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-job) · [تعريف المدخل L779](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:779>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← الأعمال | /Job | [القائمة L546](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:546>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Job/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:12>) | [JobEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/components/editor/editor.component.ts>) | — | مفتوح |
| /Job/edit/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:13>) | [JobEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/components/editor/editor.component.ts>) | — | مفتوح |
| /Job/view/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:14>) | [JobEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/components/editor/editor.component.ts>) | — | مفتوح |
| /Job/invoice-customer/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:15>) | [JobInvoiceCustomerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/components/invoice-customer/invoice-customer.component.ts>) | — | مفتوح |
| /Job/details/:id | تحويل | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:20>) | إلى view/:id | — | مفتوح |
| /Job | واجهة | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/job.routes.ts:21>) | [JobsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/Job/components/list/list.component.ts>) | — | مفتوح |

<a id="area-jobestimation"></a>

### تقديرات الأعمال · /JobEstimation

[/JobEstimation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-jobestimation) · [تعريف المدخل L784](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:784>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تقديرات الأعمال | /JobEstimation | [القائمة L541](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:541>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JobEstimation/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts:10>) | [JobEstimationEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts>) | — | مفتوح |
| /JobEstimation/edit/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts:11>) | [JobEstimationEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts>) | — | مفتوح |
| /JobEstimation/view/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts:12>) | [JobEstimationEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/components/editor/editor.component.ts>) | — | مفتوح |
| /JobEstimation/report | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts:13>) | [JobEstimationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/components/report/report.component.ts>) | — | مفتوح |
| /JobEstimation | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/jobestimation.routes.ts:14>) | [JobEstimationListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobEstimation/components/list/list.component.ts>) | — | مفتوح |

<a id="area-lubricationjob"></a>

### سجلات التشحيم · /LubricationJob

[/LubricationJob](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-lubricationjob) · [تعريف المدخل L791](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:791>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/LUBRICATION_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← create | /LubricationJob/create | [القائمة L551](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:551>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LubricationJob/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts:7>) | [LubricationJobCreateComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts>) | — | مفتوح |
| /LubricationJob/edit/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts:8>) | [LubricationJobCreateComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts>) | — | مفتوح |
| /LubricationJob/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts:9>) | [LubricationJobCreateComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/components/create/create.component.ts>) | — | مفتوح |
| /LubricationJob | تحويل | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LubricationJob/lubricationjob.routes.ts:10>) | إلى create | — | مفتوح |

<a id="area-jobcategory"></a>

### تصنيفات الأعمال · /JobCategory

[/JobCategory](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-jobcategory) · [تعريف المدخل L798](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:798>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← فئة العمل | /JobCategory | [القائمة L561](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:561>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JobCategory | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobCategory/jobcategory.routes.ts:5>) | [JobCategoriesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/JobCategory/components/list/list.component.ts>) | — | مفتوح |

<a id="area-labourtariff"></a>

### تعريفة العمالة · /LabourTariff

[/LabourTariff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labourtariff) · [تعريف المدخل L805](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:805>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تعريفة العمالة | /LabourTariff | [القائمة L566](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:566>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourTariff | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourTariff/labourtariff.routes.ts:8>) | [LabourTariffComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourTariff/components/labour-tariff/labour-tariff.component.ts>) | — | مفتوح |

<a id="area-labouractivities"></a>

### أنشطة العمالة · /LabourActivities

[/LabourActivities](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labouractivities) · [تعريف المدخل L812](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:812>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← أنشطة العمالة | /LabourActivities | [القائمة L556](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:556>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourActivities | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourActivities/labouractivities.routes.ts:6>) | [LabourActivitiesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourActivities/components/list/list.component.ts>) | — | مفتوح |

<a id="area-labouractivitiesreport"></a>

### تقرير أنشطة العمالة · /LabourActivitiesReport

[/LabourActivitiesReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-labouractivitiesreport) · [تعريف المدخل L819](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:819>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md) · [الوصول](../Authorization/WORKSHOP_EXECUTION_BRANCH_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← تقرير أنشطة العمالة | /LabourActivitiesReport | [القائمة L571](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:571>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LabourActivitiesReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourActivitiesReport/labour-activities-report.routes.ts:5>) | [LabourActivitiesReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/LabourActivitiesReport/components/report/report.component.ts>) | — | مفتوح |

<a id="area-workorder"></a>

### أوامر العمل · /WorkOrder

[/WorkOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workorder) · [تعريف المدخل L826](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:826>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← أوامر العمل | /WorkOrder | [القائمة L536](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:536>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /WorkOrder/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/workorder.routes.ts:8>) | [WorkOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts>) | — | مفتوح |
| /WorkOrder/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/workorder.routes.ts:9>) | [WorkOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts>) | — | مفتوح |
| /WorkOrder/view/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/workorder.routes.ts:10>) | [WorkOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/components/details/details.component.ts>) | — | مفتوح |
| /WorkOrder/details/:id | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/workorder.routes.ts:11>) | إلى view/:id | — | مفتوح |
| /WorkOrder | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/workorder.routes.ts:12>) | [WorkOrdersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/WorkOrder/components/list/list.component.ts>) | — | مفتوح |

<a id="area-workshopvehicles"></a>

### المركبات · /workshopVehicles

[/workshopVehicles](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-workshopvehicles) · [تعريف المدخل L833](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:833>) · [سياق الوحدة](../WORKSHOP_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الورشة ← المركبات | /workshopVehicles | [القائمة L531](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:531>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /workshopVehicles | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/workshopVehicles/workshopVehicles.routes.ts:7>) | [WorkshopVehiclesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Workshop/workshopVehicles/components/list/list.component.ts>) | — | مفتوح |

<a id="area-journal"></a>

### اليومية · /Journal

[/Journal](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journal) · [تعريف المدخل L840](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:840>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/JOURNAL_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← اليومية | /Journal | [القائمة L1180](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1180>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Journal | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Journal/journal.routes.ts:5>) | [JournalComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Journal/components/journal/journal.component.ts>) | — | مفتوح |

<a id="area-linkaccounts"></a>

### ربط الحسابات · /LinkAccounts

[/LinkAccounts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-linkaccounts) · [تعريف المدخل L847](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:847>) · [المجال](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md) · [الوصول](../Authorization/LINK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← ربط الحسابات | /LinkAccounts | [القائمة L1156](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1156>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LinkAccounts | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/linkaccounts.routes.ts:8>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Link Accounts/LinkAccounts/components/details/details.component.ts>) | — | مفتوح |

<a id="area-financialreportsettings"></a>

### القوائم المالية · /FinancialReportSettings

[/FinancialReportSettings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-financialreportsettings) · [تعريف المدخل L854](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:854>) · [المجال](../Accounts/FINANCIAL_REPORT_SETTINGS_FEATURE_REVIEW.md) · [الوصول](../Authorization/FINANCIAL_REPORT_SETTINGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Financial Report Settings | /FinancialReportSettings | [القائمة L1159](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1159>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FinancialReportSettings | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/financial-report-settings.routes.ts:6>) | [FinancialReportSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FinancialReportSettings/components/workspace/workspace.component.ts>) | — | مفتوح |

<a id="area-importvehicles"></a>

### المركبات · /ImportVehicles

[/ImportVehicles](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importvehicles) · [تعريف المدخل L860](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:860>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← المركبات | /ImportVehicles | [القائمة L1485](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1485>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportVehicles | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportVehicles/import-vehicle.routes.ts:5>) | [ImportVehicleComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportVehicles/components/list/list.component.ts>) | — | مفتوح |

<a id="area-emailtemplates"></a>

### قوالب الرسائل · /EmailTemplates

[/EmailTemplates](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-emailtemplates) · [تعريف المدخل L867](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:867>) · [المجال](../EMAIL_TEMPLATES_SETTINGS_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← قوالب البريد الإلكتروني | /EmailTemplates | [القائمة L1399](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1399>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /EmailTemplates | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/emailTemplates.routes.ts:8>) | [EmailTemplatesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/emailTemplates/components/list/list.component.ts>) | — | مفتوح |

<a id="area-correctvehiclestatus"></a>

### تصحيح حالة المركبة · /CorrectVehicleStatus

[/CorrectVehicleStatus](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-correctvehiclestatus) · [تعريف المدخل L874](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:874>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← تصحيح حالة المركبة | /CorrectVehicleStatus | [القائمة L1433](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1433>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CorrectVehicleStatus | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/correctVehicleStatus/correctVehicleStatus.routes.ts:6>) | [CorrectVehicleStatusComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/correctVehicleStatus/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importsaliktolls"></a>

### سالك · /ImportSalikTolls

[/ImportSalikTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importsaliktolls) · [تعريف المدخل L881](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:881>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← سالك | /ImportSalikTolls | [القائمة L1486](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1486>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportSalikTolls | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportSalik/import-salik.routes.ts:5>) | [ImportSalikComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportSalik/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importdarbtolls"></a>

### درب · /ImportDarbTolls

[/ImportDarbTolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importdarbtolls) · [تعريف المدخل L888](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:888>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← درب | /ImportDarbTolls | [القائمة L1487](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1487>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportDarbTolls | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportDarb/import-darb.routes.ts:5>) | [ImportDarbComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportDarb/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importfines"></a>

### المخالفات · /ImportFines

[/ImportFines](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importfines) · [تعريف المدخل L895](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:895>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← المخالفات | /ImportFines | [القائمة L1488](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1488>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportFines | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportFines/import-fines.routes.ts:5>) | [ImportFineComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportFines/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importstaff"></a>

### الموظفين · /ImportStaff

[/ImportStaff](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importstaff) · [تعريف المدخل L902](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:902>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الموظفين | /ImportStaff | [القائمة L1489](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1489>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportStaff | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportStaff/import-staff.routes.ts:5>) | [ImportStaffComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportStaff/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importsuppliers"></a>

### الموردين · /ImportSuppliers

[/ImportSuppliers](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importsuppliers) · [تعريف المدخل L909](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:909>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الموردين | /ImportSuppliers | [القائمة L1490](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1490>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportSuppliers | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportSuppliers/import-suppliers.routes.ts:5>) | [ImportSupplierComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportSuppliers/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importindividualpartner"></a>

### شريك فردي · /ImportIndividualPartner

[/ImportIndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importindividualpartner) · [تعريف المدخل L916](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:916>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← شريك فردي | /ImportIndividualPartner | [القائمة L1494](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1494>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportIndividualPartner | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportIndividualPartner/import-individual-partner.routes.ts:5>) | [ImportIndividualPartnerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportIndividualPartner/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importcompanies"></a>

### الشركات · /ImportCompanies

[/ImportCompanies](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importcompanies) · [تعريف المدخل L923](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:923>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الشركات | /ImportCompanies | [القائمة L1498](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1498>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportCompanies | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportCompanies/import-companies.routes.ts:5>) | [ImportCompaniesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportCompanies/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importcustomers"></a>

### العملاء · /ImportCustomers

[/ImportCustomers](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importcustomers) · [تعريف المدخل L930](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:930>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← العملاء | /ImportCustomers | [القائمة L1502](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1502>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportCustomers | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportCustomers/import-customers.routes.ts:5>) | [ImportCustomerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportCustomers/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importassets"></a>

### استيراد الأصول · /ImportAssets

[/ImportAssets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importassets) · [تعريف المدخل L937](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:937>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← الأصول | /ImportAssets | [القائمة L1506](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1506>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportAssets | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportAssets/import-assets.routes.ts:5>) | [ImportAssetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportAssets/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importitems"></a>

### العناصر · /ImportItems

[/ImportItems](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importitems) · [تعريف المدخل L944](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:944>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← العناصر | /ImportItems | [القائمة L1507](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1507>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportItems | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportItems/import-items.routes.ts:5>) | [ImportItemComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportItems/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importrentalagreements"></a>

### اتفاقيات التأجير · /ImportRentalAgreements

[/ImportRentalAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importrentalagreements) · [تعريف المدخل L951](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:951>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير | /ImportRentalAgreements | [القائمة L1508](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1508>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportRentalAgreements | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportRentalAgreements/import-rental-agreements.routes.ts:5>) | [ImportRentalAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportRentalAgreements/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importclosedrentalagreements"></a>

### اتفاقيات التأجير المغلقة · /ImportClosedRentalAgreements

[/ImportClosedRentalAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importclosedrentalagreements) · [تعريف المدخل L958](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:958>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير المغلقة | /ImportClosedRentalAgreements | [القائمة L1512](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1512>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportClosedRentalAgreements | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportClosedRentalAgreements/import-closed-rental-agreements.routes.ts:5>) | [ImportClosedRentalAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportClosedRentalAgreements/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importleaseagreements"></a>

### اتفاقيات التأجير التمويلي · /ImportLeaseAgreements

[/ImportLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importleaseagreements) · [تعريف المدخل L965](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:965>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير التمويلي | /ImportLeaseAgreements | [القائمة L1516](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1516>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportLeaseAgreements | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportLeaseAgreements/import-lease-agreements.routes.ts:5>) | [ImportLeaseAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportLeaseAgreements/components/list/list.component.ts>) | — | مفتوح |

<a id="area-importclosedleaseagreements"></a>

### اتفاقيات التأجير التمويلي المغلقة · /ImportClosedLeaseAgreements

[/ImportClosedLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-importclosedleaseagreements) · [تعريف المدخل L972](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:972>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← استيراد البيانات ← اتفاقيات التأجير التمويلي المغلقة | /ImportClosedLeaseAgreements | [القائمة L1520](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1520>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ImportClosedLeaseAgreements | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportClosedLeaseAgreements/import-closed-lease-agreements.routes.ts:5>) | [ImportClosedLeaseAgreementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataImport/ImportClosedLeaseAgreements/components/list/list.component.ts>) | — | مفتوح |

<a id="area-branch"></a>

### الفروع · /Branch

[/Branch](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-branch) · [تعريف المدخل L979](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:979>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/USER_BRANCH_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الفروع | /Branch | [القائمة L1369](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1369>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Branch | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Branches/branch.routes.ts:7>) | [BranchesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Branches/components/list/list.component.ts>) | — | مفتوح |

<a id="area-checklistitem"></a>

### بنود الفحص · /ChecklistItem

[/ChecklistItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-checklistitem) · [تعريف المدخل L986](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:986>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← قائمة التحقق | /ChecklistItem | [القائمة L1416](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1416>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChecklistItem | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ChecklistItem/checklistitem.routes.ts:5>) | [ChecklistItemsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ChecklistItem/components/list/list.component.ts>) | — | مفتوح |

<a id="area-changevoucherno"></a>

### Change Voucher No · /ChangeVoucherNo

[/ChangeVoucherNo](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-changevoucherno) · [تعريف المدخل L993](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:993>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ChangeVoucherNo | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/changeVoucherNo/changeVoucherNo.routes.ts:5>) | [ChangeVoucherNoComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/changeVoucherNo/components/list/list.component.ts>) | — | مفتوح |

<a id="area-contactgroup"></a>

### مجموعات جهات الاتصال · /ContactGroup

[/ContactGroup](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-contactgroup) · [تعريف المدخل L1000](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1000>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← مجموعات الاتصال | /ContactGroup | [القائمة L1390](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1390>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ContactGroup | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ContactGroups/contactgroup.routes.ts:5>) | [ContactGroupsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ContactGroups/components/list/list.component.ts>) | — | مفتوح |

<a id="area-costcenter"></a>

### مراكز التكلفة · /CostCenter

[/CostCenter](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-costcenter) · [تعريف المدخل L1007](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1007>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/FINANCIAL_SETTINGS_LIST_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← مراكز التكلفة | /CostCenter | [القائمة L1158](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1158>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CostCenter | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CostCenters/costcenter.routes.ts:5>) | [CostCentersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CostCenters/components/list/list.component.ts>) | — | مفتوح |

<a id="area-currency"></a>

### العملات · /Currency

[/Currency](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-currency) · [تعريف المدخل L1014](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1014>) · [الدليل](../CURRENCY_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← العملات | /Currency | [القائمة L1152](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1152>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Currency | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/currency.routes.ts:5>) | [CurrenciesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/components/list/list.component.ts>) | — | مفتوح |

<a id="area-exchangerate"></a>

### Exchange Rate · /ExchangeRate

[/ExchangeRate](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-exchangerate) · [تعريف المدخل L1021](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1021>) · [الدليل](../CURRENCY_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← Exchange Rate | /ExchangeRate | [القائمة L1153](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1153>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ExchangeRate | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/exchange-rate.routes.ts:5>) | [CurrencyRatesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/components/rates/rates.component.ts>) | — | مفتوح |
| /ExchangeRate/:currencyId | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/exchange-rate.routes.ts:11>) | [CurrencyRatesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Currencies/components/rates/rates.component.ts>) | — | مفتوح |

<a id="area-currencyrevaluation"></a>

### تقييم العملات · /CurrencyRevaluation

[/CurrencyRevaluation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-currencyrevaluation) · [تعريف المدخل L1028](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1028>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← تقييم العملات | /CurrencyRevaluation | [القائمة L1154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1154>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CurrencyRevaluation | واجهة | [المسار L4](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/CurrencyRevaluation/currency-revaluation.routes.ts:4>) | [CurrencyRevaluationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/CurrencyRevaluation/components/workspace/currency-revaluation.component.ts>) | — | مفتوح |

<a id="area-country"></a>

### الدول · /Country

[/Country](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-country) · [تعريف المدخل L1035](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1035>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الدول | /Country | [القائمة L1370](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1370>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Country | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Countries/country.routes.ts:5>) | [CountriesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Countries/components/list/list.component.ts>) | — | مفتوح |

<a id="area-sponsership"></a>

### الكفالات · /SponserShip

[/SponserShip](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-sponsership) · [تعريف المدخل L1042](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1042>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الرعايات | /SponserShip | [القائمة L1371](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1371>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SponserShip | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/SponserShips/sponsership.routes.ts:5>) | [SponserShipsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/SponserShips/components/list/list.component.ts>) | — | مفتوح |

<a id="area-customerproject"></a>

### مشروعات العملاء · /CustomerProject

[/CustomerProject](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerproject) · [تعريف المدخل L1049](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1049>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← مشاريع العملاء | /CustomerProject | [القائمة L1394](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1394>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerProject | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomerProjects/CustomerProject/customerproject.routes.ts:5>) | [CustomerProjectsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomerProjects/CustomerProject/components/list/list.component.ts>) | — | مفتوح |

<a id="area-customerrequest"></a>

### طلبات العملاء · /CustomerRequest

[/CustomerRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerrequest) · [تعريف المدخل L1056](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1056>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← طلبات العملاء | /CustomerRequest | [القائمة L1386](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1386>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerRequest | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomerRequests/customerrequest.routes.ts:5>) | [CustomerRequestsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomerRequests/components/list/list.component.ts>) | — | مفتوح |

<a id="area-customlookup"></a>

### القوائم المخصصة · /CustomLookup

[/CustomLookup](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customlookup) · [تعريف المدخل L1063](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1063>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_CATALOGS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← عمليات البحث المخصصة | /CustomLookup | [القائمة L1417](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1417>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomLookup | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomLookups/customlookup.routes.ts:5>) | [CustomLookupsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/CustomLookups/components/list/list.component.ts>) | — | مفتوح |

<a id="area-industry"></a>

### الصناعات · /Industry

[/Industry](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-industry) · [تعريف المدخل L1070](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1070>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← الشركة والبيانات الأساسية ← الصناعات | /Industry | [القائمة L1372](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1372>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Industry | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Industries/industry.routes.ts:5>) | [IndustriesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Industries/components/list/list.component.ts>) | — | مفتوح |

<a id="area-language"></a>

### اللغات · /Language

[/Language](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-language) · [تعريف المدخل L1077](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1077>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← اللغات | /Language | [القائمة L1452](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1452>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Language/texts | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Languages/language.routes.ts:6>) | [LanguageTextsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Languages/components/texts/texts.component.ts>) | — | مفتوح |
| /Language | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Languages/language.routes.ts:11>) | [LanguagesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Languages/components/list/list.component.ts>) | — | مفتوح |

<a id="area-paymentmethod"></a>

### طرق الدفع · /PaymentMethod

[/PaymentMethod](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-paymentmethod) · [تعريف المدخل L1084](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1084>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/FINANCIAL_SETTINGS_LIST_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← طرق الدفع | /PaymentMethod | [القائمة L1157](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1157>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaymentMethod | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/PaymentMethods/paymentmethod.routes.ts:5>) | [PaymentMethodsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/PaymentMethods/components/list/list.component.ts>) | — | مفتوح |

<a id="area-replacementreason"></a>

### أسباب الاستبدال · /ReplacementReason

[/ReplacementReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-replacementreason) · [تعريف المدخل L1091](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1091>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب الاستبدال | /ReplacementReason | [القائمة L1425](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1425>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ReplacementReason | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ReplacementReasons/replacementreason.routes.ts:5>) | [ReplacementReasonsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ReplacementReasons/components/list/list.component.ts>) | — | مفتوح |

<a id="area-role"></a>

### الأدوار والصلاحيات · /Role

[/Role](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-role) · [تعريف المدخل L1098](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1098>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ROLE_WORKSPACE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← الأدوار والصلاحيات | /Role | [القائمة L1451](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1451>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Role | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/role.routes.ts:10>) | [RolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/components/list/list.component.ts>) | — | مفتوح |
| /Role/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/role.routes.ts:11>) | [RolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/components/list/list.component.ts>) | — | مفتوح |
| /Role/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/role.routes.ts:12>) | [RolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/components/list/list.component.ts>) | — | مفتوح |
| /Role/view/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/role.routes.ts:13>) | [RolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/components/list/list.component.ts>) | — | مفتوح |
| /Role/edit/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/role.routes.ts:14>) | [RolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Roles/components/list/list.component.ts>) | — | مفتوح |

<a id="area-saleorigin"></a>

### أصول المبيعات · /SaleOrigin

[/SaleOrigin](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-saleorigin) · [تعريف المدخل L1105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1105>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← العملاء والتواصل ← أصول المبيعات | /SaleOrigin | [القائمة L1398](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1398>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SaleOrigin | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/SaleOrigins/SaleOrigin/saleorigin.routes.ts:7>) | [SaleOriginsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/SaleOrigins/SaleOrigin/components/list/list.component.ts>) | — | مفتوح |

<a id="area-user"></a>

### المستخدمون · /User

[/User](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-user) · [تعريف المدخل L1112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1112>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/USERS_COMPLETION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← المستخدمين | /User | [القائمة L1450](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1450>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /User | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/user.routes.ts:8>) | [UsersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/components/list/list.component.ts>) | — | مفتوح |
| /User/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/user.routes.ts:12>) | [UserDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/components/details/details.component.ts>) | — | مفتوح |
| /User/create | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/user.routes.ts:17>) | [UserDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Users/components/details/details.component.ts>) | — | مفتوح |

<a id="area-vehiclenotreadyreason"></a>

### أسباب عدم جاهزية المركبة · /VehicleNotReadyReason

[/VehicleNotReadyReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehiclenotreadyreason) · [تعريف المدخل L1119](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1119>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب عدم جاهزية المركبة | /VehicleNotReadyReason | [القائمة L1421](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1421>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleNotReadyReason | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/VehicleNotReadyReasons/vehiclenotreadyreason.routes.ts:5>) | [VehicleNotReadyReasonsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/VehicleNotReadyReasons/components/list/list.component.ts>) | — | مفتوح |

<a id="area-voucherreason"></a>

### أسباب المستندات · /VoucherReason

[/VoucherReason](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-voucherreason) · [تعريف المدخل L1126](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1126>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md) · [الوصول](../Authorization/ADMINISTRATIVE_DEFINITIONS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← التشغيل والقوائم المساعدة ← أسباب القسيمة | /VoucherReason | [القائمة L1429](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1429>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VoucherReason | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/VoucherReasons/voucherreason.routes.ts:5>) | [VoucherReasonsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/VoucherReasons/components/list/list.component.ts>) | — | مفتوح |

<a id="area-approvaldocuments"></a>

### مستندات الموافقة · /ApprovalDocuments

[/ApprovalDocuments](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-approvaldocuments) · [تعريف المدخل L1133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1133>) · [الدليل](../ERP_APPROVAL_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← Approval Documents | /ApprovalDocuments | [القائمة L1454](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1454>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ApprovalDocuments | واجهة | [المسار L1133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1133>) | [ApprovalDocumentsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/approval-documents/approval-documents.component.ts>) | — | مفتوح |

<a id="area-settings"></a>

### إعدادات الشركة · /Settings

[/Settings](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-settings) · [تعريف المدخل L1140](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1140>) · [الدليل](../SETTINGS_CONSUMPTION_IMPACT_ANALYSIS.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← الإعدادات | /Settings | [القائمة L1453](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1453>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Settings | مكوّن أب | [المسار L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:58>) | [SettingsLayoutComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/settings-layout/settings-layout.component.ts>) | — | مفتوح |
| /Settings/common | واجهة | [المسار L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:65>) | [CommonComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/common/common.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| /Settings/profile | واجهة | [المسار L73](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:73>) | [ProfileComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/profile/profile.component.ts>) | [profile](SETTINGS_MASTER_MATRIX.md#set-profile) | مفتوح |
| /Settings/holidaysSetting | واجهة | [المسار L81](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:81>) | [HolidaysSettingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/holidays-setting/holidays-setting.component.ts>) | [holidaysSetting](SETTINGS_MASTER_MATRIX.md#set-holidayssetting) | مفتوح |
| /Settings/documentNumber | واجهة | [المسار L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:89>) | [DocumentNumberComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/document-number/document-number.component.ts>) | [documentNumber](SETTINGS_MASTER_MATRIX.md#set-documentnumber) | مفتوح |
| /Settings/userManagement | واجهة | [المسار L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:97>) | [UserManagementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/user-management/user-management.component.ts>) | [userManagement](SETTINGS_MASTER_MATRIX.md#set-usermanagement) | مفتوح |
| /Settings/eSalik | واجهة | [المسار L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:105>) | [ESalikComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/e-salik/e-salik.component.ts>) | [eSalik](SETTINGS_MASTER_MATRIX.md#set-esalik) | مفتوح |
| /Settings/eDarb | واجهة | [المسار L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:113>) | [EDarbComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/e-darb/e-darb.component.ts>) | [eDarb](SETTINGS_MASTER_MATRIX.md#set-edarb) | مفتوح |
| /Settings/directDebitAuthorizationSetting | واجهة | [المسار L121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:121>) | [DDAComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/dda/dda.component.ts>) | [directDebitAuthorizationSetting](SETTINGS_MASTER_MATRIX.md#set-directdebitauthorizationsetting) | مفتوح |
| /Settings/limousineSettings | واجهة | [المسار L127](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:127>) | [LimousineComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/limousine/limousine.component.ts>) | [limousineSettings](SETTINGS_MASTER_MATRIX.md#set-limousinesettings) | مفتوح |
| /Settings/emailSmtp | واجهة | [المسار L135](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:135>) | [EmailSmtpSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/email-smtp-settings/email-smtp-settings.component.ts>) | [emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) | مفتوح |
| /Settings/notificationsSettingsModel | واجهة | [المسار L141](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:141>) | [NotificationsSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/notifications/notifications.component.ts>) | [notificationsSettingsModel](SETTINGS_MASTER_MATRIX.md#set-notificationssettingsmodel) | مفتوح |
| /Settings/paymentGatewaySetting | واجهة | [المسار L149](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:149>) | [PaymentGatewaySettingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/payment-gateway-setting/payment-gateway-setting.component.ts>) | [paymentGatewaySetting](SETTINGS_MASTER_MATRIX.md#set-paymentgatewaysetting) | مفتوح |
| /Settings/approvalLevel | واجهة | [المسار L157](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:157>) | [ApprovalsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/approvals/approvals.component.ts>) | [approvalLevel](SETTINGS_MASTER_MATRIX.md#set-approvallevel) | مفتوح |
| /Settings/vehicleExpenses | واجهة | [المسار L165](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:165>) | [VehicleExpenseSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/vehicle-expense-settings/vehicle-expense-settings.component.ts>) | [vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) | مفتوح |
| /Settings/workshopSetting | واجهة | [المسار L171](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:171>) | [WorkshopSettingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/workshop/workshop.component.ts>) | [workshopSetting](SETTINGS_MASTER_MATRIX.md#set-workshopsetting) | مفتوح |
| /Settings/finesSettings | واجهة | [المسار L179](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:179>) | [FinesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/fines/fines.component.ts>) | [finesSettings](SETTINGS_MASTER_MATRIX.md#set-finessettings) | مفتوح |
| /Settings/chargeSettings | واجهة | [المسار L187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:187>) | [ChargesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/charges/charges.component.ts>) | [chargeSettings](SETTINGS_MASTER_MATRIX.md#set-chargesettings) | مفتوح |
| /Settings/brokerSetting | واجهة | [المسار L195](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:195>) | [BrokerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/broker/broker.component.ts>) | [brokerSetting](SETTINGS_MASTER_MATRIX.md#set-brokersetting) | مفتوح |
| /Settings/nationIDFormat | واجهة | [المسار L203](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:203>) | [NationIDFormatComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/nation-id-format/nation-idformat.component.ts>) | [nationIDFormat](SETTINGS_MASTER_MATRIX.md#set-nationidformat) | مفتوح |
| /Settings/hrmSetting | واجهة | [المسار L211](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:211>) | [HrmComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/hrm/hrm.component.ts>) | [hrmSetting](SETTINGS_MASTER_MATRIX.md#set-hrmsetting) | مفتوح |
| /Settings/apiKeySetting | واجهة | [المسار L216](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:216>) | [ApiKeyComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/api-key/api-key.component.ts>) | [apiKeySetting](SETTINGS_MASTER_MATRIX.md#set-apikeysetting) | مفتوح |
| /Settings/enterpriseDashboard | واجهة | [المسار L224](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:224>) | [EnterpriseDashboardComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/enterprise-dashboard/enterprise-dashboard.component.ts>) | [enterpriseDashboard](SETTINGS_MASTER_MATRIX.md#set-enterprisedashboard) | مفتوح |
| /Settings/agreementDocument | واجهة | [المسار L230](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:230>) | [AgreementDocumentComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/agreement-document/agreement-document.component.ts>) | [agreementDocument](SETTINGS_MASTER_MATRIX.md#set-agreementdocument) | مفتوح |
| /Settings/formsAndFields | واجهة | [المسار L238](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:238>) | [FormsAndFieldsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/forms-and-fields/forms-and-fields.component.ts>) | [formsAndFields](SETTINGS_MASTER_MATRIX.md#set-formsandfields) | مفتوح |
| /Settings/fields | واجهة | [المسار L246](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:246>) | [FieldsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/fields/fields.component.ts>) | [fields](SETTINGS_MASTER_MATRIX.md#set-fields) | مفتوح |
| /Settings/costCenters | واجهة | [المسار L254](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:254>) | [CostCentersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/cost-centers/cost-centers.component.ts>) | [costCenters](SETTINGS_MASTER_MATRIX.md#set-costcenters) | مفتوح |
| /Settings/equipment | واجهة | [المسار L262](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:262>) | [EquipmentComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/components/equipment/equipment.component.ts>) | [equipment](SETTINGS_MASTER_MATRIX.md#set-equipment) | مفتوح |
| /Settings | تحويل | [المسار L270](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/Settings/settings.routes.ts:270>) | إلى common | — | مفتوح |

<a id="area-account"></a>

### دليل الحسابات · /Account

[/Account](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-account) · [تعريف المدخل L1147](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1147>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_CHART_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← دليل الحسابات | /Account | [القائمة L1163](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1163>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Account | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Account/account.routes.ts:9>) | [AccountsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Account/components/list/list.component.ts>) | — | مفتوح |
| /Account/details/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Account/account.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Account/components/details/details.component.ts>) | — | مفتوح |

<a id="area-bank"></a>

### الحسابات البنكية · /Bank

[/Bank](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bank) · [تعريف المدخل L1154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1154>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_ACCOUNTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← حسابات البنك | /Bank | [القائمة L1072](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1072>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Bank | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Bank/bank.routes.ts:5>) | [BanksComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Bank/components/list/list.component.ts>) | — | مفتوح |

<a id="area-pdcreceivable"></a>

### الشيكات الواردة · /PDCReceivable

[/PDCReceivable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcreceivable) · [تعريف المدخل L1161](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1161>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/RECEIVABLE_CHEQUES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← الشيك المستحقة | /PDCReceivable | [القائمة L1078](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1078>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PDCReceivable | مكوّن أب | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts:8>) | [PDCReceivablesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/components/list/list.component.ts>) | — | مفتوح |
| /PDCReceivable/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts:11>) | [PDCReceivableDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts>) | — | مفتوح |
| /PDCReceivable/view/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts:12>) | [PDCReceivableDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts>) | — | مفتوح |
| /PDCReceivable/edit/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts:13>) | [PDCReceivableDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/components/details/details.component.ts>) | — | مفتوح |
| /PDCReceivable/details/:id | تحويل | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesReceivables/pdc-receivable.routes.ts:14>) | إلى view/:id | — | مفتوح |

<a id="area-pdcpayable"></a>

### الشيكات الصادرة · /PDCPayable

[/PDCPayable](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-pdcpayable) · [تعريف المدخل L1168](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1168>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/PAYABLE_CHEQUES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← الشيك الدائنة | /PDCPayable | [القائمة L1084](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1084>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PDCPayable | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesPayables/pdc-payable.routes.ts:5>) | [PDCPayablesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ChequesPayables/components/list/list.component.ts>) | — | مفتوح |

<a id="area-cardtransactionbanktransfer"></a>

### تسويات البطاقات · /CardTransactionBankTransfer

[/CardTransactionBankTransfer](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cardtransactionbanktransfer) · [تعريف المدخل L1175](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1175>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANKING_VOUCHERS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← تحويلات بطاقات البنك | /CardTransactionBankTransfer | [القائمة L1108](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1108>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CardTransactionBankTransfer/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts:8>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/components/details/details.component.ts>) | — | مفتوح |
| /CardTransactionBankTransfer/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts:9>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/components/details/details.component.ts>) | — | مفتوح |
| /CardTransactionBankTransfer/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/components/details/details.component.ts>) | — | مفتوح |
| /CardTransactionBankTransfer/details/:id | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts:11>) | إلى view/:id | — | مفتوح |
| /CardTransactionBankTransfer | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/cardtransactionbanktransfer.routes.ts:12>) | [CardTransactionBankTransfersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Card Transactions Bank Transfers/CardTransactionBankTransfer/components/list/list.component.ts>) | — | مفتوح |

<a id="area-cardtransactionbanktransferdetail"></a>

### Card Transaction Bank Transfer Detail · /CardTransactionBankTransferDetail

[/CardTransactionBankTransferDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cardtransactionbanktransferdetail) · [تعريف المدخل L1182](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1182>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CardTransactionBankTransferDetail | تحويل | [المسار L1186](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1186>) | إلى /CardTransactionBankTransfer | — | مفتوح |
| /CardTransactionBankTransferDetail/** | تحويل | [المسار L1187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1187>) | إلى /CardTransactionBankTransfer | — | مفتوح |

<a id="area-customerdeposit"></a>

### ودائع العملاء · /CustomerDeposit

[/CustomerDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-customerdeposit) · [تعريف المدخل L1190](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1190>) · [الدليل](../CUSTOMER_DEPOSITS_FEATURE_REVIEW.md) · [الوصول](../Authorization/CUSTOMER_DEPOSIT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← الإيداعات | /CustomerDeposit | [القائمة L956](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:956>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CustomerDeposit | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CustomerDeposit/customerdeposit.routes.ts:7>) | [CustomerDepositsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CustomerDeposit/components/list/list.component.ts>) | — | مفتوح |

<a id="area-cashdeposit"></a>

### الإيداعات النقدية · /CashDeposit

[/CashDeposit](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashdeposit) · [تعريف المدخل L1196](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1196>) · [الدليل](../CASH_DEPOSITS_FEATURE_REVIEW.md) · [الوصول](../Authorization/BANKING_VOUCHERS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← إيداعات النقد | /CashDeposit | [القائمة L1102](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1102>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CashDeposit/create | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/cashdeposit.routes.ts:9>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/components/details/details.component.ts>) | — | مفتوح |
| /CashDeposit/view/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/cashdeposit.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/components/details/details.component.ts>) | — | مفتوح |
| /CashDeposit/edit/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/cashdeposit.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/components/details/details.component.ts>) | — | مفتوح |
| /CashDeposit/details/:id | تحويل | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/cashdeposit.routes.ts:12>) | إلى view/:id | — | مفتوح |
| /CashDeposit | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/cashdeposit.routes.ts:13>) | [CashDepositsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Cash Deposits/CashDeposit/components/list/list.component.ts>) | — | مفتوح |

<a id="area-companypartner"></a>

### الشركات · /CompanyPartner

[/CompanyPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-companypartner) · [تعريف المدخل L1203](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1203>) · [الدليل](../COMPANY_INDIVIDUAL_REVIEW_NOTES_ASSESSMENT.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← الشركات | /CompanyPartner | [القائمة L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:22>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CompanyPartner | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts:6>) | [CompanyPartnersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/components/list/list.component.ts>) | — | مفتوح |
| /CompanyPartner/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts>) | — | مفتوح |
| /CompanyPartner/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts>) | — | مفتوح |
| /CompanyPartner/view/:id | واجهة | [المسار L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts:22>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts>) | — | مفتوح |
| /CompanyPartner/edit/:id | واجهة | [المسار L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/companypartner.routes.ts:28>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Companies/CompanyPartner/components/details/details.component.ts>) | — | مفتوح |

<a id="area-individualpartner"></a>

### الأفراد · /IndividualPartner

[/IndividualPartner](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-individualpartner) · [تعريف المدخل L1210](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1210>) · [الدليل](../INDIVIDUAL_PARTNER_ANGULAR21_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← الأفراد | /IndividualPartner | [القائمة L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:16>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IndividualPartner | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts:6>) | [IndividualPartnersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/components/list/list.component.ts>) | — | مفتوح |
| /IndividualPartner/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts>) | — | مفتوح |
| /IndividualPartner/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts>) | — | مفتوح |
| /IndividualPartner/view/:id | واجهة | [المسار L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts:22>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts>) | — | مفتوح |
| /IndividualPartner/edit/:id | واجهة | [المسار L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/individualpartner.routes.ts:28>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/Individual/IndividualPartner/components/details/details.component.ts>) | — | مفتوح |

<a id="area-debtcollection"></a>

### تحصيل الديون · /DebtCollection

[/DebtCollection](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-debtcollection) · [تعريف المدخل L1217](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1217>) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تحصيل الديون | /DebtCollection | [القائمة L52](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:52>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DebtCollection | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/debtCollection/debtCollection.routes.ts:5>) | [DebtCollectionReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/debtCollection/components/report/report.component.ts>) | — | مفتوح |

<a id="area-followupreport"></a>

### تقرير المتابعة · /followUpReport

[/followUpReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-followupreport) · [تعريف المدخل L1224](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1224>) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تقرير المتابعة | /followUpReport | [القائمة L58](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:58>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /followUpReport | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/followUpReport/followUpReport.routes.ts:5>) | [FollowUpReportListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/followUpReport/components/list/list.component.ts>) | — | مفتوح |

<a id="area-balancessummary"></a>

### ملخص أرصدة العملاء · /BalancesSummary

[/BalancesSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancessummary) · [تعريف المدخل L1231](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1231>) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← ملخص الأرصدة | /BalancesSummary | [القائمة L34](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:34>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalancesSummary | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/BalancesSummary/balances-summary.routes.ts:5>) | [BalancesSummaryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/BalancesSummary/components/list/list.component.ts>) | — | مفتوح |

<a id="area-receivableageanalysis"></a>

### أعمار ذمم العملاء · /ReceivableAgeAnalysis

[/ReceivableAgeAnalysis](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receivableageanalysis) · [تعريف المدخل L1238](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1238>) · [سياق الوحدة](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/AGE_ANALYSIS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← تحليل أعمار الحسابات المستحقة | /ReceivableAgeAnalysis | [القائمة L40](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:40>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ReceivableAgeAnalysis | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/ReceivableAgeAnalysis/receivable-age-analysis.routes.ts:5>) | [ReceivableAgeAnalysisComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/ReceivableAgeAnalysis/components/list/list.component.ts>) | — | مفتوح |

<a id="area-statementofaccount"></a>

### كشف حساب العميل · /StatementOfAccount

[/StatementOfAccount](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-statementofaccount) · [تعريف المدخل L1245](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1245>) · [الدليل](../CUSTOMER_STATEMENT_CURRENT_STATE.md) · [الوصول](../Authorization/PARTNER_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| العملاء ← كشف حساب العملاء | /StatementOfAccount | [القائمة L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:28>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StatementOfAccount | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/StatementOfAccount/statementofaccount.routes.ts:5>) | [CustomerStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Customers/StatementOfAccount/components/list/list.component.ts>) | — | مفتوح |

<a id="area-processpayroll"></a>

### معالجة الرواتب · /ProcessPayroll

[/ProcessPayroll](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processpayroll) · [تعريف المدخل L1252](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1252>) · [الدليل](../HRM_PAYROLL_CALCULATION_CONTRACT_FREEZE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة الرواتب | /ProcessPayroll | [القائمة L749](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:749>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessPayroll | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/PayrollProcess/payroll-process.routes.ts:8>) | [PayrollProcessComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/PayrollProcess/components/process/payroll-process.component.ts>) | — | مفتوح |

<a id="area-hrm-reports"></a>

### تقرير · /HRM/Reports

[/HRM/Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrm-reports) · [تعريف المدخل L1257](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1257>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← تقارير الموارد البشرية ← تقرير | /HRM/Reports | [القائمة L821](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:821>) |
| الموارد البشرية ← تقارير الموارد البشرية ← تقرير ساعات السائقين | /HRM/Reports/DriverTimeSheet | [القائمة L822](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:822>) |
| التقارير ← الموظفون والسائقون ← تقرير ساعات السائقين | /HRM/Reports/DriverTimeSheet | [القائمة L1353](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1353>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /HRM/Reports | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Reports/reports.routes.ts:6>) | [PayrollsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Reports/components/payrolls-report.component.ts>) | — | مفتوح |
| /HRM/Reports/DriverTimeSheet | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Reports/reports.routes.ts:7>) | [DriverTimeSheetReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Reports/components/driver-time-sheet-report.component.ts>) | — | مفتوح |

<a id="area-processedpayrolls"></a>

### مسيرات الرواتب المحفوظة · /ProcessedPayrolls

[/ProcessedPayrolls](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processedpayrolls) · [تعريف المدخل L1262](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1262>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← مسيرات الرواتب المحفوظة | /ProcessedPayrolls | [القائمة L759](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:759>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessedPayrolls | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/Payrolls/payrolls.routes.ts:5>) | [PayrollsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/Payrolls/components/list/list.component.ts>) | — | مفتوح |

<a id="area-processleavesalary"></a>

### معالجة راتب الموظف خارج العمل · /ProcessLeaveSalary

[/ProcessLeaveSalary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-processleavesalary) · [تعريف المدخل L1267](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1267>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة راتب الموظف خارج العمل | /ProcessLeaveSalary | [القائمة L754](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:754>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /ProcessLeaveSalary | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/leaveSalaryPayrollProcess/leave-salary-payroll-process.routes.ts:9>) | [PayrollProcessComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/PayrollProcess/components/process/payroll-process.component.ts>) | — | مفتوح |

<a id="area-finalsettlementprocess"></a>

### معالجة التسوية النهائية · /FinalSettlementProcess

[/FinalSettlementProcess](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-finalsettlementprocess) · [تعريف المدخل L1273](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1273>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← معالجة التسوية النهائية | /FinalSettlementProcess | [القائمة L764](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:764>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FinalSettlementProcess | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/FinalSettlementProcess/final-settlement-process.routes.ts:6>) | [FinalSettlementProcessComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/FinalSettlementProcess/components/process/final-settlement-process.component.ts>) | — | مفتوح |

<a id="area-payslips"></a>

### قسائم الرواتب · /PaySlips

[/PaySlips](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payslips) · [تعريف المدخل L1279](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1279>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الرواتب ← قسائم الرواتب | /PaySlips | [القائمة L769](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:769>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaySlips | واجهة | [المسار L3](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/PaySlips/pay-slips.routes.ts:3>) | [PaySlipsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/PaySlips/components/list/pay-slips.component.ts>) | — | مفتوح |

<a id="area-attendance"></a>

### الحضور والانصراف · /Attendance

[/Attendance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-attendance) · [تعريف المدخل L1284](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1284>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← الحضور والانصراف | /Attendance | [القائمة L790](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:790>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Attendance | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts:7>) | [AttendancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts>) | — | مفتوح |
| /Attendance/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts:8>) | [AttendancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts>) | — | مفتوح |
| /Attendance/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts:9>) | [AttendancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts>) | — | مفتوح |
| /Attendance/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts:10>) | [AttendancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts>) | — | مفتوح |
| /Attendance/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/attendance.routes.ts:11>) | [AttendancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Attendance/components/list/list.component.ts>) | — | مفتوح |

<a id="area-deduction"></a>

### الاستقطاعات · /Deduction

[/Deduction](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-deduction) · [تعريف المدخل L1291](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1291>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الاستقطاعات ← الاستقطاعات | /Deduction | [القائمة L811](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:811>) |
| الموارد البشرية ← الاستقطاعات ← إنشاء خصم | /Deduction/create | [القائمة L812](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:812>) |
| الموارد البشرية ← الاستقطاعات ← استيراد الخصومات | /Deduction/import | [القائمة L813](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:813>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Deduction | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:7>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |
| /Deduction/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:8>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |
| /Deduction/import | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:9>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |
| /Deduction/view/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:10>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |
| /Deduction/edit/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:11>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |
| /Deduction/details/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/deduction.routes.ts:12>) | [DeductionsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Deductions/Deduction/components/list/list.component.ts>) | — | مفتوح |

<a id="area-holiday"></a>

### العطلات · /Holiday

[/Holiday](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-holiday) · [تعريف المدخل L1298](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1298>) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← تقويم العطلات | /Holiday | [القائمة L781](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:781>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Holiday | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts:5>) | [HolidaysComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts>) | — | مفتوح |
| /Holiday/create | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts:6>) | [HolidaysComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts>) | — | مفتوح |
| /Holiday/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts:7>) | [HolidaysComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts>) | — | مفتوح |
| /Holiday/edit/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/holiday.routes.ts:8>) | [HolidaysComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Holidays/Holiday/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leave"></a>

### الإجازات · /Leave

[/Leave](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leave) · [تعريف المدخل L1305](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1305>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← لوحة الإجازات | /Leave/dashboard | [القائمة L777](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:777>) |
| الموارد البشرية ← الإجازات ← الإجازات | /Leave | [القائمة L778](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:778>) |
| الموارد البشرية ← الإجازات ← إنشاء إجازة | /Leave/create | [القائمة L779](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:779>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Leave | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:10>) | [LeavesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/components/list/list.component.ts>) | — | مفتوح |
| /Leave/view/:id | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:15>) | [LeaveDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts>) | — | مفتوح |
| /Leave/create | واجهة | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:21>) | [LeaveDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts>) | — | مفتوح |
| /Leave/edit/:id | واجهة | [المسار L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:27>) | [LeaveDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/components/details/details.component.ts>) | — | مفتوح |
| /Leave/details/:id | تحويل | [المسار L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:28>) | إلى view/:id | — | مفتوح |
| /Leave/dashboard | واجهة | [المسار L29](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/leave.routes.ts:29>) | [LeaveDashboardComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/Leave/components/dashboard/dashboard.component.ts>) | — | مفتوح |

<a id="area-leavetype"></a>

### أنواع الإجازات · /LeaveType

[/LeaveType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leavetype) · [تعريف المدخل L1312](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1312>) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الإجازات ← أنواع الإجازات | /LeaveType | [القائمة L780](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:780>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaveType | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts:5>) | [LeaveTypeListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts>) | — | مفتوح |
| /LeaveType/create | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts:6>) | [LeaveTypeListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts>) | — | مفتوح |
| /LeaveType/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts:7>) | [LeaveTypeListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts>) | — | مفتوح |
| /LeaveType/edit/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/leavetype.routes.ts:8>) | [LeaveTypeListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Leaves/LeaveType/components/list/list.component.ts>) | — | مفتوح |

<a id="area-overtime"></a>

### معالجة العمل الإضافي · /Overtime

[/Overtime](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-overtime) · [تعريف المدخل L1319](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1319>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← العمل الإضافي ← معالجة العمل الإضافي | /Overtime | [القائمة L803](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:803>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Overtime | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts:9>) | [OvertimesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/components/list/list.component.ts>) | — | مفتوح |
| /Overtime/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts>) | — | مفتوح |
| /Overtime/view/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts>) | — | مفتوح |
| /Overtime/edit/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts>) | — | مفتوح |
| /Overtime/details/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/overtime.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Overtimes/Overtime/components/details/details.component.ts>) | — | مفتوح |

<a id="area-shift"></a>

### الورديات · /Shift

[/Shift](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-shift) · [تعريف المدخل L1326](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1326>) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/FLEET_WORKSHOP_HRM_DEFINITIONS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← الحضور والانصراف ← الورديات | /Shift | [القائمة L789](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:789>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Shift | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/shift.routes.ts:7>) | [ShiftsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts>) | — | مفتوح |
| /Shift/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/shift.routes.ts:8>) | [ShiftsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts>) | — | مفتوح |
| /Shift/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/shift.routes.ts:9>) | [ShiftsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts>) | — | مفتوح |
| /Shift/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/shift.routes.ts:10>) | [ShiftsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts>) | — | مفتوح |
| /Shift/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/shift.routes.ts:11>) | [ShiftsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/Shift/components/list/list.component.ts>) | — | مفتوح |

<a id="area-stafftimesheets"></a>

### Staff Timesheets · /StaffTimesheets

[/StaffTimesheets](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-stafftimesheets) · [تعريف المدخل L1333](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1333>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffTimesheets | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:7>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheets/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:8>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheets/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:9>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheets/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:10>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |
| /StaffTimesheets/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/stafftimesheet.routes.ts:11>) | [StaffTimesheetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Attendances/StaffTimesheet/components/list/list.component.ts>) | — | مفتوح |

<a id="area-loanemi"></a>

### أقساط القروض · /LoanEMI

[/LoanEMI](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loanemi) · [تعريف المدخل L1340](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1340>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← أقساط القروض | /LoanEMI | [القائمة L1127](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1127>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LoanEMI | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/loanemi.routes.ts:5>) | [LoanEMIsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.ts>) | — | مفتوح |

<a id="area-loans"></a>

### القروض · /Loans

[/Loans](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loans) · [تعريف المدخل L1347](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1347>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← القروض | /Loans | [القائمة L1121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1121>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Loans | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/loanemi.routes.ts:13>) | [LoanEMIsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.ts>) | — | مفتوح |

<a id="area-loandetails"></a>

### تفاصيل القروض · /LoanDetails

[/LoanDetails](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-loandetails) · [تعريف المدخل L1354](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1354>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| القروض ← تفاصيل القروض | /LoanDetails | [القائمة L1133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1133>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LoanDetails | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/loanemi.routes.ts:17>) | [LoanEMIsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.ts>) | — | مفتوح |

<a id="area-bill"></a>

### فواتير الموردين · /Bill

[/Bill](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bill) · [تعريف المدخل L1361](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1361>) · [الدليل](../BILL_MULTI_PURCHASE_ORDER_FEATURE_REVIEW.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← فواتير الموردين | /Bill | [القائمة L919](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:919>) |
| السندات ← المشتريات والموردون ← create | /Bill/create | [القائمة L925](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:925>) |
| السندات ← الرسوم والمخالفات ← ترحيل رسوم الطرق الشهري | /Bill | [القائمة L1039](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1039>) |
| السندات ← الرسوم والمخالفات ← ترحيل رسوم درب الشهري | /Bill | [القائمة L1045](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1045>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Bill | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts:5>) | [BillsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/components/list/list.component.ts>) | — | مفتوح |
| /Bill/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts:10>) | [BillDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts>) | — | مفتوح |
| /Bill/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts:16>) | [BillDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts>) | — | مفتوح |
| /Bill/edit/:id | واجهة | [المسار L22](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/bill.routes.ts:22>) | [BillDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Bills/Bill/components/details/details.component.ts>) | — | مفتوح |

<a id="area-journalvoucher"></a>

### سندات القيد · /JournalVoucher

[/JournalVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-journalvoucher) · [تعريف المدخل L1368](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1368>) · [الدليل](../JVS_CURRENT_STATE.md) · [الوصول](../Authorization/JOURNAL_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← قيود اليومية | /JournalVoucher | [القائمة L974](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:974>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /JournalVoucher | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts:6>) | [JournalVouchersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/list/list.component.ts>) | — | مفتوح |
| /JournalVoucher/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts:11>) | [JournalVoucherDComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/details/details.component.ts>) | — | مفتوح |
| /JournalVoucher/create | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts:17>) | [JournalVoucherDComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/details/details.component.ts>) | — | مفتوح |
| /JournalVoucher/view/:id | واجهة | [المسار L23](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts:23>) | [JournalVoucherDComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/details/details.component.ts>) | — | مفتوح |
| /JournalVoucher/edit/:id | واجهة | [المسار L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/journal-voucher.routes.ts:24>) | [JournalVoucherDComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/JVs/components/details/details.component.ts>) | — | مفتوح |

<a id="area-creditnote"></a>

### إشعارات الدائن · /CreditNote

[/CreditNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-creditnote) · [تعريف المدخل L1375](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1375>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← إشعارات الدائن | /CreditNote | [القائمة L876](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:876>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CreditNote | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts:8>) | [CreditNoteComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/components/list/list.component.ts>) | — | مفتوح |
| /CreditNote/details/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts:13>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/components/details/details.component.ts>) | — | مفتوح |
| /CreditNote/create | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/creditnote.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/CreditNote/components/details/details.component.ts>) | — | مفتوح |

<a id="area-debitnote"></a>

### إشعارات المدين · /DebitNote

[/DebitNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-debitnote) · [تعريف المدخل L1382](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1382>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← إشعارات المدين | /DebitNote | [القائمة L882](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:882>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DebitNote | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts:6>) | [DebitNotesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/components/list/list.component.ts>) | — | مفتوح |
| /DebitNote/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/components/details/details.component.ts>) | — | مفتوح |
| /DebitNote/create | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/debitnote.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/DebitNotes/DebitNote/components/details/details.component.ts>) | — | مفتوح |

<a id="area-goodsreceivednote"></a>

### أذونات استلام البضائع · /GoodsReceivedNote

[/GoodsReceivedNote](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-goodsreceivednote) · [تعريف المدخل L1389](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1389>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← أذونات استلام البضائع | /GoodsReceivedNote | [القائمة L912](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:912>) |
| السندات ← المشتريات والموردون ← إنشاء إشعار استلام | /GoodsReceivedNote/create | [القائمة L918](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:918>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /GoodsReceivedNote | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts:5>) | [GrnsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/list/list.component.ts>) | — | مفتوح |
| /GoodsReceivedNote/create | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts:6>) | [GrnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts>) | — | مفتوح |
| /GoodsReceivedNote/view/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts:7>) | [GrnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts>) | — | مفتوح |
| /GoodsReceivedNote/edit/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts:8>) | [GrnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/components/details/details.component.ts>) | — | مفتوح |
| /GoodsReceivedNote/details/:id | تحويل | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/GRNs/GoodsReceivedNote/goodsreceivednote.routes.ts:9>) | إلى view/:id | — | مفتوح |

<a id="area-invoice"></a>

### الفواتير · /Invoice

[/Invoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoice) · [تعريف المدخل L1396](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1396>) · [الدليل](../RENTAL_INVOICE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الفواتير والإشعارات ← الفواتير | /Invoice | [القائمة L870](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:870>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Invoice | واجهة | [المسار L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:27>) | [InvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/list/list.component.ts>) | — | مفتوح |
| /Invoice/rental/details/:id | واجهة | [المسار L33](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:33>) | [CoreInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts>) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/rental/edit/:id | واجهة | [المسار L39](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:39>) | [CoreInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts>) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/rental/create | واجهة | [المسار L45](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:45>) | [RentalGenerationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/rental-generation/rental-generation.component.ts>) | [X01–X11](CROSS_SCREEN_IMPACT_REGISTER.md#x01) | مفتوح |
| /Invoice/excess-kms/create | واجهة | [المسار L51](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:51>) | [ExcessKmsGenerationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/excess-kms-generation/excess-kms-generation.component.ts>) | — | مفتوح |
| /Invoice/excess-kms/details/:id | واجهة | [المسار L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:55>) | [CoreInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts>) | — | مفتوح |
| /Invoice/lease/details/:id | واجهة | [المسار L59](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:59>) | [CoreInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts>) | — | مفتوح |
| /Invoice/lease/edit/:id | واجهة | [المسار L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:65>) | [CoreInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/core-editor/core-editor.component.ts>) | — | مفتوح |
| /Invoice/lease/create | واجهة | [المسار L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:71>) | [LeaseGenerationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/lease-generation/lease-generation.component.ts>) | — | مفتوح |
| /Invoice/workshop/details/:id | واجهة | [المسار L77](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:77>) | [WorkshopInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/workshop-editor/workshop-editor.component.ts>) | — | مفتوح |
| /Invoice/workshop/edit/:id | واجهة | [المسار L83](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:83>) | [WorkshopInvoiceEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/workshop-editor/workshop-editor.component.ts>) | — | مفتوح |
| /Invoice/tax-advance | تحويل | [المسار L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:89>) | إلى openUnifiedList('taxAdvance') | — | مفتوح |
| /Invoice/misc | تحويل | [المسار L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:90>) | إلى openUnifiedList('miscellaneous') | — | مفتوح |
| /Invoice/limousine | تحويل | [المسار L92](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:92>) | إلى openUnifiedList() | — | مفتوح |
| /Invoice/tax-advance/details/:id | واجهة | [المسار L93](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:93>) | [TaxAdvanceDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/tax-advance-details/tax-advance-details.component.ts>) | [المقدم](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) | مفتوح |
| /Invoice/tax-advance/create | واجهة | [المسار L98](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:98>) | [TaxAdvanceDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/components/tax-advance-details/tax-advance-details.component.ts>) | [المقدم](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md) | مفتوح |
| /Invoice/equipment-rental/create | تحويل | [المسار L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:104>) | إلى /EquipmentRentalInvoice/create | — | مفتوح |
| /Invoice/equipment-rental/details/:id | تحويل | [المسار L105](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:105>) | إلى /EquipmentRentalInvoice/view/:id | — | مفتوح |
| /Invoice/limousine-bulk/create | تحويل | [المسار L106](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:106>) | إلى /LimousineInvoice/create | — | مفتوح |
| /Invoice/limousine-bulk/details/:id | تحويل | [المسار L107](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:107>) | إلى /LimousineInvoice/view/:id | — | مفتوح |
| /Invoice/limousine-single/create | تحويل | [المسار L108](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:108>) | إلى /LimousineInvoice/create | — | مفتوح |
| /Invoice/limousine-single/details/:id | تحويل | [المسار L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:109>) | إلى /LimousineInvoice/view/:id | — | مفتوح |
| /Invoice/transportation/create | تحويل | [المسار L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:110>) | إلى /TransportationInvoice/create | — | مفتوح |
| /Invoice/transportation/details/:id | تحويل | [المسار L111](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:111>) | إلى /TransportationInvoice/view/:id | — | مفتوح |
| /Invoice/misc/create | تحويل | [المسار L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:112>) | إلى /MiscellaneousInvoice/create | — | مفتوح |
| /Invoice/misc/details/:id | تحويل | [المسار L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/Invoice/invoice.routes.ts:113>) | إلى /MiscellaneousInvoice/details/:id | — | مفتوح |

<a id="area-invoicebase"></a>

### Invoice Base · /InvoiceBase

[/InvoiceBase](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-invoicebase) · [تعريف المدخل L1403](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1403>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /InvoiceBase | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts:6>) | [InvoiceBasesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/InvoiceBase/components/list/list.component.ts>) | — | مفتوح |
| /InvoiceBase/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/InvoiceBase/components/details/details.component.ts>) | — | مفتوح |
| /InvoiceBase/create | تحويل | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/InvoiceBase/invoicebase.routes.ts:14>) | إلى ./ | — | مفتوح |

<a id="area-miscellaneousinvoice"></a>

### Miscellaneous Invoice · /MiscellaneousInvoice

[/MiscellaneousInvoice](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-miscellaneousinvoice) · [تعريف المدخل L1410](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1410>) · [الدليل](../MISCELLANEOUS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MiscellaneousInvoice | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts:8>) | إلى ({ queryParams }) => inject(Router).createUrlTree(['/Invoice'], { queryParams: { ...queryParams, sourceKind: 'miscellaneous', _invoiceList: 'true' } }) | — | مفتوح |
| /MiscellaneousInvoice/create | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts>) | — | مفتوح |
| /MiscellaneousInvoice/details/:id | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts:11>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts>) | — | مفتوح |
| /MiscellaneousInvoice/edit/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/miscellaneousinvoice.routes.ts:12>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscellaneousInvoice/components/details/details.component.ts>) | — | مفتوح |

<a id="area-miscinvoiceitem"></a>

### Misc Invoice Item · /MiscInvoiceItem

[/MiscInvoiceItem](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-miscinvoiceitem) · [تعريف المدخل L1417](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1417>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MiscInvoiceItem/** | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Invoices/MiscInvoiceItem/miscinvoiceitem.routes.ts:8>) | إلى /MiscellaneousInvoice | — | مفتوح |

<a id="area-payment"></a>

### سندات الصرف · /Payment

[/Payment](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-payment) · [تعريف المدخل L1424](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1424>) · [الدليل](../PAYMENTS_FEATURE_REVIEW.md) · [الوصول](../Authorization/PAYMENT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← المدفوعات | /Payment | [القائمة L950](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:950>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Payment | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts:9>) | [PaymentsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/components/list/list.component.ts>) | — | مفتوح |
| /Payment/details/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts:14>) | [PaymentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts>) | — | مفتوح |
| /Payment/create | واجهة | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts:20>) | [PaymentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts>) | — | مفتوح |
| /Payment/view/:id | واجهة | [المسار L26](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts:26>) | [PaymentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts>) | — | مفتوح |
| /Payment/edit/:id | واجهة | [المسار L27](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/payment.routes.ts:27>) | [PaymentDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/Payment/components/details/details.component.ts>) | — | مفتوح |

<a id="area-paymentdetail"></a>

### Payment Detail · /PaymentDetail

[/PaymentDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-paymentdetail) · [تعريف المدخل L1431](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1431>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PaymentDetail/** | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Payments/PaymentDetail/paymentdetail.routes.ts:8>) | إلى /Payment | — | مفتوح |

<a id="area-purchaseorder"></a>

### أوامر الشراء · /PurchaseOrder

[/PurchaseOrder](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaseorder) · [تعريف المدخل L1438](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1438>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← أوامر الشراء | /PurchaseOrder | [القائمة L906](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:906>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseOrder | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts:6>) | [PurchaseOrdersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/list/list.component.ts>) | — | مفتوح |
| /PurchaseOrder/create | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts:7>) | [PurchaseOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseOrder/view/:id | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts:8>) | [PurchaseOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseOrder/edit/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts:9>) | [PurchaseOrderDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseOrder/details/:id | تحويل | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseOrders/PurchaseOrder/purchaseorder.routes.ts:10>) | إلى view/:id | — | مفتوح |

<a id="area-purchaserequest"></a>

### طلبات الشراء · /PurchaseRequest

[/PurchaseRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaserequest) · [تعريف المدخل L1445](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1445>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← طلبات الشراء | /PurchaseRequest | [القائمة L900](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:900>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseRequest | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts:6>) | [PurchaseRequestsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/list/list.component.ts>) | — | مفتوح |
| /PurchaseRequest/create | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts:8>) | [PurchaseRequestDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseRequest/view/:id | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts:12>) | [PurchaseRequestDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseRequest/edit/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts:16>) | [PurchaseRequestDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseRequest/details/:id | تحويل | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequest/purchaserequest.routes.ts:20>) | إلى view/:id | — | مفتوح |

<a id="area-purchaserequestdetail"></a>

### Purchase Request Detail · /PurchaseRequestDetail

[/PurchaseRequestDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchaserequestdetail) · [تعريف المدخل L1452](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1452>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseRequestDetail | تحويل | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequestDetail/purchaserequestdetail.routes.ts:5>) | إلى /PurchaseRequest | — | مفتوح |
| /PurchaseRequestDetail/** | تحويل | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseRequests/PurchaseRequestDetail/purchaserequestdetail.routes.ts:6>) | إلى /PurchaseRequest | — | مفتوح |

<a id="area-purchasereturn"></a>

### مرتجعات الشراء · /PurchaseReturn

[/PurchaseReturn](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasereturn) · [تعريف المدخل L1459](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1459>) · [سياق الوحدة](../PURCHASING_SUPPLIERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← المشتريات والموردون ← مرتجعات الشراء | /PurchaseReturn | [القائمة L926](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:926>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseReturn | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:7>) | [PurchaseReturnsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/list/list.component.ts>) | — | مفتوح |
| /PurchaseReturn/goods/create | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:12>) | [GoodsReturnEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts>) | — | مفتوح |
| /PurchaseReturn/goods/view/:id | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:13>) | [GoodsReturnEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts>) | — | مفتوح |
| /PurchaseReturn/goods/edit/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:14>) | [GoodsReturnEditorComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/goods-editor/goods-return-editor.component.ts>) | — | مفتوح |
| /PurchaseReturn/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:15>) | [PurchaseReturnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseReturn/view/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:16>) | [PurchaseReturnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseReturn/edit/:id | واجهة | [المسار L17](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:17>) | [PurchaseReturnDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/components/details/details.component.ts>) | — | مفتوح |
| /PurchaseReturn/details/:id | تحويل | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturn/purchasereturn.routes.ts:18>) | إلى view/:id | — | مفتوح |

<a id="area-purchasereturndetail"></a>

### Purchase Return Detail · /PurchaseReturnDetail

[/PurchaseReturnDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-purchasereturndetail) · [تعريف المدخل L1466](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1466>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /PurchaseReturnDetail | تحويل | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturnDetail/purchasereturndetail.routes.ts:5>) | إلى /PurchaseReturn | — | مفتوح |
| /PurchaseReturnDetail/** | تحويل | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/PurchaseReturns/PurchaseReturnDetail/purchasereturndetail.routes.ts:6>) | إلى /PurchaseReturn | — | مفتوح |

<a id="area-receipt"></a>

### سندات القبض · /Receipt

[/Receipt](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-receipt) · [تعريف المدخل L1473](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1473>) · [الدليل](../RECEIPTS_FULL_STACK_REVIEW.md) · [الوصول](../Authorization/RECEIPT_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القبض والدفع ← المقبوضات | /Receipt | [القائمة L944](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:944>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Receipt | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts:6>) | [ReceiptsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/components/list/list.component.ts>) | — | مفتوح |
| /Receipt/details/:id | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts:11>) | إلى view/:id | — | مفتوح |
| /Receipt/create | واجهة | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts:15>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts>) | — | مفتوح |
| /Receipt/view/:id | واجهة | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts:20>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts>) | — | مفتوح |
| /Receipt/edit/:id | واجهة | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/receipt.routes.ts:21>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/Receipts/Receipt/components/details/details.component.ts>) | — | مفتوح |

<a id="area-salaryvoucher"></a>

### سندات الرواتب · /SalaryVoucher

[/SalaryVoucher](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-salaryvoucher) · [تعريف المدخل L1480](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1480>) · [الدليل](../SALARY_VOUCHERS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← القيود والتسويات ← سندات الرواتب | /SalaryVoucher | [القائمة L980](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:980>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SalaryVoucher | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:7>) | [PayrollsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Payroll/Payrolls/components/list/list.component.ts>) | — | مفتوح |
| /SalaryVoucher/legacy | واجهة | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:13>) | [SalaryVouchersComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/list/list.component.ts>) | — | مفتوح |
| /SalaryVoucher/view/:id | واجهة | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:14>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/details/details.component.ts>) | — | مفتوح |
| /SalaryVoucher/edit/:id | تحويل | [المسار L15](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:15>) | إلى view/:id | — | مفتوح |
| /SalaryVoucher/details/:id | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:16>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/components/details/details.component.ts>) | — | مفتوح |
| /SalaryVoucher/create | تحويل | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/SalaryVouchers/SalaryVoucher/salaryvoucher.routes.ts:20>) | إلى legacy | — | مفتوح |

<a id="area-trafficfine"></a>

### المخالفات المرورية · /TrafficFine

[/TrafficFine](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-trafficfine) · [تعريف المدخل L1487](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1487>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| السندات ← الرسوم والمخالفات ← المخالفات المرورية | /TrafficFine | [القائمة L1051](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1051>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /TrafficFine | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts:8>) | [TrafficFinesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/list/list.component.ts>) | — | مفتوح |
| /TrafficFine/details/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts:9>) | [TrafficFineDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts>) | — | مفتوح |
| /TrafficFine/edit/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts:10>) | [TrafficFineDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts>) | — | مفتوح |
| /TrafficFine/create | واجهة | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/trafficfine.routes.ts:11>) | [TrafficFineDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Vouchers/TrafficFines/TrafficFine/components/details/details.component.ts>) | — | مفتوح |

<a id="area-cashflowstatement"></a>

### التدفقات النقدية · /CashFlowStatement

[/CashFlowStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-cashflowstatement) · [تعريف المدخل L1494](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1494>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قائمة التدفق النقدي | /CashFlowStatement | [القائمة L1204](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1204>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /CashFlowStatement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/CashFlowStatement/cash-flow-statement.routes.ts:5>) | [CashFlowStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/CashFlowStatement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-balancesheet"></a>

### الميزانية العمومية · /BalanceSheet

[/BalanceSheet](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheet) · [تعريف المدخل L1501](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1501>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← الميزانيات العمومية ← الميزانية العمومية | /BalanceSheet | [القائمة L1200](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1200>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalanceSheet | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BalanceSheet/balance-sheet.routes.ts:5>) | [BalanceSheetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BalanceSheet/components/list/list.component.ts>) | — | مفتوح |

<a id="area-balancesheetmonthwise"></a>

### الميزانية الشهرية · /BalanceSheetMonthWise

[/BalanceSheetMonthWise](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-balancesheetmonthwise) · [تعريف المدخل L1508](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1508>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← الميزانيات العمومية ← الميزانية العمومية حسب الشهر | /BalanceSheetMonthWise | [القائمة L1201](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1201>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BalanceSheetMonthWise | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BalanceSheetMonthWise/balance-sheet-month-wise.routes.ts:5>) | [BalanceSheetMonthWiseComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BalanceSheetMonthWise/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatement"></a>

### قائمة الدخل · /IncomeStatement

[/IncomeStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatement) · [تعريف المدخل L1515](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1515>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل | /IncomeStatement | [القائمة L1187](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1187>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatement/income-statement.routes.ts:5>) | [IncomeStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-vehicleincomestatement"></a>

### قائمة دخل المركبات · /VehicleIncomeStatement

[/VehicleIncomeStatement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-vehicleincomestatement) · [تعريف المدخل L1522](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1522>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان دخل المركبة | /VehicleIncomeStatement | [القائمة L1194](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1194>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /VehicleIncomeStatement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/VehicleIncomeStatement/vehicle-income-statement.routes.ts:5>) | [VehicleIncomeStatementComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/VehicleIncomeStatement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomecomparison"></a>

### مقارنة الدخل · /IncomeComparison

[/IncomeComparison](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomecomparison) · [تعريف المدخل L1529](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1529>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← تقرير مقارنة الدخل | /IncomeComparison | [القائمة L1193](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1193>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeComparison | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeComparison/income-comparison.routes.ts:5>) | [IncomeComparisonComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeComparison/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatement2"></a>

### قائمة الدخل البديلة · /IncomeStatement2

[/IncomeStatement2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatement2) · [تعريف المدخل L1536](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1536>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل 2 | /IncomeStatement2 | [القائمة L1188](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1188>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatement2 | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatement2/income-statement2.routes.ts:5>) | [IncomeStatement2Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatement2/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatementytd"></a>

### قائمة الدخل من بداية السنة · /IncomeStatementYtd

[/IncomeStatementYtd](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementytd) · [تعريف المدخل L1543](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1543>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل حتى تاريخه | /IncomeStatementYtd | [القائمة L1189](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1189>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementYtd | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementYtd/income-statement-ytd.routes.ts:5>) | [IncomeStatementYtdComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementYtd/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatementytd2"></a>

### قائمة الدخل البديلة من بداية السنة · /IncomeStatementYtd2

[/IncomeStatementYtd2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementytd2) · [تعريف المدخل L1550](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1550>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل حتى تاريخه 2 | /IncomeStatementYtd2 | [القائمة L1190](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1190>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementYtd2 | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementYtd2/income-statement-ytd2.routes.ts:5>) | [IncomeStatementYtd2Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementYtd2/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatementfy"></a>

### قائمة الدخل للسنة المالية · /IncomeStatementFy

[/IncomeStatementFy](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementfy) · [تعريف المدخل L1557](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1557>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل السنة المالية | /IncomeStatementFy | [القائمة L1191](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1191>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementFy | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementFy/income-statement-fy.routes.ts:5>) | [IncomeStatementFyComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementFy/components/list/list.component.ts>) | — | مفتوح |

<a id="area-incomestatementfy2"></a>

### قائمة الدخل البديلة للسنة المالية · /IncomeStatementFy2

[/IncomeStatementFy2](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-incomestatementfy2) · [تعريف المدخل L1564](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1564>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← قوائم الدخل ← بيان الدخل السنة المالية 2 | /IncomeStatementFy2 | [القائمة L1192](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1192>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /IncomeStatementFy2 | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementFy2/income-statement-fy2.routes.ts:5>) | [IncomeStatementFy2Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/IncomeStatementFy2/components/list/list.component.ts>) | — | مفتوح |

<a id="area-ledger"></a>

### الأستاذ العام · /Ledger

[/Ledger](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-ledger) · [تعريف المدخل L1571](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1571>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/LEDGER_TRIAL_BALANCE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← دفتر الأستاذ | /Ledger | [القائمة L1179](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1179>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Ledger | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Ledger/ledger.routes.ts:5>) | [LedgerComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Ledger/components/ledger/ledger.component.ts>) | — | مفتوح |

<a id="area-department"></a>

### الأقسام · /Department

[/Department](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-department) · [تعريف المدخل L1578](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1578>) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الأقسام | /Department | [القائمة L839](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:839>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Department | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Departments/Department/department.routes.ts:8>) | [DepartmentsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Departments/Department/components/list/list.component.ts>) | — | مفتوح |

<a id="area-leaveopeningbalance"></a>

### الرصيد الافتتاحي للإجازات · /LeaveOpeningBalance

[/LeaveOpeningBalance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-leaveopeningbalance) · [تعريف المدخل L1585](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1585>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الرصيد الافتتاحي للإجازات | /LeaveOpeningBalance | [القائمة L844](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:844>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /LeaveOpeningBalance | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Leave Opening Balance/LeaveOpeningBalance/leave-opening-balance.routes.ts:7>) | [LeaveOpeningBalancesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Leave Opening Balance/LeaveOpeningBalance/components/list/list.component.ts>) | — | مفتوح |

<a id="area-accountlinking"></a>

### ربط حسابات الموارد البشرية · /AccountLinking

[/AccountLinking](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-accountlinking) · [تعريف المدخل L1591](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1591>) · [المجال](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_CONTRACT_FREEZE.md) · [الوصول](../Authorization/HRM_ACCOUNT_LINKING_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← ربط الحسابات | /AccountLinking | [القائمة L845](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:845>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /AccountLinking | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/linkaccounts.routes.ts:7>) | [HrmAccountLinkingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/components/list/list.component.ts>) | — | مفتوح |
| /AccountLinking/** | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Account Linking/LinkAccounts/linkaccounts.routes.ts:8>) | إلى ./ | — | مفتوح |

<a id="area-setting"></a>

### Setting · /Setting

[/Setting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-setting) · [تعريف المدخل L1598](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1598>) · [سياق الوحدة](../HRM_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Setting | تحويل | [المسار L1598](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1598>) | إلى HrmSetting | — | مفتوح |

<a id="area-standalone-hrmsetting"></a>

### الموارد البشرية التفصيلية · /HrmSetting

[/HrmSetting](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-hrmsetting) · [تعريف المدخل L1603](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1603>) · [المجال](../HRM_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← الإعدادات | /HrmSetting | [القائمة L850](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:850>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /HrmSetting | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/hrmsetting.routes.ts:5>) | [HrmSettingsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/components/list/list.component.ts>) | — | مفتوح |
| /HrmSetting/** | تحويل | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Settings/HrmSetting/hrmsetting.routes.ts:10>) | إلى ./ | — | مفتوح |

<a id="area-staffrole"></a>

### الأدوار الوظيفية · /StaffRole

[/StaffRole](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffrole) · [تعريف المدخل L1610](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1610>) · [سياق الوحدة](../HRM_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموارد البشرية ← إدارة الموارد البشرية ← أدوار الموظفين | /StaffRole | [القائمة L834](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:834>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /StaffRole | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Staff Roles/StaffRole/staffrole.routes.ts:7>) | [StaffRolesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Staff Roles/StaffRole/components/list/list.component.ts>) | — | مفتوح |
| /StaffRole/** | تحويل | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/HRM/Administration/Staff Roles/StaffRole/staffrole.routes.ts:12>) | إلى ./ | — | مفتوح |

<a id="area-fiscalyear"></a>

### السنوات المالية · /FiscalYear

[/FiscalYear](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-fiscalyear) · [تعريف المدخل L1617](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1617>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/FISCAL_YEAR_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إعدادات الحسابات ← السنوات المالية | /FiscalYear | [القائمة L1151](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1151>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /FiscalYear | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FiscalYears/fiscalYear.routes.ts:7>) | [FiscalYearsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/FiscalYears/components/list/list.component.ts>) | — | مفتوح |

<a id="area-monthclose"></a>

### إقفال الشهر · /MonthClose

[/MonthClose](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-monthclose) · [تعريف المدخل L1624](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1624>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/MONTH_CLOSE_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← إقفال الشهر | /MonthClose | [القائمة L1169](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1169>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /MonthClose | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/MonthClose/month-close.routes.ts:8>) | [MonthCloseListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/MonthClose/components/list/list.component.ts>) | — | مفتوح |

<a id="area-asset"></a>

### الأصول الثابتة · /asset

[/asset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-asset) · [تعريف المدخل L1631](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1631>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← الأصول | /asset | [القائمة L1217](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1217>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /asset | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/asset.routes.ts:9>) | [AssetsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/components/list/list.component.ts>) | — | مفتوح |
| /asset/details/:id | تحويل | [المسار L13](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/asset.routes.ts:13>) | إلى view/:id | — | مفتوح |
| /asset/create | واجهة | [المسار L18](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/asset.routes.ts:18>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/components/details/details.component.ts>) | — | مفتوح |
| /asset/view/:id | واجهة | [المسار L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/asset.routes.ts:24>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/components/details/details.component.ts>) | — | مفتوح |
| /asset/edit/:id | واجهة | [المسار L30](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/asset.routes.ts:30>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/asset/components/details/details.component.ts>) | — | مفتوح |

<a id="area-assettype"></a>

### أنواع الأصول · /assetType

[/assetType](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-assettype) · [تعريف المدخل L1638](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1638>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md) · [الوصول](../Authorization/ASSET_TYPE_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← أنواع الأصول | /assetType | [القائمة L1216](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1216>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /assetType | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/assetType/assettype.routes.ts:5>) | [AssetTypesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/assetType/components/list/list.component.ts>) | — | مفتوح |

<a id="area-depreciation"></a>

### تشغيل الإهلاك · /depreciation

[/depreciation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciation) · [تعريف المدخل L1645](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1645>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← الإهلاك | /depreciation | [القائمة L1218](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1218>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciation | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciation/depreciation.routes.ts:7>) | [DepreciationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciation/components/list/list.component.ts>) | — | مفتوح |

<a id="area-depreciationsummary"></a>

### ملخص الإهلاك · /depreciationSummary

[/depreciationSummary](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationsummary) · [تعريف المدخل L1652](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1652>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← ملخص الإهلاك | /depreciationSummary | [القائمة L1219](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1219>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationSummary | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationSummary/depreciation-summary.routes.ts:5>) | [DepreciationSummaryComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationSummary/components/list/list.component.ts>) | — | مفتوح |

<a id="area-depreciationdetail"></a>

### تفاصيل الإهلاك · /depreciationDetail

[/depreciationDetail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationdetail) · [تعريف المدخل L1659](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1659>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← تفاصيل الإهلاك | /depreciationDetail | [القائمة L1223](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1223>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationDetail | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationDetail/depreciation-detail.routes.ts:5>) | [DepreciationDetailComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationDetail/components/list/list.component.ts>) | — | مفتوح |

<a id="area-depreciationreportfy"></a>

### تقرير الإهلاك للسنة المالية · /depreciationReportFy

[/depreciationReportFy](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-depreciationreportfy) · [تعريف المدخل L1666](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1666>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الأصول ← تقرير الإهلاك للسنة المالية | /depreciationReportFy | [القائمة L1227](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1227>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /depreciationReportFy | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationReportFy/depreciation-report-fy.routes.ts:5>) | [DepreciationReportFyComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Assets/depreciationReportFy/components/list/list.component.ts>) | — | مفتوح |

<a id="area-reports"></a>

### التقارير · /Reports

[/Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-reports) · [تعريف المدخل L1673](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1673>) · [سياق الوحدة](../REPORTS_MENU_ENTRY_TO_CLOSE_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← ميزان المراجعة | /Reports/TrialBalance | [القائمة L1178](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1178>) |
| التقارير ← المركبات والأسطول ← أرباح وخسائر المركبات | /Reports/VehicleProfitAndLoss | [القائمة L1244](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1244>) |
| التقارير ← المركبات والأسطول ← سعر المركبة حسب مجموعة التعريفة | /Reports/VehiclePriceBasedOnTariffGroup | [القائمة L1245](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1245>) |
| التقارير ← المركبات والأسطول ← تقرير إيرادات المركبات | /Reports/VehiclesRevenue | [القائمة L1246](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1246>) |
| التقارير ← المركبات والأسطول ← أرباح وخسائر المركبات حسب رقم الهيكل | /Reports/VehicleProfitAndLossByChasisNo | [القائمة L1247](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1247>) |
| التقارير ← المركبات والأسطول ← تقرير مشتريات المركبات | /Reports/VehiclesPurchase | [القائمة L1248](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1248>) |
| التقارير ← المركبات والأسطول ← تقرير حالة المركبات | /Reports/VehicleStatusReport | [القائمة L1249](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1249>) |
| التقارير ← المركبات والأسطول ← تقرير حالة المركبات 2 | /Reports/VehicleStatusReport2 | [القائمة L1250](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1250>) |
| التقارير ← المركبات والأسطول ← تقرير استخدام المركبات وإيراداتها | /Reports/VehicleUtilizationRevenue | [القائمة L1251](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1251>) |
| التقارير ← المركبات والأسطول ← استخدام المركبات التجارية وغير التجارية | /Reports/VehicleUtilizationReport | [القائمة L1252](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1252>) |
| التقارير ← المركبات والأسطول ← تقرير الاستخدام التفصيلي للمركبات | /Reports/DetailedVehicleUtilizationReport | [القائمة L1253](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1253>) |
| التقارير ← المركبات والأسطول ← تقرير المركبات غير المستخدمة | /Reports/IdleVehicleReport | [القائمة L1254](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1254>) |
| التقارير ← المركبات والأسطول ← تقرير تقادم المركبات | /Reports/VehicleAgeingReport | [القائمة L1255](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1255>) |
| التقارير ← المركبات والأسطول ← المركبات المستحقة للبيع أو الخروج من الأسطول | /Reports/DueForSaleVehicleReport | [القائمة L1256](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1256>) |
| التقارير ← المركبات والأسطول ← المفوتر مقابل المقطوع للمركبة (Vehicle Charged Vs Driven) | /Reports/VehicleChargedVsDriven | [القائمة L1257](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1257>) |
| التقارير ← المركبات والأسطول ← تقرير الكيلومترات غير المدرة للإيرادات | /Reports/NonRevenueKmsReport | [القائمة L1258](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1258>) |
| التقارير ← المركبات والأسطول ← تقرير استثناءات المسافة | /Reports/MileageExceptionReport | [القائمة L1259](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1259>) |
| التقارير ← المركبات والأسطول ← تقرير المركبات الدائمة الجاهزة للانطلاق | /Reports/PermanentVehiclesReadyToGoReport | [القائمة L1260](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1260>) |
| التقارير ← الإيجارات والعقود ← تقرير تفاصيل تأجير المركبات | /Reports/VehicleRentalDetails | [القائمة L1268](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1268>) |
| التقارير ← الإيجارات والعقود ← Agreements Report | /Reports/AgreementsReport | [القائمة L1269](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1269>) |
| التقارير ← الإيجارات والعقود ← CIDReport | /Reports/CIDReport | [القائمة L1270](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1270>) |
| التقارير ← الإيجارات والعقود ← المبالغ المستحقة على العقود | /Reports/OutstandingAgreements | [القائمة L1271](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1271>) |
| التقارير ← الإيجارات والعقود ← الاتفاقيات المتأخرة | /Reports/OverdueAgreementsReport | [القائمة L1272](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1272>) |
| التقارير ← الإيجارات والعقود ← تقرير الفواتير المستحقة للاتفاقيات | /Reports/AgreementOutstandingInvoices | [القائمة L1273](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1273>) |
| التقارير ← الإيجارات والعقود ← مركبات الإيجار البديلة أثناء الصيانة | /Reports/RentalServiceReplacementReport | [القائمة L1274](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1274>) |
| التقارير ← الإيجارات والعقود ← تقرير مستحقات عقود التأجير في نهاية الشهر | /Reports/MonthEndLeaseAgreementOutstanding | [القائمة L1275](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1275>) |
| التقارير ← الإيجارات والعقود ← تقرير سجل استبدال المركبات بفئة أعلى | /Reports/HigherCategoryVehicleReplacementHistoryReport | [القائمة L1276](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1276>) |
| التقارير ← المبيعات والإيرادات ← تقرير الأعمال اليومي | /Reports/DailyBusiness | [القائمة L1284](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1284>) |
| التقارير ← المبيعات والإيرادات ← تقرير المبيعات | /Reports/Sale | [القائمة L1285](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1285>) |
| التقارير ← المبيعات والإيرادات ← تقرير المبيعات حسب الفاتورة | /Reports/SaleReportBaseOnInvoice | [القائمة L1286](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1286>) |
| التقارير ← المبيعات والإيرادات ← تقرير فواتير مندوب المبيعات | /Reports/SalesPersonInvoices | [القائمة L1287](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1287>) |
| التقارير ← المبيعات والإيرادات ← Salesperson Discount | /Reports/SalespersonDiscount | [القائمة L1288](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1288>) |
| التقارير ← المبيعات والإيرادات ← التقرير اليومي | /Reports/DailyReport | [القائمة L1289](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1289>) |
| التقارير ← المبيعات والإيرادات ← تقرير الإيرادات اليومية | /Reports/DailyRevenueReport | [القائمة L1290](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1290>) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب نوع المركبة | /Reports/RevenueByVehicleType | [القائمة L1291](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1291>) |
| التقارير ← المبيعات والإيرادات ← تقرير الإيرادات اليومية لليموزين | /Reports/LimoDailyRevenueReport | [القائمة L1292](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1292>) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب بطاقة التعريفة | /Reports/RevenueByTariffCard | [القائمة L1293](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1293>) |
| التقارير ← المبيعات والإيرادات ← الإيرادات حسب الفرع | /Reports/RevenueByBranch | [القائمة L1294](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1294>) |
| التقارير ← المبيعات والإيرادات ← تحليل الإيرادات | /Reports/RevenueAnalysis | [القائمة L1295](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1295>) |
| التقارير ← المبيعات والإيرادات ← المبيعات الإضافية | /Reports/IncrementalSales | [القائمة L1296](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1296>) |
| التقارير ← المبيعات والإيرادات ← تقرير أداء المبيعات | /Reports/SalesPerformance | [القائمة L1297](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1297>) |
| التقارير ← المبيعات والإيرادات ← تقرير أداء المبيعات في وقت محدد | /Reports/PointInTimeSalesPerformance | [القائمة L1298](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1298>) |
| التقارير ← المبيعات والإيرادات ← تقرير الفوترة الشهرية | /Reports/MonthlyInvoicingReport | [القائمة L1299](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1299>) |
| التقارير ← التحصيل والمديونيات ← التحصيل | /Reports/Collection | [القائمة L1307](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1307>) |
| التقارير ← التحصيل والمديونيات ← التحصيل والمبالغ المستردة | /Reports/CollectionAndRefunds | [القائمة L1308](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1308>) |
| التقارير ← التحصيل والمديونيات ← التحصيل والمبالغ المستردة 2 | /Reports/CollectionAndRefunds2 | [القائمة L1309](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1309>) |
| التقارير ← التحصيل والمديونيات ← تقرير التحصيل حسب العميل | /Reports/CustomerWiseCollection | [القائمة L1310](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1310>) |
| التقارير ← التحصيل والمديونيات ← تقرير المستحقات المسددة في السنة المالية التالية | /Reports/OutstandingsClearedInNextFy | [القائمة L1311](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1311>) |
| التقارير ← التحصيل والمديونيات ← تقرير تسوية المدينين | /Reports/DebitorReconciliation | [القائمة L1312](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1312>) |
| التقارير ← المالية والمصروفات ← الأرباح والخسائر | /Reports/ProfitAndLoss | [القائمة L1320](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1320>) |
| التقارير ← المالية والمصروفات ← Tax Collection | /Reports/TaxCollection | [القائمة L1321](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1321>) |
| التقارير ← المالية والمصروفات ← Tax Return | /Reports/TaxReturn | [القائمة L1322](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1322>) |
| التقارير ← المالية والمصروفات ← Amortization Report | /Reports/AmortizationReport | [القائمة L1323](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1323>) |
| التقارير ← المالية والمصروفات ← Vehicle Expense | /Reports/VehicleExpense | [القائمة L1324](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1324>) |
| التقارير ← المالية والمصروفات ← Vehicle Expense Type | /Reports/VehicleExpenseType | [القائمة L1325](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1325>) |
| التقارير ← المالية والمصروفات ← Amortization Fy | /Reports/AmortizationFy | [القائمة L1328](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1328>) |
| التقارير ← المالية والمصروفات ← تقرير المصروفات حسب الحساب | /Reports/ExpenseReportByAccount | [القائمة L1329](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1329>) |
| التقارير ← الموظفون والسائقون ← تقرير أداء الموظفين | /Reports/StaffPerformanceReport | [القائمة L1351](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1351>) |
| التقارير ← الموظفون والسائقون ← الرحلات ذات العمل الإضافي | /Reports/TripsWithOvertimeReport | [القائمة L1352](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1352>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| <a id="r-reports-amortizationfy"></a>/Reports/AmortizationFy | واجهة | [المسار L42](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:42>) | [AmortizationFyComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/AmortizationFy/amortization-fy.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-amortizationreport"></a>/Reports/AmortizationReport | واجهة | [المسار L46](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:46>) | [AmortizationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/AmortizationReport/amortization-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleageingreport"></a>/Reports/VehicleAgeingReport | واجهة | [المسار L50](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:50>) | [VehicleAgeingReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleAgeingReport/vehicle-ageing-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclechargedvsdriven"></a>/Reports/VehicleChargedVsDriven | واجهة | [المسار L51](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:51>) | [VehicleChargedVsDrivenComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleChargedVsDriven/vehicle-charged-vs-driven.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-nonrevenuekmsreport"></a>/Reports/NonRevenueKmsReport | واجهة | [المسار L52](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:52>) | [NonRevenueKmsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/NonRevenueKmsReport/non-revenue-kms-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-mileageexceptionreport"></a>/Reports/MileageExceptionReport | واجهة | [المسار L53](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:53>) | [MileageExceptionReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/MileageExceptionReport/mileage-exception-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-idlevehiclereport"></a>/Reports/IdleVehicleReport | واجهة | [المسار L54](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:54>) | [IdleVehicleReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/IdleVehicleReport/idle-vehicle-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-rentalservicereplacementreport"></a>/Reports/RentalServiceReplacementReport | واجهة | [المسار L55](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:55>) | [RentalServiceReplacementReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/RentalServiceReplacementReport/rental-service-replacement-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-highercategoryvehiclereplacementhistoryreport"></a>/Reports/HigherCategoryVehicleReplacementHistoryReport | واجهة | [المسار L56](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:56>) | [HigherCategoryReplacementReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/HigherCategoryVehicleReplacementHistoryReport/higher-category-replacement-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dueforsalevehiclereport"></a>/Reports/DueForSaleVehicleReport | واجهة | [المسار L61](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:61>) | [DueForSaleVehicleReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DueForSaleVehicleReport/due-for-sale-vehicle-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-permanentvehiclesreadytogoreport"></a>/Reports/PermanentVehiclesReadyToGoReport | واجهة | [المسار L62](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:62>) | [PermanentVehiclesReadyToGoReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/PermanentVehiclesReadyToGoReport/permanent-vehicles-ready-to-go-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-detailedvehicleutilizationreport"></a>/Reports/DetailedVehicleUtilizationReport | واجهة | [المسار L63](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:63>) | [DetailedVehicleUtilizationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DetailedVehicleUtilizationReport/detailed-vehicle-utilization-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleutilizationreport"></a>/Reports/VehicleUtilizationReport | واجهة | [المسار L64](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:64>) | [VehicleUtilizationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleUtilizationReport/vehicle-utilization-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclestatusreport2"></a>/Reports/VehicleStatusReport2 | واجهة | [المسار L65](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:65>) | [VehicleStatusReport2Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleStatusReport2/vehicle-status-report2.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclestatusreport"></a>/Reports/VehicleStatusReport | واجهة | [المسار L66](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:66>) | [VehicleStatusReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleStatusReport/vehicle-status-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebyvehicletype"></a>/Reports/RevenueByVehicleType | واجهة | [المسار L67](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:67>) | [RevenueByVehicleTypeComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/RevenueByVehicleType/revenue-by-vehicle-type.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailyrevenuereport"></a>/Reports/DailyRevenueReport | واجهة | [المسار L71](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:71>) | [DailyRevenueReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DailyRevenueReport/daily-revenue-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebybranch"></a>/Reports/RevenueByBranch | واجهة | [المسار L72](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:72>) | [RevenueByBranchComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/RevenueByBranch/revenue-by-branch.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenueanalysis"></a>/Reports/RevenueAnalysis | واجهة | [المسار L76](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:76>) | [RevenueAnalysisComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/RevenueAnalysis/revenue-analysis.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-revenuebytariffcard"></a>/Reports/RevenueByTariffCard | واجهة | [المسار L80](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:80>) | [RevenueByTariffCardComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/RevenueByTariffCard/revenue-by-tariff-card.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-limodailyrevenuereport"></a>/Reports/LimoDailyRevenueReport | واجهة | [المسار L84](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:84>) | [LimoDailyRevenueReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/LimoDailyRevenueReport/limo-daily-revenue-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleutilizationrevenue"></a>/Reports/VehicleUtilizationRevenue | واجهة | [المسار L88](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:88>) | [VehicleUtilizationRevenueComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleUtilizationRevenue/vehicle-utilization-revenue.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-agreementoutstandinginvoices"></a>/Reports/AgreementOutstandingInvoices | واجهة | [المسار L89](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:89>) | [AgreementOutstandingInvoicesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/AgreementOutstandingInvoices/agreement-outstanding-invoices.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-monthendleaseagreementoutstanding"></a>/Reports/MonthEndLeaseAgreementOutstanding | واجهة | [المسار L90](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:90>) | [MonthEndLeaseOutstandingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/MonthEndLeaseOutstanding/month-end-lease-outstanding.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-outstandingagreements"></a>/Reports/OutstandingAgreements | واجهة | [المسار L95](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:95>) | [OutstandingAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/OutstandingAgreements/outstanding-agreements.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-staffperformancereport"></a>/Reports/StaffPerformanceReport | واجهة | [المسار L96](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:96>) | [StaffPerformanceReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/StaffPerformanceReport/staff-performance-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-tripswithovertimereport"></a>/Reports/TripsWithOvertimeReport | واجهة | [المسار L97](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:97>) | [TripsWithOvertimeReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/TripsWithOvertime/trips-with-overtime-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailyreport"></a>/Reports/DailyReport | واجهة | [المسار L98](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:98>) | [DailyReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DailyReport/daily-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-agreementsreport"></a>/Reports/AgreementsReport | واجهة | [المسار L99](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:99>) | [AgreementsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/AgreementsReport/agreements-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-cidreport"></a>/Reports/CIDReport | واجهة | [المسار L100](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:100>) | [CIDReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/CIDReport/cid-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-overdueagreementsreport"></a>/Reports/OverdueAgreementsReport | واجهة | [المسار L101](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:101>) | [OverdueAgreementsReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/OverdueAgreementsReport/overdue-agreements-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleexpense"></a>/Reports/VehicleExpense | واجهة | [المسار L102](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:102>) | [VehicleExpenseComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleExpense/vehicle-expense.component.ts>) | [vehicleExpenses](SETTINGS_MASTER_MATRIX.md#set-vehicleexpenses) | مفتوح |
| <a id="r-reports-vehicleexpensetype"></a>/Reports/VehicleExpenseType | واجهة | [المسار L103](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:103>) | [VehicleExpenseTypeComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleExpenseType/vehicle-expense-type.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-expensereportbyaccount"></a>/Reports/ExpenseReportByAccount | واجهة | [المسار L104](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:104>) | [ExpenseReportByAccountComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/ExpenseReportByAccount/expense-report-by-account.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehicleprofitandloss"></a>/Reports/VehicleProfitAndLoss | واجهة | [المسار L109](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:109>) | [VehicleProfitAndLossComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleProfitAndLoss/components/vehicle-profit-and-loss.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-trialbalance"></a>/Reports/TrialBalance | واجهة | [المسار L110](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:110>) | [TrialBalanceListComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/TrailBalance/components/list/list.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclepricebasedontariffgroup"></a>/Reports/VehiclePriceBasedOnTariffGroup | واجهة | [المسار L111](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:111>) | [VehiclePriceBasedOnTariffGroupComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehiclePriceBasedOnTariffGroup/components/vehicle-price-based-on-tariff-group.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclesrevenue"></a>/Reports/VehiclesRevenue | واجهة | [المسار L112](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:112>) | [VehiclesRevenueComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehiclesRevenue/components/vehicles-revenue.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclerentaldetails"></a>/Reports/VehicleRentalDetails | واجهة | [المسار L113](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:113>) | [VehicleRentalDetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleRentalDetails/components/vehicle-rental-details.component.ts>) | [emailSmtp](SETTINGS_MASTER_MATRIX.md#set-emailsmtp) | مفتوح |
| <a id="r-reports-vehicleprofitandlossbychasisno"></a>/Reports/VehicleProfitAndLossByChasisNo | واجهة | [المسار L114](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:114>) | [VehicleProfitAndLossByChasisNoComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehicleProfitAndLossByChasisNo/components/vehicle-profit-and-loss-by-chasis-no.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-profitandloss"></a>/Reports/ProfitAndLoss | واجهة | [المسار L115](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:115>) | [ProfitAndLossComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/ProfitAndLoss/components/profit-and-loss.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collection"></a>/Reports/Collection | واجهة | [المسار L116](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:116>) | [CollectionComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/Collection/components/collection.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-monthlyinvoicingreport"></a>/Reports/MonthlyInvoicingReport | واجهة | [المسار L117](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:117>) | [MonthlyInvoicingComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/MonthlyInvoicing/monthly-invoicing.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-debitorreconciliation"></a>/Reports/DebitorReconciliation | واجهة | [المسار L121](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:121>) | [DebitorReconciliationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DebitorReconciliation/debitor-reconciliation.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-outstandingsclearedinnextfy"></a>/Reports/OutstandingsClearedInNextFy | واجهة | [المسار L125](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:125>) | [OutstandingsClearedComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/OutstandingsCleared/outstandings-cleared.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collectionandrefunds"></a>/Reports/CollectionAndRefunds | واجهة | [المسار L129](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:129>) | [CollectionAndRefundsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/CollectionAndRefunds/components/collection-and-refunds.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-collectionandrefunds2"></a>/Reports/CollectionAndRefunds2 | واجهة | [المسار L130](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:130>) | [CollectionAndRefunds2Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/CollectionAndRefunds2/components/collection-and-refunds2.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-customerwisecollection"></a>/Reports/CustomerWiseCollection | واجهة | [المسار L131](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:131>) | [CustomerWiseCollectionComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/CustomerWiseCollection/components/customer-wise-collection.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-dailybusiness"></a>/Reports/DailyBusiness | واجهة | [المسار L132](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:132>) | [DaiyBusinessComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/DailyBusiness/components/daily-business.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-sale"></a>/Reports/Sale | واجهة | [المسار L133](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:133>) | [SaleReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/SaleReport/components/sale-report.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salereportbaseoninvoice"></a>/Reports/SaleReportBaseOnInvoice | واجهة | [المسار L134](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:134>) | [SaleReportBaseOnInvoiceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/SaleReportBaseOnInvoice/components/sale-report-base-on-invoice.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salespersoninvoices"></a>/Reports/SalesPersonInvoices | واجهة | [المسار L135](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:135>) | [SalesPersonInvoiceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/SalesPersonInvoices/components/sales-person-invoices.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-vehiclespurchase"></a>/Reports/VehiclesPurchase | واجهة | [المسار L136](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:136>) | [VehiclePurchaseComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/VehiclePurchase/components/vehicle-purchase.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salespersondiscount"></a>/Reports/SalespersonDiscount | واجهة | [المسار L137](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:137>) | [SalespersonDiscountComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/SalespersonDiscount/salesperson-discount.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-incrementalsales"></a>/Reports/IncrementalSales | واجهة | [المسار L138](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:138>) | [IncrementalSalesComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/IncrementalSales/incremental-sales.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-salesperformance"></a>/Reports/SalesPerformance | واجهة | [المسار L142](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:142>) | [SalesPerformanceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/SalesPerformance/sales-performance.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-pointintimesalesperformance"></a>/Reports/PointInTimeSalesPerformance | واجهة | [المسار L146](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:146>) | [PointInTimeSalesPerformanceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/PointInTimeSalesPerformance/point-in-time-sales-performance.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection-creditnotes"></a>/Reports/TaxCollection/CreditNotes | واجهة | [المسار L151](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:151>) | [TaxCollectionComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/TaxCollection/tax-collection.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection-debitnotes"></a>/Reports/TaxCollection/DebitNotes | واجهة | [المسار L152](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:152>) | [TaxCollectionComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/TaxCollection/tax-collection.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxcollection"></a>/Reports/TaxCollection | واجهة | [المسار L153](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:153>) | [TaxCollectionComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/TaxCollection/tax-collection.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |
| <a id="r-reports-taxreturn"></a>/Reports/TaxReturn | واجهة | [المسار L154](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/reports.routes.ts:154>) | [TaxReturnComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Reports/TaxReturn/tax-return.component.ts>) | [common](SETTINGS_MASTER_MATRIX.md#set-common) | مفتوح |

<a id="area-openingbalances"></a>

### الأرصدة الافتتاحية · /openingBalances

[/openingBalances](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-openingbalances) · [تعريف المدخل L1680](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1680>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/OPENING_BALANCES_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← الأرصدة الافتتاحية | /openingBalances | [القائمة L1164](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1164>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /openingBalances | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/openingBalances/openingBalances.routes.ts:8>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/openingBalances/components/details/details.component.ts>) | — | مفتوح |

<a id="area-designations"></a>

### المسميات الوظيفية · /Designations

[/Designations](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-designations) · [تعريف المدخل L1687](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1687>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md) · [الوصول](../Authorization/STAFF_DEFINITIONS_CUSTOMER_REQUESTS_ACCESS_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← التسميات | /Designations | [القائمة L144](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:144>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Designations | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/designations/designation.routes.ts:6>) | [DesignationsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/designations/list/list.component.ts>) | — | مفتوح |
| /Designations/** | تحويل | [المسار L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/designations/designation.routes.ts:11>) | إلى ./ | — | مفتوح |

<a id="area-audittrail"></a>

### سجل التدقيق · /auditTrail

[/auditTrail](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-audittrail) · [تعريف المدخل L1694](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1694>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجل التدقيق | /auditTrail | [القائمة L1469](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1469>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /auditTrail | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/auditTrail/audittrail.routes.ts:5>) | [AuditTrailComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/auditTrail/list/list.component.ts>) | — | مفتوح |

<a id="area-closedleaseagreements"></a>

### closed Lease Agreements · /closedLeaseAgreements

[/closedLeaseAgreements](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-closedleaseagreements) · [تعريف المدخل L1701](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1701>) · [سياق الوحدة](../LEASE_CURRENT_STATE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /closedLeaseAgreements | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts:8>) | [LeaseAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/list/list.component.ts>) | — | مفتوح |
| /closedLeaseAgreements/view/:id | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts:9>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts>) | — | مفتوح |
| /closedLeaseAgreements/details/:id | واجهة | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/closedLeaseAgreements/closedLeaseAgreements.routes.ts:10>) | [DetailsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Lease/LeaseAgreement/components/details/details.component.ts>) | — | مفتوح |

<a id="area-messagelogs"></a>

### سجلات الرسائل · /messageLogs

[/messageLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-messagelogs) · [تعريف المدخل L1708](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1708>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجلات الرسائل | /messageLogs | [القائمة L1470](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1470>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /messageLogs | واجهة | [المسار L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/messageLogs/messageLogs.routes.ts:6>) | [MessageLogsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/messageLogs/list/list.component.ts>) | — | مفتوح |

<a id="area-datareset"></a>

### مسح البيانات · /DataReset

[/DataReset](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-datareset) · [تعريف المدخل L1715](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1715>) · [الدليل](../COMPANY_DATA_RESET_MAINTENANCE_EVOLUTION_PLAN.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المستخدمون والنظام ← مسح البيانات | /DataReset | [القائمة L1455](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1455>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /DataReset | واجهة | [المسار L1715](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1715>) | [DataResetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/DataReset/data-reset.component.ts>) | — | مفتوح |

<a id="area-errorlogs"></a>

### سجلات الأخطاء · /errorLogs

[/errorLogs](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-errorlogs) · [تعريف المدخل L1723](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1723>) · [سياق الوحدة](../ADMINISTRATIONS_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الإدارة ← المراقبة والسجلات ← سجلات الأخطاء | /errorLogs | [القائمة L1471](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1471>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /errorLogs | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts:5>) | [ErrorLogsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ErrorLogs/list/list.component.ts>) | — | مفتوح |
| /errorLogs/details/:id | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts:7>) | [ErrorLogsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ErrorLogs/list/list.component.ts>) | — | مفتوح |
| /errorLogs/create | تحويل | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Administration/ErrorLogs/errorLogs.routes.ts:8>) | إلى ./ | — | مفتوح |

<a id="area-staffalerts"></a>

### التنبيهات · /staffAlerts

[/staffAlerts](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-staffalerts) · [تعريف المدخل L1730](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1730>) · [سياق الوحدة](../STAFF_CURRENT_STATE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الموظفون ← التنبيهات | /staffAlerts | [القائمة L150](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:150>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /staffAlerts | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/alerts/alerts.routes.ts:5>) | [AlertsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Staff/alerts/components/alerts/list.component.ts>) | — | مفتوح |

<a id="area-bankreconciliation"></a>

### التسوية البنكية · /BankReconciliation

[/BankReconciliation](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-bankreconciliation) · [تعريف المدخل L1737](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1737>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_RECONCILIATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← التسوية البنكية | /BankReconciliation | [القائمة L1090](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1090>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BankReconciliation | واجهة | [المسار L9](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Bank Reconciliation/BankReconciliation.routes.ts:9>) | [BankReconciliationcomponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/Bank Reconciliation/components/list/list.component.ts>) | — | مفتوح |

<a id="area-reconciliationreport"></a>

### تقرير التسويات البنكية · /reconciliationReport

[/reconciliationReport](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-reconciliationreport) · [تعريف المدخل L1744](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1744>) · [سياق الوحدة](../JOURNAL_ENTRIES_DECISION_SHEET.md) · [الوصول](../Authorization/BANK_RECONCILIATION_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الخدمات المصرفية ← تقرير التسوية | /reconciliationReport | [القائمة L1096](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1096>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /reconciliationReport | واجهة | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ReconciliationReport/ReconciliationReport.routes.ts:8>) | [ReconciliationReportComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Banking/ReconciliationReport/components/reconciliation-report/list.component.ts>) | — | مفتوح |

<a id="area-budget"></a>

### الموازنة · /Budget

[/Budget](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-budget) · [تعريف المدخل L1751](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1751>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/BUDGET_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← الميزانية | /Budget | [القائمة L1168](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1168>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /Budget | واجهة | [المسار L7](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Budget/budget.routes.ts:7>) | [BudgetComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/Budget/components/budget/budget.component.ts>) | — | مفتوح |

<a id="area-budgetvariance"></a>

### انحراف الموازنة · /BudgetVariance

[/BudgetVariance](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-budgetvariance) · [تعريف المدخل L1758](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1758>) · [سياق الوحدة](../ACCOUNTING_SYSTEM_PORTABILITY_AND_IMPLEMENTATION_PLAN_AR.md) · [الوصول](../Authorization/ACCOUNT_STATEMENTS_ACCESS_ADOPTION_FINAL_RECONCILIATION.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الحسابات ← التقارير ← التقارير العامة ← تباين الميزانية | /BudgetVariance | [القائمة L1181](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1181>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /BudgetVariance | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BudgetVariance/budget-variance.routes.ts:5>) | [BudgetVarianceComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Accounts/BudgetVariance/components/budget-variance/budget-variance.component.ts>) | — | مفتوح |

<a id="area-supportrequest"></a>

### طلبات الدعم · /SupportRequest

[/SupportRequest](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supportrequest) · [تعريف المدخل L1765](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1765>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الدعم الفني ← طلبات الدعم | /SupportRequest | [القائمة L1539](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1539>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupportRequest | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Support/SupportRequest/supportrequest.routes.ts:5>) | [SupportRequestsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Support/SupportRequest/components/list/list.component.ts>) | — | مفتوح |

<a id="area-supportslaagreement"></a>

### اتفاقيات مستوى خدمة الدعم · /SupportSlaAgreement

[/SupportSlaAgreement](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-supportslaagreement) · [تعريف المدخل L1772](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/pages/routing.ts:1772>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

| مسار القائمة | الرابط | موضع التعريف |
| --- | --- | --- |
| الدعم الفني ← اتفاقيات مستوى خدمة الدعم | /SupportSlaAgreement | [القائمة L1543](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:1543>) |

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /SupportSlaAgreement | واجهة | [المسار L5](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Support/SupportSlaAgreement/support-sla-agreement.routes.ts:5>) | [SupportSlaAgreementsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/Support/SupportSlaAgreement/components/list/list.component.ts>) | — | مفتوح |

<a id="area-auth"></a>

### الدخول والتسجيل · /auth

[/auth](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-auth) · [تعريف المدخل L6](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/app.routes.ts:6>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /auth | مكوّن أب | [المسار L10](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:10>) | [AuthComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth.component.ts>) | — | مفتوح |
| /auth | تحويل | [المسار L14](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:14>) | إلى login | — | مفتوح |
| /auth/login | واجهة | [المسار L19](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:19>) | [LoginComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/components/login/login.component.ts>) | — | مفتوح |
| /auth/registration | واجهة | [المسار L24](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:24>) | [RegistrationComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/components/registration/registration.component.ts>) | — | مفتوح |
| /auth/forgot-password | واجهة | [المسار L28](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:28>) | [ForgotPasswordComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/components/forgot-password/forgot-password.component.ts>) | — | مفتوح |
| /auth/logout | واجهة | [المسار L32](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:32>) | [LogoutComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/components/logout/logout.component.ts>) | — | مفتوح |
| /auth | تحويل | [المسار L36](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:36>) | إلى login | — | مفتوح |
| /auth/** | تحويل | [المسار L37](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/auth/auth-routing.module.ts:37>) | إلى login | — | مفتوح |

<a id="area-error"></a>

### صفحات الخطأ · /error

[/error](SYSTEM_SCREEN_REVIEW_TRACKER.md#ui-error) · [تعريف المدخل L11](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/app.routes.ts:11>) · [الصلاحيات](../Authorization/MODULE_PERMISSIONS_COVERAGE.md)

دون رابط قائمة ثابت. راجع الاستدعاء من مدخل آخر أو التحويل.

| المسار | التصنيف | الدليل | المكوّن أو التحويل | ربط إضافي | QA ودليل |
| --- | --- | --- | --- | --- | --- |
| /error | مكوّن أب | [المسار L8](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors-routing.module.ts:8>) | [ErrorsComponent](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors.component.ts>) | — | مفتوح |
| /error/404 | واجهة | [المسار L12](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors-routing.module.ts:12>) | [Error404Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/error404/error404.component.ts>) | — | مفتوح |
| /error/500 | واجهة | [المسار L16](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors-routing.module.ts:16>) | [Error500Component](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/error500/error500.component.ts>) | — | مفتوح |
| /error | تحويل | [المسار L20](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors-routing.module.ts:20>) | إلى 404 | — | مفتوح |
| /error/** | تحويل | [المسار L21](<G:/test/sigm-ang/SiGmaAngularFrontEnd/src/app/modules/errors/errors-routing.module.ts:21>) | إلى 404 | — | مفتوح |

<a id="platform"></a>

## بوابة المنصة ومناظر MVC

تُراجع في مسار منفصل مع [حالة المنصة](../SUBSCRIPTION_PLATFORM_CURRENT_STATE.md) و[انتقال الشركة إلى نظام التشغيل](../SUBSCRIPTION_ONBOARDING_ERP_HANDOFF_CONTRACT_FREEZE.md). تحقق من أثر حالة الشركة وخطتها في الدخول والوحدات. لا تخلط فاتورة اشتراك المنصة بفاتورة مستأجر سيارة. اسم منظر MVC لا يثبت رابطًا عامًا متاحًا.

| المسار في البوابة | التعريف | المكوّن أو التحويل | QA |
| --- | --- | --- | --- |
| / | [المصدر L5](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/app.routes.ts:5>) | [LandingComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/pages/landing/landing.component.ts>) | مفتوح |
| /admin/login | [المصدر L6](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/app.routes.ts:6>) | [LoginComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/auth/components/login/login.component.ts>) | مفتوح |
| /admin | [المصدر L7](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/app.routes.ts:7>) | [LayoutComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/layout/layout.component.ts>) | مفتوح |
| /admin | [المصدر L9](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:9>) | [RegistrationHomeComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/home/registration-home.component.ts>) | مفتوح |
| /admin/overview | [المصدر L10](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:10>) | [OperationsOverviewComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Operations/components/overview/operations-overview.component.ts>) | مفتوح |
| /admin/tenants | [المصدر L11](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:11>) | [TenantDirectoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts>) | مفتوح |
| /admin/trial-requests | [المصدر L12](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:12>) | [TenantDirectoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts>) | مفتوح |
| /admin/archived-companies | [المصدر L13](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:13>) | [TenantDirectoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/directory/tenant-directory.component.ts>) | مفتوح |
| /admin/tenants/new | [المصدر L14](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:14>) | [RegistrationCreatePageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts>) | مفتوح |
| /admin/tenants/:tenantId/complete-request | [المصدر L15](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:15>) | [RegistrationCreatePageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts>) | مفتوح |
| /admin/tenants/:tenantId | [المصدر L16](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:16>) | [CompanyDetailsComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/company-details/company-details.component.ts>) | مفتوح |
| /admin/tenant-registrations | [المصدر L17](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:17>) | [RegistrationQueueComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/queue/registration-queue.component.ts>) | مفتوح |
| /admin/tenant-registrations/:registrationId/resume | [المصدر L18](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:18>) | [RegistrationCreatePageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts>) | مفتوح |
| /admin/tenant-registrations/:registrationId | [المصدر L19](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:19>) | [RegistrationDetailsComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/details/registration-details.component.ts>) | مفتوح |
| /admin/quotes | [المصدر L7](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts:7>) | [QuoteListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Quotes/components/list/quote-list.component.ts>) | مفتوح |
| /admin/quotes/:quoteId/onboard | [المصدر L8](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts:8>) | [RegistrationCreatePageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/components/create/registration-create-page.component.ts>) | مفتوح |
| /admin/quotes/:quoteId | [المصدر L9](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Quotes/quotes.routes.ts:9>) | [QuoteDetailsComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Quotes/components/details/quote-details.component.ts>) | مفتوح |
| /admin/catalogue | [المصدر L4](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts:4>) | [CatalogueListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/components/list/catalogue-list.component.ts>) | مفتوح |
| /admin/catalogue/:productId/plans/new | [المصدر L5](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts:5>) | [PlanBuilderPageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/components/plan-builder/plan-builder-page.component.ts>) | مفتوح |
| /admin/catalogue/:productId/plans/:planId/edit | [المصدر L6](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts:6>) | [PlanBuilderPageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/components/plan-builder/plan-builder-page.component.ts>) | مفتوح |
| /admin/catalogue/:productId | [المصدر L7](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/catalogue.routes.ts:7>) | [CatalogueDetailsPageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Catalogue/components/details/catalogue-details-page.component.ts>) | مفتوح |
| /admin/subscriptions | [المصدر L4](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Subscriptions/subscription-operations.routes.ts:4>) | [SubscriptionListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Subscriptions/components/operator-list/subscription-list.component.ts>) | مفتوح |
| /admin/subscriptions/:subscriptionId | [المصدر L5](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Subscriptions/subscription-operations.routes.ts:5>) | [SubscriptionDetailsPageComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Subscriptions/components/operator-details/subscription-details-page.component.ts>) | مفتوح |
| /admin/finance | [المصدر L4](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts:4>) | invoices | مفتوح |
| /admin/finance/invoices | [المصدر L5](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts:5>) | [InvoiceListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/components/list/invoice-list.component.ts>) | مفتوح |
| /admin/finance/invoices/:invoiceId | [المصدر L6](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts:6>) | [InvoiceDetailsComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/components/details/invoice-details.component.ts>) | مفتوح |
| /admin/finance/payments | [المصدر L7](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts:7>) | [FinanceRegisterComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/components/register/finance-register.component.ts>) | مفتوح |
| /admin/finance/refunds | [المصدر L8](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/finance.routes.ts:8>) | [FinanceRegisterComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Finance/components/register/finance-register.component.ts>) | مفتوح |
| /admin/audit | [المصدر L24](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:24>) | [AuditListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Audit/components/list/audit-list.component.ts>) | مفتوح |
| /admin/add-ons | [المصدر L25](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:25>) | [InventoryListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts>) | مفتوح |
| /admin/coupons | [المصدر L26](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:26>) | [InventoryListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts>) | مفتوح |
| /admin/company-domains | [المصدر L27](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:27>) | [InventoryListComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/Inventory/inventory-list.component.ts>) | مفتوح |
| /admin/usage-history | [المصدر L28](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:28>) | [UsageHistoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts>) | مفتوح |
| /admin/usage-snapshots | [المصدر L29](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:29>) | [UsageHistoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts>) | مفتوح |
| /admin/usage-violations | [المصدر L30](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:30>) | [UsageHistoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts>) | مفتوح |
| /admin/provisioning-steps | [المصدر L31](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:31>) | [UsageHistoryComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/UsageHistory/usage-history.component.ts>) | مفتوح |
| /admin/guide | [المصدر L32](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/TenantRegistration/tenant-registration.routes.ts:32>) | [RegistrationGuideComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/UserGuide/registration-guide.component.ts>) | مفتوح |
| /** | [المصدر L14](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/app.routes.ts:14>) | [NotFoundComponent](<G:/test/sigm-ang/SiGma/SiGmaCustomerPortal/src/app/modules/errors/not-found.component.ts>) | مفتوح |

| منظر MVC | الدليل | QA |
| --- | --- | --- |
| Account/Login | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Account/Login.cshtml>) | مفتوح |
| Admin/Form | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Admin/Form.cshtml>) | مفتوح |
| Admin/Index | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Admin/Index.cshtml>) | مفتوح |
| Admin/Resource | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Admin/Resource.cshtml>) | مفتوح |
| Home/Index | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Home/Index.cshtml>) | مفتوح |
| Home/Privacy | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Home/Privacy.cshtml>) | مفتوح |
| Shared/Error | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/Shared/Error.cshtml>) | مفتوح |
| TenantRegistration/Create | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/TenantRegistration/Create.cshtml>) | مفتوح |
| TenantRegistration/Guide | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/TenantRegistration/Guide.cshtml>) | مفتوح |
| TenantRegistration/Result | [المصدر](<G:/test/sigm-ang/SiGma/SiGma.CustomerMVC/Views/TenantRegistration/Result.cshtml>) | مفتوح |
