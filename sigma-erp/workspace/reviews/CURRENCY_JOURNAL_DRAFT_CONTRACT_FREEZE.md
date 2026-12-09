# عقد عملة مسودة قيد اليومية

| البند | القيمة |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| التاريخ | 2026-11-04 |
| التفويض | استكمال تنفيذ خطة العملات المعتمدة |
| النطاق | قيد يومية يدوي معلق؛ اختيار العملة ومعاينة التحويل وحفظ نسخ الاستخدام |

## السياسات والحدود

تستهلك الشريحة قرارات المستخدم المعتمدة دون إعادة فتحها. تغيير العملة يحول المدخلات الحالية غير المحفوظة للحفاظ على قيمتها الأساسية؛ تغيير التاريخ أو تحديث السعر يبقي مبالغ العملة الأصلية. لا تعاد تسعير عملية حفظ عادية. يبقى ترحيل/تخصيص الأجنبية مقفولًا حتى توصيل بقية الدورة. لا تغيير لقيد مصدر أو افتتاحي أو معتمد/مرحل/ملغى أو مخصص أو ذي فترة أصل مغلقة. لا قيد فرق/تقريب يولد هنا.

يبقى Debit/Credit في كيان السطر مبالغ أساسية18,2 لمستهلكي الدفاتر الحاليين. يضاف CurrencyDebit/CurrencyCredit اختياريان22,6؛ التاريخ القديم يقرأ الأصل من الأساسي فقط عندما لا يوجد أصل محفوظ. يضاف RowVersion إلى القيد، وVersion إلى تفاصيله وطلب تحديثه. الحد الحالي للأساسية0–2 يبقى قائمًا؛ الأجنبية0–6. الكسور الزائدة المدخلة ترفض حتى إذا كانت أصفارًا. التقريب للحساب فقط AwayFromZero بواسطة FinancialNumberPolicy.ConvertCurrencyAmount وBigInteger. يجب أن تتوازن مبالغ الأصل والأساسي؛ سطر موجب يقرب إلى صفر أو فرق أساس غير موزع يرفض الحفظ برسالة واضحة، دون اختلاق سطر محاسبي.

## النقل والحساب

تبقى C# decimal/decimal? في DTOs، وتتبنى خصائص المال في Add/Update/Detail/Preview محول JSON نصيًا صارمًا (لا JSON number ولا أس/موجب/فراغ/فواصل،16+6). يتأكد الخادم من كسور العملة بعد القراءة. تعرض الواجهة نصوصًا وتحسب الجمع عبر المالك المشترك؛ لا Number للأموال أو السعر. قائمة القيود تحتفظ بمعنى Amount الأساسي وعقدها الحالي في هذه الشريحة؛ تفاصيل القيد/الطباعة وحدها تتبنى الأصل/الأساسي النصي، ولا تفتح فرزًا أو فلترة محلية نقدية جديدة.

تضيف Add/Update: CurrencyId اختياري (null يعني الأساسية لإنشاء جديد)، CurrencyPreview اختياري من النوع JournalVoucherCurrencySnapshotVM؛ Update يضيف Version مطلوبًا. CurrencyPreview توقع لسعر معروض، وليس صلاحية ولا مبلغًا مشتقًا موثوقًا. يقارن الخادم كامل توقع الهدف مع جدوله تحت قفل Currency نفسه قبل الحساب والحفظ؛ تغير السعر/إدراج سعر أنسب أو النسخة يرفض ويطلب إعادة المعاينة. يمكن تعديل الأموال بعد قبول المعاينة، ويعيد الخادم حساب الأساسي من المدخلات عند الحفظ. لا يرسل العميل إجماليات أو أساسيًا موثوقًا.

نوع JournalVoucherCurrencySnapshotVM: UsageId:int?، RecognitionDate:string(yyyy-MM-dd)، Quote:CurrencyRateQuoteVm القائم بجميع خصائصه (CurrencyId/Code/DecimalPlaces، BaseCurrencyId/Code/DecimalPlaces، RateId/Date/ToBase). UsageId هو دليل محفوظ فقط؛ هدف المعاينة بلا UsageId.

نقطة POST JournalVoucher/CurrencyPreview تأخذ JournalVoucherCurrencyPreviewRequestVM: Id:int?، Version:string?، Source:JournalVoucherCurrencySnapshotVM?، TargetCurrencyId:int، TargetDate:DateTime، Lines:List<JournalVoucherCurrencyPreviewLineVM>. نوع السطر يملك Debit/Credit decimal? نصيين. المصدر null يعني لقطة المحفوظ إن وجدت، أو الأساسية للمسودة الجديدة/القديمة الأساسية؛ لا يستنتج سعرًا تاريخيًا لأجنبية بلا دليل. المصدر ذو UsageId يطابق لقطة القيد الحالية كاملة؛ المصدر غير المحفوظ يطابق جدول الأسعار في تاريخ اعترافه، لدعم تحويلات متتالية غير محفوظة. تعتمد المعاينة على Lines المرسلة الآن، لا مبالغ المخزن. تغير التاريخ فقط يبقي الأصل؛ تغير العملة يحول الأصل×سعر المصدر÷سعر الهدف مرة بكسور الهدف. يجوز معاينة صفوف صفرية/غير متوازنة؛ الحفظ هو حد التوازن والسطور الموجبة.

نتيجة JournalVoucherCurrencyPreviewVM: Source/Target من نوع اللقطة؛ Lines:List<JournalVoucherCurrencyPreviewResultLineVM> يحمل Debit/Credit/BaseDebit/BaseCredit decimal? نصيين؛ TotalDebit/TotalCredit/BaseTotalDebit/BaseTotalCredit/BaseDebitDifference/BaseCreditDifference decimal نصية. الفروق توضح فقد التقريب من إعادة التعبير، وليست قيودًا. تبقى خصائص الهوية والكميات والنسب خارج التحويل. التفاصيل تضيف CurrencySnapshot، Version، MoneyDecimalPlaces/BaseMoneyDecimalPlaces، BaseTotalDebit/BaseTotalCredit؛ Debit/Credit وإجماليات الأصل نصوص JSON، والسطر يضيف BaseDebit/BaseCredit للعرض والطباعة.

## الذرية ودليل الاستخدام

يحتفظ CurrencyRateUsage بكل الدليل القديم: Revision يبدأ1 وPreviousUsageId اختياري Restrict، وunique(SubscriptionId,SourceType,SourceGuid,Revision). التغيير المعتمد ينشئ دليلًا جديدًا previous+1 ويحول FK الحالي فقط؛ لا يعدل أو يحذف الدليل القديم. إضافة أسعار جديدة تظل ممكنة؛ كل سعر استعمل يظل مقفولًا.

خدمة القيد تأخذ قفل JournalVoucherAllocation ثم قفل Currency ضمن معاملة واحدة، وتفحص Version ومصدر القيد/فترته/تخصيصه؛ تحسب الأساسي وتجيز تبديل اللقطة على DbContext بطلب داخلي محدود بالقيد واللقطة القديمة والهدف المتوقع. يعيد حد الحفظ التحقق من المخزن والهدف تحت القفل؛ لا حقل client يجيز تغيير FK، وتزال الإجازة بعد محاولة الحفظ. لا تغير لقطة ordinary save؛ تغيير التاريخ/العملة أو تحديث السعر يحتاج توقعًا مقبولًا. يحتفظ FK بتزامنه وRowVersion يمنع ضياع تحديث السطور. التاريخ القديم بلا لقطة يبقى كذلك في حفظ عادي؛ الأساسية القديمة يمكن أخذ لقطة أولى بعد معاينة صريحة فقط. فشل المعاملة لا يترك دليلًا.

## الواجهة والمالكون

الشكل08؛ خلفية النمط15. يبقى EditorTabs/EditableRows/EditableCollectionTable/DocumentUploadTracker/ReferenceLookupBindings/ConfirmationDialog/StateMessage مالكي التفاعل. تستخدم المعاينة حقول هدف منفصلة وزر معاينة؛ لا تعدل العملة/التاريخ/الأموال الحالية قبل القبول. إلغاء المعاينة يحفظ المسودة. تتضمن busy/freeze/discard/route/context/cancel/error/Retry الموجودة. يحظر حفظ تاريخ/عملة مختلفة عن المقبول. مصدر العملات هو reference cache الحالي؛ السياسة والمعاينة قراءات تشغيلية مباشرة. طلب المعاينة له page loader عند بدء الاشتراك وإطلاق finalize، ولا كاش. دليل القيود عربي/إنجليزي ضمن القارئ القائم. لا permission API جديد.

## الأدلة والمطابقة

الكتب: Master1/4/5/7؛ BE2/3/5/8/15؛ UI13/14/19/22/28 وشكل08، وفحص الحزم الثماني ناجح. المرجع الشكلي Workshop/Job/components/editor، والخلفية InvoiceService. الأدلة المقروءة في المصالحة السابقة: سبيد2026-10-28 R0317/C1362، application.js:366468–367444، البصمة9C0E7A627A1FAFF5822525409A2FBD30DCE74B5C26D00DD63A2F5ABCCD24FC75؛ العملات69–74، الجمع405–438، السعر447–459/571–583، الطرف829–848، الحفظ872–873، الافتراضي918–932. الفصل11 وS045/S243/S219 ودورة الحسابات121–140. اختيار عملة matched بعد التنفيذ؛ السعر الثابت ومطابقة عملة الطرف excluded بقرار المستخدم؛ المعاينة المؤرخة missing في المرجع وتنفذ بقرارات الخطة، لا باستنتاج حساب خادم من واجهة سبيد. مكمل أودو19 المثبت في خطة العملات يشرح تعدد العملات وفروقها؛ لا سياسة مالية جديدة تعتمد عليه هنا. لا صور مرفقة.

الاستعلامات محدودة برأس واحد ولقطة واحدة وتعريفات العملتين وسعر as-of واحد، لا لكل سطر. الفهارس القائمة للسعر(SubscriptionId,CurrencyId,RateDate) وللمصدر بعد إضافة Revision مرشحة؛ لا فهرس جديد آخر بلا خطة SQL. قياس SQL/time/race/RTL/print/export معلق للمالك. الهجرة المقترحة ExtendJournalDraftCurrencySnapshots (الأصل22,6 وrowversion وتسلسل الاستخدام)، أو يجمعها المالك مع الهجرات السابقة غير المنشأة؛ لا migration/ModelSnapshot يعدل هنا.

الملكية: الجذر يملك خدمة المعاينة/الحفظ وحد DbContext وتسلسل الاستخدام والعقود والتكامل. مسار خلفية مستقل يملك DTOs/محولات JSON وكيان/تهيئة القيد وسطره وملفي AutoMapper/interface/controller فقط. مسار واجهة مستقل يملك JVs editor/models/service ودليل القيود ومفاتيح ترجمته وtsconfig عند اللزوم فقط. لا تداخل ولا تعديل تغييرات الزملاء. مراجعة مستقلة محدودة بعد الدمج؛ لا تشغيل محظور.

## ملحق مستهلك التفاصيل — 2026-11-04

أظهر البحث المباشر مستهلكًا قائمًا آخر لنفس DetailVM: exportDetails داخل قائمة القيود. يمتد التصدير التفصيلي وحده إلى عملة المبالغ والأساسية وسعر/تاريخ اللقطة والمدين/الدائن الأساسي وتحذير الأصل المفقود، مع formatExactMoney ونصوص Excel. لا تغيير لـListVM أو أعمدة القائمة/التقرير الإجمالي أو معنى Amount الأساسي. لا تتحول النقطة إلى جلب تشغيلي جديد؛ نفس تفاصيل السجلات المطلوبة للتصدير موجودة بالفعل.

## ملحق تكامل المصدر — 2026-11-04

أثبت فحص النماذج أن القيود الأجنبية التاريخية/المولدة يمكن أن تحمل سعر استخدام دون أصل مالي محفوظ؛ حقلا Debit/Credit فيها أساسيان. يضيف DetailVM العلم AmountsAreBaseCurrency، وتفحص الخدمة HasOriginalAmounts الداخلي المشتق من وجود الأصلين بكل سطر. عند غياب الأصل لأجنبية يعرض الموروث بالكسور الأساسية وتحذير صريح، ويختار مجموع/طباعة العملة الأساسية أو تسميتها العامة عند غياب دليل الرمز. لا يحول أو يعيد تسعير قيد يدوي أجنبي بلا الأصل الموثق، ولا يستنتج مبلغًا تاريخيًا بقسمة الأساسي على سعر مفترض. القديمة الأساسية ذات CurrencyId=null تحتفظ به وباللقطة الفارغة في ordinary save؛ أخذ أول لقطة يتطلب معاينة صريحة. هذا سد لتعارض تمثيل قديم مع قرار منع إعادة تسعير التاريخ، وليس backfill أو تغيير سياسة مالية.

## Owner clarification — automatic currency preview, 2026-12-08

The owner requires JV to follow the selection interaction in Payment and UI19. This decision supersedes the manual Preview button and the preview page loader described above. The target currency and date remain separate from the applied voucher values until confirmation.

| State | Editor behavior |
|---|---|
| Open a new or saved voucher | Initialize the controls from the company base currency or saved voucher. The first preview begins with a user edit. |
| Change currency or enter a valid date | Automatically request the existing JournalVoucher.PreviewCurrency action using the target, the current journal lines and the accepted or saved snapshot. Typed dates trigger the request once the full day, month and four-digit year are valid. Choosing the current date again refreshes a foreign quote. |
| Fetching the quote or awaiting confirmation | Show the inline loading badge beside Currency. Keep the amount fields stable and prevent Save. The shared confirmation displays the proposed rate, original and base totals, and rounding differences. |
| Apply | Update the draft currency, date, line amounts and precision together. A foreign currency shows its accepted rate and effective date beside Currency. Company base currency shows its code and a single set of amounts. |
| Cancel the confirmation | Restore the applied currency and date in the controls and retain the draft amounts and previous quote. |
| Preview fails | Show the error with Retry. Keep the target available for correction and prevent Save while it differs from the applied currency or date. |
| Access is revoked or the context changes | Cancel a protected preview and ignore its late response. |
| View and print | Present the saved data and saved rate evidence. |

For example, start with a balanced draft containing a debit and a credit of 100 USD each. Select EUR and accept a quote of 1 EUR = 2 USD. The editor shows 50 EUR on each side and 100 USD as the base equivalent of each total. Canceling the confirmation restores USD and keeps both 100 USD inputs.

The journal preview action requires its independent permission and returns the proposed debit and credit for each line, including base amounts and rounding differences. The backend request, monetary calculations, saved amount validation, optimistic concurrency, posting and allocation contracts remain in force.

## Owner correction — one voucher date, 2026-12-08

The Payment editor has one Date field. Apply that presentation to JV. This corrects the previous JV editor layout that exposed a separate target date. The earlier preview lifecycle still governs the pending draft values internally.

| Concern | Owner and reference | Required behavior in JV |
|---|---|---|
| Date input | Payment details Date field, UI17 and UI19 | The voucher has one visible Date field. The editor uses it for both the voucher date and the automatic currency lookup. The read view shows the applied voucher date. |
| Effective rate | JournalVoucher.PreviewCurrency and CurrencyService.GetRateAsync | Selecting a currency uses the voucher date already in the editor. The service reads the latest applicable rate on or before that date. Changing Date requests a quote for the new date. |
| Rate details | Shared DocumentCurrencyRateComponent, UI19 | The Currency badge shows the rate, both currency codes and the rate effective date. The rate effective date can precede the voucher date. The base currency shows its code. |
| Apply and cancel | JV preview and shared confirmation | Confirming applies the affected draft values together. Canceling restores the previous date and currency in the same fields and retains the earlier amounts. |

For a voucher dated 8 December, selecting EUR can show a rate dated 6 December when that is the latest applicable entry in the rate table. The voucher date stays 8 December. The user edits Date only when the voucher itself needs a different date.
