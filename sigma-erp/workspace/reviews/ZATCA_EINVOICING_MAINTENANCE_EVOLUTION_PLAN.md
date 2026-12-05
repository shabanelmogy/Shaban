# تطبيق الفوترة الإلكترونية السعودية (ZATCA) على سيجما — Maintenance / Evolution Plan

| | |
|---|---|
| Status | Blocked |
| Owner verification pending | yes |
| Date | 2026-12-01 |
| Tier | L (تكامل خارجي، وأثر على الفواتير والإشعارات والعملاء والفروع والضريبة) |
| Packet | `PLAN-00-maintenance-evolution.md` (قُرئ؛ فحص `-Check` لم يُشغَّل، انظر حدود الفحص) |
| Scope mode | تخطيط فقط. لا تعديل مصدر، لا ترحيلات، لا بناء ولا اختبارات |
| الخطة المكملة | `ZATCA_SERVICE_GENERIC_PLAN.md` في مشروع sigma على claude.ai (الخدمة العامة) |

> **سبب الحالة Blocked:** المحوّل يعتمد على مراجعة الفواتير الجارية الآن عند المالك،
> وعلى القرارات D-01 وD-03 إلى D-06 وD-08 وD-10 وD-11.

### سجل التغيير

| التاريخ | التغيير | السبب |
|---|---|---|
| 2026-12-01 | النسخة الأولى: خطة واحدة للخدمة وتطبيقها على سيجما | — |
| 2026-12-01 | فُصلت الخدمة في خطة عامة مستقلة. بقي هنا تطبيقها على سيجما فقط. نُقلت القرارات D-02 وD-07 وD-09 وD-12 وD-13 وD-14 إلى الخطة العامة باسم G-03 وG-01 وG-02 وG-06 وG-04 وG-05 | قرار المالك: الخطة عامة أولًا ثم تخصيص سيجما، وتغطية كل الحالات في الخدمة |
| 2026-12-01 | الخطة العامة أصبحت الإصدار 2 بعد دراسة `ksa_compliance`. قائمة أسئلة الربط صارت القسم ٢٠ فيها. أُضيف سؤالان لكل مستند: وسيلة الدفع، وما يحدث للمستند في سيجما عند الرفض | طلب المالك خطة كاملة |

---

## ١. الهدف والحدود

**الهدف:** أن ترسل سيجما فواتيرها وإشعاراتها إلى خدمة ZATCA العامة، وتعرض حالتها
داخل الشاشات الحالية، وتمنع تسليم الفاتورة الضريبية قبل اعتمادها.

**قرارات المالك المسجلة (2026-12-01):**

- خدمة عامة مستقلة، وسيجما تستخدمها.
- الخدمة تُبنى أولًا كمشروع منفصل، ثم تُطبَّق داخل سيجما.
- الواجهة Angular بنفس هيكل سيجما.
- الخطة العامة أولًا، والخدمة تغطي كل الحالات، وتفاصيل سيجما تأتي من مراجعة الفواتير.

**داخل النطاق:** المحوّل، وصندوق الإرسال، والبيانات الناقصة في سيجما، وقواعد التعديل
والإشعارات، والحالة في الشاشات، ونقل `modules\Zatca` إلى سيجما.

**خارج النطاق:** الخدمة نفسها (الخطة العامة)، والإقرار الضريبي السعودي، وفواتير الموردين.

---

## ٢. الإفصاح الافتتاحي والمصادر المقروءة فعلًا

### وثائق سيجما

- `workspace\AGENTS.md`، و`.agents\SIGMA_WORKFLOW_RULES.md` (كاملًا).
- `.agents\workflow\guides-and-packets.md`، و`.agents\workflow\artifacts-and-report.md`.
- `.agents\skills\sigma-screen-refactor\SKILL.md`.
- `workspace\PROJECT_MAP.md`.
- `README.md`، والفهارس الثلاثة: `SIGMA_UI_PATTERNS.md`، `SIGMA_BACKEND_PATTERNS.md`، `SIGMA_FEATURE_REVIEW_MASTER.md`.
- `recipe-system\generated\PLAN-00-maintenance-evolution.md`، و`recipe-system\templates\MAINTENANCE-EVOLUTION-ARTIFACT.template.md`.
- `ui\screens\00-catalog.md`، و`01`، `02`، `06`، `09` من ملفات الشاشات.
- `ui\01-feature-folders-and-wiring.md`، `ui\02-service-and-response-wrappers.md`، `ui\26-permissions-and-route-access.md` (أول ٦٠ سطرًا).
- `references\customer-billing\README.md` (العناوين فقط).
- `reviews\FINES_TOLLS_INTEGRATION_MAINTENANCE_EVOLUTION_PLAN.md` (كسابقة للشكل).
- `reviews\INVOICE_SERVICE_BACKEND_CONTRACT_FREEZE.md`، `reviews\TAX_RETURN_REPORT_CONTRACT_FREEZE.md`، `reviews\CUSTOMER_BILLING_OPTIONS_INVOICE_REFERENCE.md`.

### Speed — الدليل والشرح (لقطة 2026-10-27)

| المصدر | ما أثبته |
|---|---|
| `Speed_Analysis_Guide.md` القسم ١٨ | الفوترة الإلكترونية مذكورة كـ"صفحة منتج أو إعلان تكامل" |
| `Requirements_Register.csv` السطر R057 | "التحقق من نطاق تكامل الفوترة الإلكترونية السعودية"، مطروح للتحليل |
| `collected.json` المصدر S126 | إعلان: المرحلة الأولى في ديسمبر 2022، والعمل على الثانية حتى نهاية 2023. لا شاشات ولا حقول ولا دورة |

### Speed — الكود المؤرخ (لقطة 2026-10-28) كخطوة منفصلة

| الملف | النتيجة |
|---|---|
| `data\routes.json` | صفر نتائج لكلمة `zatca` |
| `data\service-endpoints.csv` | صفر نتائج لكلمة `zatca` |
| `data\sidebar-screen-map.csv` | لا شاشة فوترة إلكترونية؛ نتيجة QR الوحيدة هي ملصقات المركبات |

**الخلاصة:** Speed لا يقدّم مرجعًا وظيفيًا لهذه الميزة. المرجع وثائق الهيئة (D-01).

### Odoo

لم يُقرأ. الحزمة المثبتة خاصة بالتأجير ولا تشمل الفوترة السعودية.

### مصدر سيجما (قراءة فقط)

- الواجهة: `package.json`، `angular.json`، `tsconfig.json`، `src\main.ts`، `app.config.ts`، `app.routes.ts`، `environments\environment.ts`، `pages\routing.ts` (المقطع الأول)، `shared\service\base-service.service.ts`، `shared\service\file-upload.service.ts`، وحدة `Billing\BillingInvoice` (المسارات والخدمة والنماذج).
- الخلفية: `InvoiceBase.cs`، `Invoice.cs`، `TaxAdvanceInvoice.cs`، `LimousineInvoice.cs`، `TransportationInvoice.cs`، `EquipmentRentalInvoice.cs`، `MiscellaneousInvoice.cs`، `BillingInvoice.cs`، `RentalInvoiceItem.cs`، `CreditNote.cs`، `CreditNoteDetail.cs`، `CreditNoteAllocationDetail.cs`، `DebitNote.cs`، `Branch.cs`، `AddressInfo.cs`، `Companies\Company.cs`، `Partner.cs`، `PartnerAddress.cs`، `PartnerBillingInfo.cs`، `Settings\InvoiceSettings.cs`، `Settings\SettingsProfileModel.cs`، `SubscriptionPlatformEntities.cs` (بحث بالكلمات فقط).
- التعدادات: `TaxRule`، `InvoiceCreatingType`، `InvoiceTypeCode`، `CreditNoteReason`، `CreditNoteType`، `DebitNoteType`، `TaxInclusionType`، `PaymentTypeCode`.

### المهارات

- `sigma-screen-refactor`: قُرئت. Superpowers: غير متاحة في هذه الجلسة.

### حدود الفحص

- `Generate-SigmaRecipes.ps1 -Check` لم يُشغَّل (بيئة الأوامر على الجهاز لم تعمل، ولا PowerShell في البيئة السحابية).
- ملفات المكونات في عمق ٨ مجلدات لم يمكن نسخها للقراءة.
- قائمة `references` قُرئت جزئيًا.
- خدمات سيجما (`InvoiceService` وغيرها) لم تُقرأ؛ الاعتماد على عقد التجميد المسجل.
- لا بناء ولا اختبارات ولا متصفح ولا قاعدة بيانات.

---

## ٣. مقارنة الدورة مع Speed (Master4)

| عنصر الدورة | Speed | سيجما الحالي | القرار |
|---|---|---|---|
| ربط وحدة الإصدار، وXML، والتوقيع، والإرسال | إعلان فقط | غير موجود | Excluded من Speed؛ تملكه الخدمة العامة |
| حالة المستند في شاشات الفواتير | غير مثبت | غير موجود | يُصمَّم بأنماط سيجما |
| الإشعارات الدائنة والمدينة | غير مثبت | موجودة بلا متطلبات الهيئة | Extend |

---

## ٤. جرد الوضع الحالي في سيجما (Existing-State Inventory)

| الجانب | المالك والمصدر | السلوك الحالي | الدَّين أو القيد | الدليل |
|---|---|---|---|---|
| الفواتير | `InvoiceBase` (TPT) | رأس فيه `Amount` و`Tax` و`TotalAmount` و`TaxPercent`. ستة أنواع: `Invoice`، `TaxAdvanceInvoice`، `LimousineInvoice`، `TransportationInvoice`، `EquipmentRentalInvoice`، `MiscellaneousInvoice` | لا UUID ولا حالة إرسال | `InvoiceBase.cs` وملفات الأنواع |
| الفاتورة بلا سطور | `TaxAdvanceInvoice` | `Receipt`، `Description`، `Details`، `Documents` فقط | الخدمة تقبلها بـ `lumpSum`، والمعاملة الضريبية تنتظر A-13 | `TaxAdvanceInvoice.cs` |
| سطور الفاتورة | `RentalInvoiceItem`، `LeaseInvoiceItem`، وسطور الأنواع الأخرى | لكل سطر `Amount` و`TaxPercent` و`Tax` و`TaxRule` و`FromDate`/`ToDate` | لا كود سبب إعفاء | `RentalInvoiceItem.cs` |
| فاتورة الفوترة | `BillingInvoice` (ترث `EntityBase`) | `Amount` و`Vat` و`TotalAmount` بلا عميل ولا سطور | لا يُعرف هل تُصدر لعملاء خاضعين | `BillingInvoice.cs` |
| الإشعار الدائن | `CreditNote` | `CounterReceivable`، `OnAccount`، `OnDeliveryNote`؛ `ApprovalStatus`، `IsVoided`؛ السطور قد ترتبط بـ `InvoiceId` | `OnAccount` بلا فاتورة أصلية | `CreditNote.cs`، `CreditNoteDetail.cs` |
| سبب الإشعار | `CreditNoteReason` | ١٠ قيم منها `Test` | لا نص سبب حر | `CreditNoteReason.cs` |
| الإشعار المدين | `DebitNote` | للعميل أو للمورد | لا مرجع ولا سبب | `DebitNote.cs` |
| ضريبة المستند | `FinancialNumberPolicy`، `VatPolicy` | ضريبة لكل نسبة مقرّبة مرة وتوزَّع على السطور (D4-4) | قد تختلف عن حساب الهيئة؛ الخدمة ترجع الفرق كتحذير | `CreditNoteDetail.cs` |
| السعر الشامل | `TaxInclusionType` | `TaxInclusive`، `TaxExclusive` | يُرسل في `priceIncludesTax` | `TaxInclusionType.cs` |
| فئة الضريبة | `TaxRule` | `StandardRated`، `ZeroRated`، `Exempted` | لا سبب إعفاء ولا "خارج النطاق" | `TaxRule.cs` |
| العملة | `ICurrencyDocument` | عملة أجنبية ممكنة، والسعر في `CurrencyRateUsage` | يُرسل `sarExchangeRate` | `InvoiceBase.cs` |
| بيانات البائع | `Branch` | `TRN`، `State`، `Address` نصي | لا عنوان وطني ولا سجل تجاري | `Branch.cs` |
| رقم المستأجر | `Tenant.TaxNumber` | في منصة الاشتراكات | أيهما رقم البائع؟ | `SubscriptionPlatformEntities.cs` |
| بيانات المشتري | `Company.VAT`، `PartnerBillingInfo.TRN`، `PartnerAddress` | نص، مدينة، منطقة، رمز بريدي، دولة | لا رقم مبنى ولا حي ولا شارع منفصل | `Company.cs`، `PartnerAddress.cs` |
| لقطات العميل على الفاتورة | `Invoice` | `CustomerNameSnapshot`، `CustomerTrnSnapshot`، `CustomerTaxRule` | موجودة في `Invoice` فقط | `Invoice.cs` |
| كتابة الفاتورة | `InvoiceService` | تعديل وحذف مسموحان، وقفل كتابة مشترك، والقيد بـ `JournalVoucherResolver` | يتعارض مع الهيئة بعد الإرسال | `INVOICE_SERVICE_BACKEND_CONTRACT_FREEZE.md` |
| بريد الفاتورة | `RentalInvoiceEmail` | موجود | يُمنع قبل الاعتماد للضريبية | `Models\Vouchers` |
| الإقرار الضريبي | `Reports/TaxReturn` | نموذج إماراتي | سيجما اليوم مصممة للإمارات | `TAX_RETURN_REPORT_CONTRACT_FREEZE.md` |
| الصلاحيات | UI26 | `GET /Authorization/me`، `CurrentAccessService`، `RouteAccessPolicyRegistry` | `PROJECT_MAP.md` ينفي وجود آلية (انحراف توثيق) | `ui\26`، `PROJECT_MAP.md` |
| البيانات | Master1 | تجريبية | بداية نظيفة | `AGENTS.md` |

---

## ٥. خريطة المستندات (تُملأ من مراجعة الفواتير)

الأعمدة هي قائمة "ما يحتاجه أي نظام يربط بالخدمة" في الخطة العامة (القسم ٢٠).
القيم المكتوبة من المصدر المقروء فقط؛ الباقي ينتظر المراجعة.

| مستند سيجما | النوع | السطور | السعر شامل؟ | خصومات/رسوم | فترة التوريد | المشتري | دفعة مقدمة | التصحيح | لحظة الإصدار |
|---|---|---|---|---|---|---|---|---|---|
| `Invoice` (إيجار) | 388 | `RentalItems` | المراجعة | المراجعة | `FromDate`/`ToDate` | لقطات على الفاتورة | المراجعة | المراجعة | المراجعة |
| `Invoice` (تأجير) | 388 | `LeaseItems` | المراجعة | المراجعة | المراجعة | لقطات على الفاتورة | المراجعة | المراجعة | المراجعة |
| `TaxAdvanceInvoice` | 386 أو 388 (A-13) | بلا سطور (`lumpSum`) | المراجعة | — | المراجعة | `Customer` | هي نفسها | المراجعة | المراجعة |
| `LimousineInvoice` | 388 | سطور الرحلات | المراجعة | المراجعة | المراجعة | `Customer` | المراجعة | المراجعة | المراجعة |
| `TransportationInvoice` | 388 | المراجعة | المراجعة | المراجعة | المراجعة | `Customer` | المراجعة | المراجعة | المراجعة |
| `EquipmentRentalInvoice` | 388 | المراجعة | المراجعة | المراجعة | المراجعة | `Customer` | المراجعة | المراجعة | المراجعة |
| `MiscellaneousInvoice` | 388 | `MiscInvoiceItem` | المراجعة | المراجعة | المراجعة | `Customer` | المراجعة | المراجعة | المراجعة |
| `BillingInvoice` | المراجعة (A-03) | بلا سطور | المراجعة | — | `Period` | لا عميل | — | المراجعة | المراجعة |
| `CreditNote` | 381 | `CreditNoteDetails` | المراجعة | — | — | `Customer` | — | — | `ApprovalStatus` (A-05) |
| `DebitNote` (للعميل) | 383 | `DebitNoteDetails` | المراجعة | — | — | `Customer` | — | — | `ApprovalStatus` (A-05) |

---

## ٦. جدول التغطية الوظيفية (Master2 / Master4)

| الوظيفة | الحالة في سيجما | التصنيف |
|---|---|---|
| إرسال المستند للخدمة وعرض حالته | غير موجود | missing |
| منع تسليم الضريبية قبل الاعتماد | غير موجود | missing |
| الإشعار الدائن بمرجع وسبب | المرجع اختياري، والسبب تعداد | partial |
| الإشعار المدين بمرجع وسبب | غير موجودين | partial |
| بيانات البائع المفصّلة | رقم ونص فقط | partial |
| عنوان المشتري المفصّل | ناقص | partial |
| أكواد الإعفاء | غير موجودة | missing |
| منع التعديل بعد الإرسال | التعديل مسموح | missing |

---

## ٧. قرار كل جزء (Gap Decision Table)

| الجزء | الوضع الحالي | القرار | المسؤولية المستهدفة | السبب |
|---|---|---|---|---|
| كيانات الفواتير | قائمة | Keep | سيجما تملك المستند التجاري والقيد | الخدمة تملك النسخة القانونية فقط |
| ربط مستند سيجما بمستند الخدمة | غير موجود | Create | جدول: مصدر المستند ومعرّف الخدمة والحالة | عرض الحالة ومنع التكرار |
| صندوق الإرسال | غير موجود | Create | سجل في معاملة حفظ المستند، وعامل في الخلفية | لا يضيع مستند إذا تعطلت الخدمة |
| المحوّل | غير موجود | Create | `SiGma.Business`، يبني العقد الموحد من كل نوع حسب القسم ٥ | الخطة العامة |
| تعديل وحذف الفاتورة | مسموح | Refactor | يُمنعان بعد الإرسال؛ التصحيح بإشعار | A-06 |
| الإشعارات | المرجع والسبب ناقصان | Extend | مرجع وسبب نصي إلزاميان للفروع الخاضعة | BR-KSA-56، BR-KSA-17 |
| عنوان العميل | ناقص | Extend | رقم مبنى، شارع، حي، رقم إضافي | BR-KSA-10 |
| بيانات البائع | ناقصة | قرار D-05 | ملف البائع في الخدمة، وسيجما ترسل مفتاح الفرع | الخدمة تملك `SellerProfile` |
| فئة الضريبة | بلا سبب إعفاء | Extend | كود السبب ونصه | قائمة VATEX |
| البريد والطباعة للضريبية | متاحان فورًا | Refactor | يُمنعان حتى الاعتماد | الاعتماد قبل التسليم |
| الشاشات | — | Extend | عمود الحالة وإجراء الإرسال في قوائم الفواتير والإشعارات (نوع 08، UI7 topic 07/02) | — |
| `modules\Zatca` | في المشروع المستقل | Create (نقل) | يُنسخ ويُضاف لـ `pages\routing.ts` والقائمة، وحواراته إلى `files` في `tsconfig.app.json` | UI1 |
| الإقرار الضريبي الإماراتي | قائم | Keep | خارج النطاق | — |

---

## ٨. سجل الغموض في القواعد (Logic Ambiguity Register)

| # | القاعدة أو السؤال | الدليل الحالي | الحالة | المطلوب |
|---|---|---|---|---|
| A-01 | هل سيجما تستهدف عملاء في السعودية؟ وأي المستأجرين أو الفروع؟ | الإقرار الضريبي وسالك ودرب إماراتية | Missing | D-03 |
| A-02 | رقم البائع: `Branch.TRN` أم `Tenant.TaxNumber`؟ والمجموعة الضريبية؟ | الحقلان موجودان | Conflicting | D-05 |
| A-03 | أي المستندات داخل النطاق؟ وهل `BillingInvoice` تُصدر لعملاء خاضعين؟ | القسم ٥ | Missing | المراجعة وD-04 |
| A-04 | قاعدة التصنيف: ضريبية أم مبسطة | فرد وشركة في سيجما | Uncertain | D-06 |
| A-05 | لحظة الإصدار: الحفظ أم الاعتماد أم الترحيل؟ | `ApprovalStatus` للإشعارات، والقيد للفواتير | Missing | المراجعة وD-08 |
| A-06 | التعديل والحذف بعد الإرسال | مسموحان | Conflicting | D-10 |
| A-07 | `IsVoided` بعد الإرسال | موجود | Conflicting | D-10 |
| A-08 | `OnAccount` بلا فاتورة | موجود | Conflicting | D-11 |
| A-09 | نصوص `CreditNoteReason` لـ KSA-10، وقيمة `Test` | تعداد | Derived | مراجعة المالك |
| A-10 | فرق التقريب بين D4-4 والهيئة | `ApplyDocumentTax` | Uncertain | يظهر في `totalsDifference`؛ القرار بعد أمثلة حقيقية |
| A-11 | أكواد الإعفاء والصفري | لا حقل | Missing | المالك والمحاسب |
| A-12 | سعر التحويل للريال | `CurrencyRateUsage` | Derived | تأكيد المصدر |
| A-13 | `TaxAdvanceInvoice`: هل هي 386؟ وهل الفواتير النهائية تخصمها؟ | الهيئة: الدفعة المقدمة فاتورة مستقلة 386 والنهائية تشير لها | Uncertain | المراجعة والمحاسب |
| A-14 | العنوان الوطني للبائع | نص | Missing | D-05 |
| A-15 | عنوان المشتري المفصّل | ناقص | Missing | D-06 |
| A-21 | تفرد رقم المستند | `DocumentNumberCounter` | Derived | تأكيد |
| A-22 | المستندات قبل التفعيل | تجريبية | Derived | لا رفع رجعي |
| A-23 | حالة مستند سيجما عند رفض الهيئة | — | Missing | D-08 |
| A-24 | التوقيت | `DateTime.UtcNow` | Derived | تحويل لتوقيت السعودية في المحوّل |
| A-25 | فواتير الموردين | خارج الإلزام | Confirmed | — |
| A-26 | اعتماد وثائق الهيئة مرجعًا بدل Speed | Speed بلا دليل | Missing | D-01 |
| A-28 | الصلاحيات | UI26 مقابل `PROJECT_MAP.md` | Conflicting (توثيق) | المصدر يفوز |

الأسئلة A-16 إلى A-20 وA-27 نُقلت إلى الخطة العامة (G-01 إلى G-08).

---

## ٩. القرارات المطلوبة من المالك (Decision Review)

| # | القرار | الخيارات | التوصية | يوقف الشريحة |
|---|---|---|---|---|
| D-01 | اعتماد وثائق الهيئة مرجعًا بدل Speed | نعم / لا | نعم | كل الشرائح |
| D-03 | نطاق الدول والمستأجرين | السعودية بعلم تفعيل / غيرها | السعودية بعلم لكل فرع | ت١ |
| D-04 | المستندات في الإصدار الأول | كلها / بعضها | بعد المراجعة | ت٢ |
| D-05 | مالك بيانات البائع | ملف في الخدمة / حقول في `Branch` | ملف في الخدمة، وسيجما ترسل مفتاح الفرع | ت١ |
| D-06 | قاعدة التصنيف وعنوان المشتري | آلية / يدوية | آلية مع إمكانية التجاوز | ت١ |
| D-08 | لحظة الإصدار وحالة المستند عند الرفض | الحفظ / الاعتماد / الترحيل | بعد المراجعة | ت٢ |
| D-10 | منع التعديل والحذف والإلغاء بعد الإرسال | منع / سماح | منع، والتصحيح بإشعار | ت١ |
| D-11 | الإشعار الدائن بلا فاتورة | منع / مرجع يدوي | منع | ت١ |

---

## ١٠. الترحيلات والتوافق

- **البيانات تجريبية** (Master1): بداية نظيفة، ولا رفع رجعي.
- **ترحيلات سيجما** (ينفذها المالك، بأسماء مقترحة):

```text
Add-Migration Zatca_ExtendPartnerAddressNationalAddress
Add-Migration Zatca_AddTaxExemptionReasonToInvoiceLines
Add-Migration Zatca_AddEInvoiceLinkAndOutbox
```

- **ترتيب الطرح:** بعد قبول الخدمة على `simulation`: حقول سيجما، ثم المحوّل على `simulation`، ثم فرع واحد على `core`.
- **الرجوع للخلف:** إيقاف علم التفعيل يوقف الإرسال الجديد فقط. المرسل لا يُسحب؛ تصحيحه بإشعار.

---

## ١١. الشرائح بترتيب الاعتماد

| الشريحة | الناتج | تعتمد على | المراحل والحزم | دليل الاكتمال |
|---|---|---|---|---|
| ت١ بيانات سيجما | عنوان العميل، وأكواد الإعفاء، ومرجع الإشعار وسببه، ومنع التعديل بعد الإرسال | D-01، D-03، D-05، D-06، D-10، D-11 | PHASE-01، PHASE-03، PHASE-04 | عقد مجمّد وترحيلات المالك |
| ت٢ المحوّل وصندوق الإرسال | بناء العقد الموحد لكل مستند في القسم ٥، والإرسال في الخلفية | ت١، الخدمة العامة (ش١–ش٥)، المراجعة، D-04، D-08 | PHASE-01، PHASE-05 | كل نوع مستند مقبول على `simulation` |
| ت٣ الشاشات | عمود الحالة، وإجراء الإرسال، ومنع البريد والطباعة قبل الاعتماد، ونقل `modules\Zatca` | ت٢، الخدمة العامة (ش٦) | PHASE-02، PHASE-04، PHASE-05 | دورة كاملة من فاتورة سيجما إلى حالة معتمدة |
| ت٤ المطابقة النهائية | المطابقة، ودليل المستخدم داخل التطبيق | الكل | PHASE-06 | تقرير Master7 |

---

## ١٢. مصفوفة التحقق

| الخطر | فحص المصدر | فحص آلي | فحص تشغيلي | شرط الإغلاق |
|---|---|---|---|---|
| ضياع مستند | صندوق الإرسال في نفس المعاملة | إيقاف الخدمة أثناء الحفظ | — | يُرسل بعد عودتها |
| التكرار | مفتاح المصدر | إعادة الإرسال مرتين | — | مستند واحد في الخدمة |
| تسليم الضريبية قبل الاعتماد | منع البريد والطباعة | اختبار حالة | محاولة يدوية | مرفوض |
| التعديل بعد الإرسال | منع في `InvoiceService` | اختبار وحدة | محاولة من الشاشة | مرفوض برسالة |
| فروق التقريب | `totalsDifference` | أمثلة متعددة النسب والعملات | `simulation` | فرق معروف ومقبول من المحاسب |
| تحميل الشاشات | UI22 | — | المتصفح | معلّق للمالك |

---

## ١٣. قرار التجميد

| البوابة | النتيجة |
|---|---|
| جرد الوضع الحالي | تم للكيانات والتعدادات والعقود؛ الخدمات لم تُقرأ |
| الغموض المطلوب محسوم | لا؛ ينتظر المراجعة والقرارات في القسم ٩ |
| قرارات الفجوات صريحة | نعم (القسم ٧) |
| العقود المستهدفة | العقد الموحد في الخطة العامة؛ خريطة المستندات تنتظر المراجعة |
| ترتيب التنفيذ | محدد (القسم ١١) |
| التحقق محدد قبل الكود | نعم (القسم ١٢) |
| الحالة النهائية | Blocked: مراجعة الفواتير وD-01 وD-03 إلى D-06 وD-08 وD-10 وD-11 |
