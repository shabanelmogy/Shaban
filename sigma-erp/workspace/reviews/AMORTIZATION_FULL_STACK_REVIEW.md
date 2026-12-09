| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-10-25 |

# مراجعة وتنفيذ الإطفاء

## متابعة رسائل التشغيل — ٢٠٢٦/١٠/٢٦

أرسل المالك خطأ تغيّر ربط الانشغال في الغلاف، وفشل قراءة مصادر الإطفاء بالحالة ٥٠٠، ورسالة ٤٠٩ بلا عنوان طلب أو جسم رد. هذه المتابعة إصلاح مصدر التحميل وتشخيص المصدر الحالي؛ ليست موافقة على تشغيل بناء أو اختبار أو قاعدة بيانات أو تغيير إعدادات مالية لتجاوز التعارض.

أُصلح نشر حالة التحميل في مالكها المشترك، وفق [خطة التحميل وملحقها المجمد](SHARED_LOADING_MAINTENANCE_EVOLUTION_PLAN.md) و[مراجعة المطابقة](SHARED_LOADING_FEATURE_REVIEW.md). بقيت قراءات الشاشة وعملياتها وحواجزها ودليل استخدامها كما هي؛ لا مؤقت أو كشف تغييرات إجباري خاص بالشاشة.

بالنسبة للخادم، تصحيح تركيب استعلام المصادر الموثق في القسم التالي موجود بالفعل قبل هذه الجولة؛ لم يُعدّل مصدر الخلفية الآن. فحص مستقل محدود يؤكد عدم بقاء استدعاء مؤكد غير قابل للترجمة في المسار، مع عدم ادعاء نجاح ترجمة قاعدة البيانات. الدليل المحلي: ملف خدمة الإطفاء عُدّل الساعة ٠٨:٢٣:٢٠، بينما تجميع الأعمال بجوار الملف التنفيذي عُدّل الساعة ٠٧:٣٧:٣٧، والخادم الجاري من ذلك المسار بدأ الساعة ٠٧:٣٩:٤٦ يوم ٢٦ أكتوبر بتوقيت القاهرة. القراءة اقتصرت على معلومات العملية وتواريخ الملفات؛ لم يُوقف الخادم أو يُشغل أو يُتصل بقاعدة البيانات. هذه النسخة المجمعة تسبق التصحيح الحالي؛ يجب إعادة بناء الخادم وتشغيله قبل الحكم على الإصلاح. يظل احتمال تحديث ساخن أو استثناء آخر غير مثبت دون سجل تشغيل.

المعلومات الإضافية التي أرسلها المالك تؤكد عنوان طلب المصادر وحالته فقط، دون نوع الاستثناء أو تشخيصه. ترحيل الجداول موجود في ملفات المصدر تحت اسم إضافة جدول المخصصات وجهات الاتصال بتاريخ ٢٦ أكتوبر؛ لا دليل على تطبيقه على قاعدة المالك. لا يُنشأ ترحيل مكرر ولا تُخفى مشكلة مخطط محتملة بإرجاع قائمة فارغة. إذا استمر الفشل بعد إعادة البناء والتشغيل، يلزم سجل الاستثناء المطابق؛ وعنوان طلب التعارض ونصه لازمان لتحديد رسالة ٤٠٩، ولا يُفترض أنها تخص عملة الأساس أو الفترة أو هذا الطلب.

الدعم المتوازي: أُسند فحص الخلفية للقراءة فقط إلى مستكشف واحد بالموديل الاقتصادي المعتمد، بينما نفذ الجذر إصلاح التحميل في ملفات منفصلة؛ لا تعديلات خلفية أو تضارب ملكية. جميع العقود السابقة باقية؛ لا استعلامات أو كاش أو فهارس جديدة في هذه الجولة، والاختبارات والبناء والتشغيل الفعلي معلقون عند المالك.

## تشخيص خطأ الفتح — ٢٠٢٦/١٠/٢٦

طلب المالك إصلاح رسالة الخطأ غير المتوقع عند فتح شاشة الإطفاء. النطاق إصلاح مصدري محدود لمسار قراءة المصادر وإعادة التحقق الذي يستهلك الاستعلام نفسه؛ العقود المجمدة ومساحة العمل المالية بتبويبات UI1/13، والخلفية المالية BE15، دون تغيير تجاري أو واجهة بيانات جديدة. الحزم الثماني متسقة؛ تطبيق متناسب لحزمة المرحلة١ وBE5/7/10 وMaster1/5/7، مع الرجوع إلى دليل الواجهة والكاش والتحميل السابقين في هذا الملف. لا وكلاء فرعيين لأن تشخيص السبب ثم إصلاح استعلام واحد عمل متتابع لا مساران مستقلان.

| المقارنة قبل التعديل | المرجع والمالك | القرار |
|---|---|---|
| المسار الفعلي | وصلة القائمة → pages/routing → AMORTIZATION_ROUTES → AmortizationWorkspaceComponent.ngOnInit/loadActiveTab/loadSources → GET Amortization/sources → GetSourcesAsync | الفتح الافتراضي يقرأ المصادر مع الفروع وحسابات الترحيل؛ طلب المصادر هو مسار العيب المحدد في المصدر. لا دليل تشغيلي يثبت بعد أنه الاستثناء الفعلي لدى المالك. |
| تركيب الاستعلام | BE7/10؛ Repository.Query يضيف مرشحي المستأجر والحذف؛ AccountSelectionPolicy.Apply يبني أهلية الحساب | توجد استدعاءات Query بلامبدا مرتبطة بصف المصدر داخل Select، واستدعاءات بناء السياسات/المستودع داخل تعبيرات الشروط. تجهيز IQueryable المقيّد خارج اللامبدا ثم تركيب Any/Count/Where/Select القياسية، دون materialization أو تجاوز الأهلية. |
| المستهلكون المرتبطون | GetSourcesAsync، ResolveSourceAsync، EligibleBillSources/EligibleOpeningSources، حجز الجدول في EligibleBills/EligibleOpenings | إصلاح تركيب القراءة وإعادة التحقق معًا حتى لا يعمل العرض ثم يفشل حفظ المصدر. الحفاظ على كل شرط ومبلغ وهوية وترتيب وحد ألفي صف. |

النتيجة: أُصلح تركيب الاستعلام في المصدر؛ مطابقة الاستثناء الفعلي ونجاح الفتح بالتشغيل ما زالا معلقين. رسالة الخادم عامة؛ طُلبت تفاصيل سجل الخطأ اختياريًا لتأكيد المطابقة، ولا يسمح هذا الطلب بتشغيل قاعدة البيانات أو التطبيق. وسيط ErrorLogsMiddleware يحول الاستثناء غير المتوقع إلى هذه الرسالة، ويسجل نوعه وبياناته التشخيصية الآمنة؛ لذلك لا تثبت الرسالة وحدها نوع الخطأ.

### النتيجة والمطابقة المصدرية

- ملف التطبيق المعدل الوحيد: `SigmaBackend/SiGma.Business/Services/VouchersServices/AmortizationService.cs`. الملف كان غير متتبع قبل المهمة؛ حُفظت نسخة قبل التعديل خارج المستودع وقورنت معه كاملة بواسطة Git no-index، بدل اعتبار غياب فرق Git المعتاد دليلًا على عدم التغيير. حُفظت جميع التعديلات السابقة في الطرفين.
- جرى تجهيز مصادر الحسابات والروابط والائتمان والمرتجعات والجداول بوصفها IQueryable مقيدة بالمستأجر والحذف قبل تركيب الشروط. أزيل استدعاء Repository.Query ذي اللامبدا المرتبطة بصف المصدر من إسقاط حساب المصروف في GetSourcesAsync وResolveSourceAsync، واستُبدل بتركيب Where/Select على مصدر الروابط المجهز. بقي الربط واحدًا بالضبط، والحسابان مختلفين وصالحين، والمصدر مرحلًا ومعتمدًا وغير مبطل وبعملة الأساس، دون ائتمان أو مرتجع مؤثر أو جدول حي سابق.
- فحص مقارنة نصية من المصدر بعد توحيد أسماء جذور الاستعلام والمسافات أثبت تطابق شرطَي EligibleBillSources وEligibleOpeningSources قبل/بعد بالكامل. أكدت المقارنة تطابق بقية كتلة الجداول والتجهيز والحفظ والقرارات واليومية والسجل وإعادة التحقق الدفعي حرفيًا؛ التغيير في بناء استعلامات المصادر المستهلكة منها فقط. مراجعة الفرق كاملة وفحص المسافات وعلامات الدمج تمت؛ لا ادعاء نجاح ترجمة EF أو البناء من هذه الفحوص.
- الأداء: قراءة المصادر لا تزال بثلاث حدود materialization: عملة الأساس ثم بنود الفواتير ثم الأرصدة الافتتاحية. المصادر المجهزة خارج اللامبدا لا تنفذ قاعدة البيانات بذاتها. تبقى إسقاطات صغيرة وAsNoTracking وحد إجمالي ٢٠٠٠ مع قراءة صف زائد وفشل صريح، وترتيب Id وتتابع EF على السياق الواحد؛ لا ToList مبكرًا أو استعلام داخل حلقة أو cache تشغيلي. الأثر المقصود صلاحية التركيب الخادمي، دون ادعاء تقليل عدد SQL أو تحسين زمن مقاس. ظروف القياس السابق في قسم الأداء أدناه تظل مطلوبة، مع مقارنة الفتح البارد والدافئ بنفس المستأجر والبيانات والعملات وحجم النتائج وخمس عينات على الأقل، وتسجيل الاستثناء/عدد الطلبات وخطة SQL والقراءات والتوقيت قبل/بعد.
- الفهارس: لا اقتراح جديد لهذا العيب؛ إضافة فهرس لا تصلح تعبيرًا غير قابل للترجمة. فُحص LinkAccountsConfig: بادئة الفهرس المركب الحالية SubscriptionId/Type/Value تخدم الارتباط، مع شروط الفهرس الحي ومحدودية تغطية IsDeleted nullable؛ وفُحص AmortizationScheduleConfig وفهرسا المصدر الفريدان وFK بنود الفاتورة/الأرصدة. لا يُفترض تطابق المنشور مع إعلانات EF؛ خطة التنفيذ والإحصاءات وتغطية الصفوف nullable عند المالك، دون INCLUDE نصي أو كلفة كتابة إضافية أو تعديل EF.
- التحميل والكاش: لم تتغير الواجهة. loadSources → beginRead يملك بداية التحميل العام وfinalize والنهاية وتفريغ الحالة المحلية، وإلغاء الاشتراك السابق والنسخة وDestroyRef، وعرض الخطأ وإعادة المحاولة. مصادر الإطفاء تشغيلية مباشرة، Branch/GetSelect مرجع عبر bootstrap ناجح ثم ReferenceLookupBindings/watch مع حفظ الاختيار والتنظيف، Account/PostingSelect مباشر لأهلية الترحيل، وسياسة العملة مباشرة عند المخصص. تستمر مصفوفة المصدر/الكاتب/الإبطال والظهور أدناه؛ لا تحويل أي مصدر تشغيلي إلى كاش. ظهور المؤشر والتداخل والتوقيت والتحديثات الحية تحقق تشغيلي معلق.
- العقود: لا تغيير DTO/API أو AutoMapper أو حساب أو أثر مالي أو مخطط/فهرس، ولا يلزم ترحيل جديد لهذا الإصلاح. الملف الموجود `20261026042041_AddProvisionScheduleAndContacts` يتضمن بالفعل جداول الإطفاء الأربعة؛ وجوده لا يثبت تطبيقه على قاعدة المالك. ملاحظة إنشاء ترحيل منفصل في التسليم التاريخي أدناه لا تُعاد كتوصية جديدة لهذه المهمة.
- دليل المستخدم: موضوع `modules/UserGuide/content/amortization-topic.ts` المسجل في record-list-topics وتحت دليل السندات المحاسبية يبقى مطابقًا للسلوك؛ الإصلاح خلفي فقط ولا يغير خطوات المستخدم أو يحتاج محتوى جديدًا. فُحصت خطوات مصادر الفاتورة/الرصيد وأهلية المصدر والحفظ والتجهيز، ولا تعديل للواجهة أو دليلها في هذه المتابعة.
- المراحل المطبقة: اكتشاف المسار وتأكيد العقد، إصلاح خلفي محدود، ومطابقة الفرق. تُرك تنفيذ الواجهة والإجراءات والمخطط خارج النطاق. لا builds/tests/lint/browser/application/database/migrations/snapshot/commit/push/deployment/Graphify/Sigma MCP؛ لا تعليمات أو مالك مشترك جديد. اقتراح حفظ الخلفية لهذا الملف فقط دون تنفيذه: `fix(amortization): compose source queries before correlated predicates`.

تحقق المالك: بناء وتشغيل نسخة الخلفية المعدلة ثم فتح الشاشة والتبويبات، والتحقق من الفاتورة والرصيد الافتتاحي ومصدر محجوز وربط مفقود/مكرر ومصدر ائتمان/مرتجع، وأن المصدر المقبول يظل نفسه عند الحفظ والتجهيز. عند استمرار الرسالة، تُطابق تفاصيل آخر خطأ لخدمة Amortization ومسار sources؛ تميَّز أخطاء ترجمة الاستعلام عن أخطاء المخطط أو بيانات الاتصال دون إخفائها أو اعتبارها قائمة فارغة.

## متابعة اتساق العرض — ٢٠٢٦/١٠/٢٦

أوضح المالك أن الصورة الأخيرة تخص عدم اتساق التنسيق؛ نطاق هذه المتابعة عرض الواجهة فقط، وليس تشخيص رسالة الخادم. الصورة دليل على اختلاف خط محاذاة الشهر والأزرار، وعلى ابتعاد إعادة المحاولة عن رسالة الخطأ. إصلاح صغير وفق التناسب؛ العقود المحاسبية والخلفية دون تعديل، ولا حاجة لعقد جديد أو وكلاء فرعيين.

| المقارنة | المالك المرجعي | التصحيح والمطابقة المصدرية |
|---|---|---|
| إطار الشاشة والمسافات | الواجهة١؛ هيكل محرر المستند المشترك | استبدال إطار الصفحة والبطاقة المحليين بالفئتين العامتين للصفحة ولوحة مساحة العمل، وحذف ألوانهما وحوافهما ومسافاتهما المحلية؛ تستمر منطقة المحتوى المرنة والتمرير الداخلي |
| الشهر وإجراءات التحضير والتصدير والإضافة | الواجهة٤؛ قائمة أوامر العمل ومكوّن شريط التصفية | استيراد مالك التصفية وتوجيه الإجراءات من ملفيهما الفعليين، وصف ثابت بعناوين للإجراءات يحاذي الأزرار مع الحقل مستقلًا عن مساحة التحقق؛ الالتفاف والاستجابة واتجاه العرض يملكها المشترك |
| صيغة الشهر | الواجهة١٧؛ منتقي التاريخ وتوجيه التاريخ الحاليان | تمرير صيغة الشهر بربط خاصية صريح بعد إنشاء التوجيه الذي يضبط افتراضي اليوم؛ العرض شهر وسنة، والتحقق والنقل يظلان عبر المحلل المشترك |
| الخطأ وإعادة المحاولة | الواجهة٢٢؛ رسالة الحالة المشتركة | الاحتفاظ برسالة الحالة وزر المحاولة وتجاورهما مع التفافهما عند ضيق المساحة، دون ألوان أو رسالة خطأ بديلة |
| التحميل | الواجهة٢٢؛ خدمة التحميل وهيكل التطبيق | المسار الفعلي يحمّل مكوّن مساحة العمل؛ سياسة الهيكل الافتراضية تظهر التحميل. القراءات الأساسية تبدأ العداد وتنهيه في الإنهاء والإلغاء، وتعطلت أقنعة الجداول المرئية المكررة مع بقاء حالتها المشغولة؛ الحوارات تظل بمالكها المحلي |

أضيفت إعادة الضبط المطلوبة في المالك المشترك: تعيد الشهر الحالي وتمسح المعاينة وتعيد قراءة التبويب النشط؛ ولا تحفظ أو تعتمد دفعة. تحدّث شرحها بالعربية والإنجليزية في موضوع الإطفاء بدليل المستخدم الموجود تحت دليل السندات والقيود. أزرار التجهيز والبحث تتعطل عند شهر غير صالح. لا تغيير للأعمدة أو القيم أو تصدير المعاينة أو إجراءات الدفعات.

بوابة الكاش والأداء: لم تتغير مصادر البيانات؛ مصادر الإطفاء والجداول والدفعات تشغيلية مباشرة، واختيار الحساب والسياسة المالية مباشران للأهلية والدقة، والفروع عبر مصدرها المرجعي المشترك مع قراءة أولى ومراقبة منفصلة ناجحة. إعادة الضبط تعيد استخدام قارئ التبويب القابل للإلغاء. لا استعلامات أو فهارس أو مخطط تخزين جديدة؛ أدلة الأداء السابقة باقية، والقياس الفعلي وخطط قاعدة البيانات عند المالك. لا يُدّعى تحسن سرعة من تعديل التنسيق.

الملفات المعدلة في هذه المتابعة: قالب مساحة العمل ومكوّنها وتنسيقها، وموضوع دليل المستخدم. جرى فحص صياغة المصادر والقالب ومسارات الاستيراد وثنائيات الترجمة: ثمانية ملفات، ٦٢ مفتاحًا لكل لغة، دون أخطاء في الفحص المصدري. فُحصت الواجهات العامة للمالكين المشتركين والفروق والمسافات والملفات الجديدة؛ حُفظت التغييرات السابقة. الحزم الثماني متسقة دون تعديل الكتب أو الحزم. لم يُشغّل بناء أو اختبار أو متصفح أو قاعدة بيانات أو ترحيل أو حفظ للمستودع. التحقق البصري على المقاس المرفق والهاتف وبالاتجاهين والثيمين، وكذلك نجاح طلب الخادم، يظل عند المالك؛ هذه المتابعة لا تدّعي إصلاح رسالة الخادم. اقتراح رسالة حفظ الواجهة دون تنفيذ: `fix(amortization): align workspace filters and shared presentation`.

## نطاق وملف المراجعة

طلب المالك البحث عن الميزة وتنفيذها وفق الصورتين، وفوّض اختيار السيناريو المناسب ثم طلب التابات. لم توجد إلا وصلة قائمة /Amortization وإعدادات ترقيم وDocumentType؛ جرى إنشاء الميزة في مالك مستقل وربطها بمصادر BillDetail وOpeningBalancePrepaid وبمنظومة اليومية القائمة. الخطة والعقد في AMORTIZATION_MAINTENANCE_EVOLUTION_PLAN وAMORTIZATION_DOMAIN_API_CONTRACT_FREEZE مجمدان؛ هذه الوثيقة تملك المطابقة النهائية، ولا تحوّل الاختيارات إلى حقائق من مصدر قديم.

النوع: مساحة عمل مالية موجّهة بتبويبات UI1/13، قوائم مكتملة محدودة UI6 وحوار إعداد UI13، aggregate مالي BE15 مع إجراءات اعتماد BE18. المراجع: Workshop/Job/editor للهيكل وJob/close-job للحوار وInvoiceService لحدود الأثر المالي، والمالكون الحقيقيون EditorTabs/EditorDialog/FilterPanel/DataTable/SummaryCards/DocumentApprovalCycle/DocumentJournal/DocumentActionLog وJournalVoucherResolver. Authentication موجود؛ لا نظام Permission جديد. مؤثرات الملفات السابقة في المستودعين محفوظة ولا تعديل migration/snapshot أو بيانات قائمة.

المراحل: PLAN00 ثم أدلة0 وعقود1 وقراءة2 وإعداد3 وحالات4 وتكامل5 ومطابقة6. فحص الحزم الثماني ناجح قبل القراءة وبعد تحديث الكتاب والمهارة وتجديد الحزم. المسارات السابقة للفواتير والأرصدة مرجع لمصدر المبلغ والهوية لا نموذج حساب الإطفاء، إذ لا مدد موجودة عليهما. اكتمل دمج الواجهة والخلفية ومراجعة الفروق المصدرية؛ لا يعني ذلك نجاح البناء أو التشغيل أو ترحيل قاعدة البيانات.

## أدلة الصور والقرارات

| الدليل | المثبت | الاختيار والتنفيذ المستهدف |
|---|---|---|
| الصورة الأولى | مجموعتا المعتاد/المخصص؛ month وPrepare/Excel/Save؛ الحساب المدفوع مقدمًا والمورد والتفصيل ورقم السيارة والمصروف؛ عدد ومجموع؛ ؟ لكل صف | تابات تجمع الشهرية المعتادة والمخصصة، مع تابات إعداد جداول التغطية والسندات المحفوظة؛ حفظ المعاينة مسودة لاعتماد لاحق. لا نسخ التصميم القديم |
| الصورة الثانية | تفاصيل مبلغ الأصل ومدة التغطية وأيامها وفترة الإطفاء والصيغة والمبلغ | نافذة حساب من snapshot المعاينة نفسها؛ integer calendar days؛ لا طلب أو حساب عملة من المتصفح |
| القيمة31.04 يومًا | النتيجة المعروضة في المرجع القديم | غير صحيحة كعدد أيام تقويمية لشهر أكتوبر؛ لا نستنتج سبب runtime من الصورة. نعتمد days inclusive ثابتة دون DST/كسور ساعات |
| موافقة المالك على اختيار الأنسب | تفويض اختيار سيناريو وفق الموجود، مع غموضه لديه | مصدر Bill=PostedNetAmount دونVAT بعد اعتماد وترحيل المصدر؛ OB=رصيدnetdebit؛ جداول تغطية مستقلة، custom حسابان ومبلغ/فرع/مدة؛ Daily cumulative rounded difference يوزع التقريب دون تجاوزالأصل |

لا تصنيف تلقائي لكل حساب Revenue أو افتراض عملة أجنبية أو مدة سنة من الصورة. إعدادالمصدر صريح قبل التحضير. لا backfill أو افتراض تكرار إطفاء legacy من أوصاف اليومية. الحساب الفعلي موثق فيالعقد ويظل خادميًا.

## مصفوفة المطابقة المستهدفة

| الاهتمام | الكتاب/المالك | المنتج والمستهلك | النتيجة عند التسليم |
|---|---|---|---|
| عرض/تمرير/RTL/theme | UI1/13/24/25؛ sharedroutehost/tabs/dialog | routing→AMORTIZATION_ROUTES→AmortizationWorkspaceComponent | مطابقة مصدرية: عرض الحاوية كامل، تبويبات مشتركة، ألوان مشتركة وحوارات محدودة؛ المعاينة البصرية عند المالك |
| الشهر/الأيام/دقة العملة | UI17/19 وBE15/18؛ sharedmonthparser/financialpolicy/engine | typedmonth→prepare→preview→calculationdialog | مطابقة مصدرية: أيام شاملة صحيحة، فروق تراكمية مقربة، دقة ومجال التخزين وإعادة تحقق عند الاعتماد |
| الأعمدة/الملخص/Excel | UI6/8؛ DataTable/SummaryCards | PreviewRow→columns/export | مطابقة مصدرية: جميع أعمدة الدليل وشرح الحساب والعدد والإجمالي وتصدير snapshot كامل دون طلب إضافي |
| بيانات الجدول/منعالتكرار | BE2/7/15؛Schedule+RunLine reservations | source→schedule→monthrun | مطابقة مصدرية: مصدر واحد حي وحجز مصدر/شهر نشط؛ فشل معلن عند تجاوز ألفي صف، لا نتيجة مبتورة |
| الاعتماد/الإلغاء/السجل/اليومية | BE18/UI7/13/22 | source-ownedrun→generatedJV→sharedreaders | مطابقة مصدرية: الحفظ مسودة؛ الاعتماد يرحل؛ الرفض والإبطال يحرران الحجز؛ إلغاء الاعتماد يحتفظ به؛ الحذف قبل تاريخ القرار فقط |
| حماية الفاتورة/الرصيد | BE8/15؛ Bill+OBwriters commonlock | sourceschedules→producer guards | مطابقة مصدرية: فحص الجدول الحي في كتابة الفاتورة وائتمانها ومرتجعها واستبدال الرصيد ومزامنة التاريخ؛ reset يشمل التاريخ المحذوف بسبب FK |

## جرد الكاش والتحميل

قراءات مصادر الإطفاء والجداول والمعاينة والسندات وسياق الاعتماد واليومية والسجل قراءات تشغيلية مباشرة؛ لا cacheoptin. account PostingSelect مباشر بسببدور/أهلية الحساب؛ Currency/GetFinancialNumberPolicy مباشر fresh لدقة إدخال المخصص؛ Branch/GetSelect مرجع معتمد في BranchService/BaseService/ReferenceLookupCacheService. يلزم توثيق bootstrapfinite ونجاحه ثم watch bind منفصل وselectedlabel preservation/contextclear/Retry/teardown عند تسليم الواجهة. writers/import invalidation/tenanttopics للفروع يظل مالك المصدر الحالي؛ لا يضافcacheعامGET أو watcher لماليةالإطفاء. mainrequests globalpairedfinalize؛ bodydialogreads local StateMessage واحد؛ يحتفظ busy/save/writeguards ولاdialogmask يخفي تقدم قراءته.

## الأداء والفهارس

لا شاشة تشغيل قديمة لقياس before؛ مصدر المقارنة سيكون أول تنفيذ جديد قبل أي تعديل لاحق. يراجع المصمم batchsourcequeries وmax2000complete limitfail والـprojection وعدم perrowmaterialization، ويتحقق المالك من SQLtranslation/plan/latency/volume/render underfixedsameconditions/coldwarm/referencecache. المعاينة منsnapshotتعرضdrilldown بلا extra HTTP. sourceindexesunique(tenant,BillDetailId) و(tenant,OpeningBalancePrepaidId) filteredlive، runlineunique(tenant,schedule,month) reservedlive، runlookup(tenant,month,custom)، history(tenant,run,createdAt,id). فائدةcorrectness keys ثابتة؛ seek/sortbenefit hypothesis يحتاج خطة، ولكل index كلفةwrite/storage، دون INCLUDE للأوصافالكبيرة. لا مؤشرات مسماة توحي بأنها applied.

## أدلة المنتج والمستهلك النهائية

المسار الفعلي هو وصلة القائمة الموجودة ثم pages/routing ثم AMORTIZATION_ROUTES ثم AmortizationWorkspaceComponent؛ لم تُراجع مجلدات قديمة متشابهة. مالك الواجهة مساحة عمل مالية بتبويبات مع قوائم مكتملة محدودة وحوار إعداد صغير؛ مالك الخلفية aggregate مالي وفق BE15. سُجل المكوّن في files بإعداد TypeScript الضيق، وأُضيفت الترجمة العربية والإنجليزية وموضوع الدليل إلى record-list-topics. تسجيل الخدمات الآلي في DependencyResolver يكتشف IAmortizationService دون حاوية موازية.

| العقد | المنتج الفعلي | المستهلك/الحالة |
|---|---|---|
| المصادر | GetSourcesAsync، BillDetail.PostedNetAmount وOpeningBalancePrepaid.Debit-Credit وLinkAccounts.PrepaidExpense | اختيار المصدر يميز رقم المستند والبيان والحساب والمبلغ؛ حساب/مبلغ المصدر خادميان والفرع المحدد بالمصدر ثابت |
| إعداد الجدول | AddScheduleAsync تحت JournalVoucherAllocation ثم AmortizationSchedule | نموذج ذو validators شرطية، تواريخ صحيحة وترتيبها، حسابان مختلفان، مبلغ موجب ودقة مالية حديثة؛ خطأ وRetry داخل الحوار |
| القوائم | GetSchedulesAsync/GetRunsAsync، حد كامل ألفا صف لكل استجابة | DataTable؛ الشهر مرشح السندات، النوع يحدد التجهيز؛ لا ترقيم صفحات صوري أو حذف صامت للصفوف |
| التجهيز | PreviewCoreAsync/PreviewRow، فرق التراكم المقرب وحجز المصدر/الشهر | تبويبا تلقائي/مخصص؛ الملخص وExcel وعلامة الاستفهام من نفس النتيجة |
| حفظ الدفعة | SaveRunCoreAsync، إعادة تجهيز ومقارنة مفتاح يشمل المستأجر والشهر والنوع والحسابات والفرع والعملة والمدد والمبلغ | payload يقتصر على month/isCustom/previewKey؛ لا مصروف من العميل؛ مسودة JV متوازنة بتاريخ نهاية الشهر وRun.No=JV.No |
| إجراءات الدفعة | DecideAsync/VoidAsync/DeleteRunAsync وإعادة تحقق المصادر ودقة العملة والفترة والتخصيصات | DocumentApprovalCycle/DocumentJournal/DocumentActionLog؛ التأكيد المشترك للحذف وسبب للإبطال؛ لا تغيير من JV العام |
| مصدر اليومية | JournalReportSourceResolver ومرجع AmortizationRun في JournalVoucherService | journalOriginalSourcePath يفتح تبويب الدفعات وسياق الاعتماد بالهوية حتى لو لم يظهر في الشهر المحدد؛ لا صف مالي مصطنع |
| دليل المستخدم | AMORTIZATION_TOPIC | شرح إعداد المصدر والحساب والحفظ والاعتماد والإبطال والحذف والأشهر الفائتة والترقيم وحدود البيانات القديمة |

توجد قيود لقيم snapshot النصية، دون بتر: رقم المصدر100، المورد300، المركبة100، البيان الموروث1000؛ ما يتجاوزها يُرفض عند إنشاء الجدول برسالة إعادة تحقق. البيان الذي يدخله العميل حده500 في VM والنموذج. مبالغ الأصل والإجمالي تتقيد بمجال decimal(18,2) وبمنازل العملة الأساسية الحالية، ولا تُقرب مدخلات غير صالحة خلسة. إعدادات الإطفاء القديمة المسماة في قاموس الترجمة ليست مصدر حساب: لم يوجد محرك سابق مربوط بها؛ السيناريو المختار مثبت بالعقد، ولا catch-up آلي للأشهر الفائتة.

## جرد المصدر والكاش

| القراءة الفعلية | التصنيف والمالك | دليل المطابقة |
|---|---|---|
| Branch/GetSelect عبر BranchService.getSelectList/watchSelectList | مرجع معتمد، cacheSelect=true ثم BaseService وReferenceLookupCacheService | forkJoin bootstrap محدود ناجح قبل bind مستقل مرة واحدة؛ getter للفرع المختار وخياراته يحفظ التسمية؛ context-null يمسح الخيارات دون إعادة تسميات سياق قديم؛ error وRetry وtakeUntilDestroyed |
| Branch writers/import | مالك المصدر القائم BaseService/BranchService | createBranch/updateBranch invalidateSelectOnSuccess، deleteBranch يمر بالحذف الأساسي؛ import/notifications المعلنة وtenant change في مالك الكاش المشترك؛ لم يضف المستهلك مصدراً أو كاشاً جديداً |
| Account/PostingSelect عبر AccountService.getPostingSelect(AnyPosting) | مباشر تشغيلي لا source opt-in | أهلية حساب ترحيل، لا cache محلي؛ إعادة تحقق خادمية في إنشاء/تجهيز/اعتماد الجدول |
| Currency/GetFinancialNumberPolicy عبر FinancialNumberPolicyService.load(true) | قراءة سياسة مالية مباشرة مطلوبة عند المخصص | force=true، دقة المبلغ وstep والvalidators مرتبطة بالنتيجة؛ نجاح وتوافق تخزين مطلوبان؛ خطأ وRetry محليان، ولا watch مرجعي |
| Amortization/sources، schedules، prepare، runs | مباشر تشغيلي | الخدمة HttpClient الجذري؛ لا replay/cache؛ طلبات finite وإلغاء/version fence؛ نجاح الكتابة يعيد القراءة الصحيحة |
| Amortization/{id}/approval، journal، log | مباشر تشغيلي للوثيقة | المالكون المشتركون، قراءة محلية للحوار وإلغاء عند إغلاقه؛ لا تخزين أهلية أو حالات اعتماد |

الكاش مطابق من المصدر؛ التحقق الشبكي من إعادة الفتح والتحديث والإبطال وتغير المستأجر ما زال عند المالك. القراءات المباشرة ليست نقص تبنٍّ للكاش، لأن مصدرها لم يعتمد تخزين هذه البيانات التشغيلية/السياسية.

## جرد التحميل والعمر

| العملية | مالك التقدم | الاشتراك والإطلاق والإغلاق |
|---|---|---|
| فتح المصادر/الجداول/السندات والتجهيز | LoadingService العام | beginRead يبدأ بعد الإلغاء السابق، finalize ينهي، takeUntilDestroyed وreadVersion يمنعان النتيجة القديمة؛ freezeFormState للشهر حتى انتهاء القراءة |
| حفظ الجدول/الدفعة والإبطال والحذف | LoadingService العام | mutate أو defer بعد التأكيد مع finalize؛ النموذج يُجمد أثناء الإرسال، busy/aria-busy وحارس المغادرة مستقلان، والأخطاء داخل الحوار المعني |
| الفروع وحسابات الترحيل | محلي مساعد | lookupLoading وReferenceLookupStatus؛ لا مؤشر مكرر ما دام العام ظاهرًا؛ بقاء snapshot الكاش يجعل التحديث صامتاً وفق المالك |
| سياسة المبلغ في حوار الإعداد | StateMessage محلي واحد | policyLoading/version/cancellation/finalize؛ Retry ولا مبلغ صالح افتراضي عند الفشل |
| سياق الاعتماد/السجل/القيد داخل body overlay | مالك القراءة المحلي المشترك | localReadProgress=true أو DocumentJournal؛ لا طلب ثانٍ لعرض علامة الاستفهام |
| Excel | معالجة snapshot محلية دون قراءة بيانات | لا طلب ولا loader مالي جديد؛ يصدّر آخر تجهيز فقط، وتغيير الشهر يمسح المعاينة |

الـroute لا يضبط showPageLoading=false؛ layout.component يعرض المضيف العام عند isLoading. الأزرار والجدول والـEditorDialog تستخدم منع المؤشر المكرر في المالك المشترك. تحديث query للتاب أو runId يحتفظ بالتقدم بحسب مقارنة شجرة المسار في LoadingService. الانتقال إلى مسار آخر يحترم حارس النموذج/الكتابة ثم يلغي الاشتراكات. زر Escape للاعتماد يفحص pending فعليًا قبل الإغلاق. المطابقة مصدرية؛ ظهور التقدم فوق الطبقات وتداخل الطلبات والتوقيت عند المالك.

## الأداء والفهارس: النتيجة القابلة للتحقق

لا baseline تشغيلي سابق لأن الشاشة لم تكن موجودة. لا نتيجة زمنية مقاسة في هذه المهمة. عند البداية التلقائية توجد قراءة مصادر وفروع وحسابات؛ الفروع الدافئة تستخدم مالك الكاش فقط. تجهيز الشهر طلب واحد؛ الجداول تجمع sources/schedules بقراءة مترابطة محددة؛ السندات تجمع نوعي الشهر؛ السياسة تُقرأ عند المخصص. لا طلب بيانات عند فتح تفاصيل الحساب أو التصدير. كل GET كامل محدود بألفي صف مع فشل معلن عند الزيادة؛ قراءة اليومية قد تعرض حتى أربعة آلاف سطر لدفعة من ألفي جدول، وهي حاجة العرض المحاسبي الكاملة.

قراءة المصادر تتابع عملة الأساس ثم استعلام بند الفاتورة ثم الرصيد الافتتاحي؛ mapping predicates/projections داخل الاستعلام ولا materialization لكل سطر. تجهيز/اعتماد الدفعة يعيد تحقق المصدر بدفعات للهوية مع قراءات الفرع والحسابات والعملة والربط؛ لا EF متوازٍ على السياق الواحد. مسار الحفظ يُراجع حتى UnitOfWork.PrepareAddedNumbersAsync، حيث كان الرقم الداخلي الفارغ يجعل CodeCreateService يقرأ إعدادات لكل طفل: أرقام سطور القيد الآن AM-S{schedule.Id} داخليًا، وأرقام RunLine/ApprovalLog ترث رقم الدفعة، ولا تستبدل رقم مستند مستقل. هذه إزالة لنمو مصدر مؤكد في عدد القراءات وليست إثبات سرعة مقاسة. المعاملة الخارجية وحدها تملك Commit/Rollback؛ أزيل فتح معاملة داخلها كان يمنع الحفظ.

| الفهرس المعلن في EF | السبب/التغطية والتكلفة/التحقق |
|---|---|
| Schedule(SubscriptionId,BillDetailId) UNIQUE WHERE IsDeleted=0 AND BillDetailId IS NOT NULL | يمنع جدولين حيين للمصدر، ويساعد seek بمعرف المصدر/المستأجر؛ جدول جديد بلا فهرس مركب قديم متداخل؛ كلفة إدراج/حذف الجدول ومساحة مفتاحين. null IsDeleted غير صادر من هذا الكاتب؛ default=false |
| Schedule(SubscriptionId,OpeningBalancePrepaidId) UNIQUE بالمرشح نفسه للمصدر | صحة مماثلة ومساعدة حواجز الرصيد؛ فهرس FK الأحادي قد يتداخل جزئيًا لكن لا يملك ضمان التعدد للمستأجر؛ لا INCLUDE نصي |
| RunLine(SubscriptionId,AmortizationScheduleId,Month) UNIQUE WHERE IsDeleted=0 AND IsReserved=1 | يمنع الإثبات النشط المكرر ويخدم anti-reservation؛ تغيير الرفض/الإبطال يحدث هذا الفهرس، والحذف يخرج من المرشح. التاريخ المحذوف لا يظل حجزًا فعالاً |
| Run(SubscriptionId,Month,IsCustom) | يطابق ترشيح الشهر والنوع؛ ترتيب Id التنازلي قد يحتاج Sort؛ لا INCLUDE للأوصاف؛ كلفة كتابة كل دفعة. إضافة Id أو INCLUDE للحالة/الإجمالي لا تعتمد إلا بعد خطة فعلية وحجم مبرر |
| ApprovalLog(AmortizationRunId,CreatedAt,Id) | يخدم ترتيب تاريخ الدفعة؛ runId فريد المجال ويحدد المستأجر من صاحب الطلب، مع بقاء مرشح المستأجر؛ كلفة لكل قرار. لا فهرس ثانٍ موازٍ بلا خطة تثبت الحاجة |

هذه إعلانات ضمن الجداول الأربعة الجديدة، وليست فهارس مطبقة. فهارس FK المفردة وإعلانات المصادر الحالية تُراعى في خطة الترحيل، ولا تعدل فهارس الفواتير/الأرصدة الحالية دون دليل SQL. التحقق المطلوب: SQL translation للـcorrelated mapping/anti-reservation، ملاءمة المرشحات nullable مقابل IsDeleted!=true، actual plans/reads/sorts/cardinality، والكلفة عند الاعتماد/الإبطال.

يقيس المالك تحت نفس نسخة البيانات والمستأجر والفرع والعملة واللغة والشهر والشبكة: فتح بارد ثم دافئ وخمس عينات لكل حالة، ثم تجهيز10/100/2000جدول ورفض2001، وحفظ/اعتماد، مع عدد HTTP وحجم JSON وSQL duration/reads ووقت الرسم وp50/p95. يسجل نسخة التنفيذ والظروف قبل/بعد أي تحسين لاحق؛ لا تُقارن صفحة صغيرة بتصدير كامل. لم تُشغل قاعدة بيانات أو متصفح أو benchmark هنا.

## المطابقة النهائية وحدود التسليم

راجع الجذر الملفات الجديدة كاملة ونقاط التسجيل والحماية في الفواتير والأرصدة والائتمان والمرتجعات والتنقل؛ محفوظة تغييرات المستخدم والأعمال المتزامنة خارج النطاق. لم تُعدّل migrations أو model snapshot ولم تُشغّل اختبارات أو بناء أو متصفح أو قاعدة بيانات. فحص الفروق المصدرية وملفات XML والروابط والتسجيلات أجري دون تنفيذ التطبيق.

تحديث الوثائق العام: أضيفت إلى BE7 فقرة Hidden per-row work in aggregate saves وإلى المهارة القاعدة وصف مراجعتها، بنفس المالك المرجعي Master5. جُددت الحزم الثماني عبر المولد، ورُوجعت دلاليًا روابط BE7 والمراجع وشروط حفظ الترقيم والتاريخ؛ فحص -Check ناجح بعدها. لم تُحرر الحزم المولدة يدويًا. هذه قاعدة عامة لمراجعة المسار، أما صيغة الإطفاء واختيار مصدره فتبقيان في عقد هذه الميزة.

المتبقي عند المالك: إنشاء ومراجعة ثم تطبيق ترحيل باسم AddAmortizationWorkspace للجداول الأربعة وعلاقاتها وفهارسها وقيودها، ثم بناء الطرفين والتحقق التشغيلي/المحاسبي. السيناريوهات: سنة كبيسة وتغطية يوم/منتصف شهر ونهاية ديسمبر9999 ودقة0/1/2، مجموع جميع الشهور=الأصل دون catch-up، تزامن حفظين لنفس المصدر والشهر، إعادة التجهيز بعد رفض/إبطال/حذف المسودة، الاحتفاظ بالحجز عند فك الاعتماد، فترات مغلقة وتخصيصات قائمة، مصدر قديم بلا صافي مرحل، ائتمان/مرتجع/تغيير عملة أو ربط، عزل مستأجر آخر، أخطاء وRetry والكاش والتخلي عن النموذج والفتح المباشر للدفعة وعرض كامل/RTL/theme. لا ادعاء أن هذه السيناريوهات اختُبرت بالتشغيل.

## Speed plan vouchers and monthly runs — 2026-12-07

**Review scope.** Tier M, functional comparison of the two voucher menu entries. Sources were the four supplied English desktop screenshots, the October reference captures, the active Sigma voucher route, component, client, service, controller, in-app guide and the frozen domain/API and access contracts. The earlier review covered monthly execution and its calculation dialog. Its accepted four-tab design did not model the newly supplied plan document. The separate monthly and fiscal-year reports are downstream reads and are outside this comparison.

| Speed evidence | Current Sigma writer or reader | Result and impact |
|---|---|---|
| Image 1. Custom voucher register with number, date range and total amount filters, number/date/amount, an Approved badge, create, view, edit and delete | The Schedules tab lists source number, accounts and coverage data. Its only row action is eligible deletion. The API exposes list/create/delete for schedules. The Runs tab owns monthly decisions. | Missing custom document identity, register, filters, detail view, edit and document approval state. A run number and approval belong to a different record. An Approved example does not establish when Speed permits edit or delete. |
| Image 2. Document date and branch, account, description, debit and credit per line, separate totals, save and save-and-print | The custom schedule dialog writes one branch, description, debit/credit pair, principal, and coverage dates. No voucher lines or document print action. | Partial field overlap. The source voucher lines and the account pair used for its monthly recognition are separate inputs in Speed. |
| Image 3. Monthly debit and credit accounts, import rows, sequence, date, amount, amortized state and total | Sigma has the account pair. PreviewCoreAsync selects eligible schedules and PreviewRow prorates the principal by inclusive days with cumulative rounding for both source kinds. There is no dated installment collection in the write contract. | Missing imported plan and installment-level execution history. A single schedule cannot express two arbitrarily specified amounts in two months. Import and export serve different purposes. |
| Image 4. Regular sources include general bills and opening balances. Custom execution is a second section. Each has month, prepare, export, account, supplier, detail, vehicle, expense, row explanation, count, sum and save. | Automatic/Custom tabs expose these operations, each preview is for one month and source type. Automatic reads registered coverage schedules for eligible bill lines or prepaid opening balances. Custom reads independently created daily schedules. Both share one month control. | Close functional match for the operating steps. Partial match for the source of the custom amount. Tabs are an acceptable presentation. Speed's screenshot does not establish whether regular sources require prior schedule registration. |

**Reference trail.** The 2026-10-27 guide describes prepaid amortization in the Finance section. Original explanation S204 describes document numbering only. In the 2026-10-28 capture, Vouchers 13 (R0318, C1372 and C1371) and Vouchers 15 (R0479, C0473) are separate routes. C1371 lines 684–725 and 831–866 read the monthly rows, map the two plan accounts and save the voucher with its lines. C0473 lines 108–145 and 183–258 prepare and save through distinct regular/custom services. Speed client code confirms the handoff at the UI/service boundary. Its server posting, eligibility, reversal and locking rules remain unverified. The pinned Odoo 19 deferred-expenses page explains periodic recognition and supplies no rule for this Speed custom voucher.

**Recommendation for owner review.** Group two independently addressable pages under Vouchers → Amortization. The first owns custom plan vouchers, their list and a routed editor with Details and Monthly Plan. The second owns monthly execution, with regular and custom tabs and the existing run history. Keep the current automatic source setup available. The proposed custom preview should select the due plan rows with their entered amounts and link each result to its plan and installment. Keep the existing monthly draft, approval and journal flow as the baseline. The proposal has no effect on the frozen contract until accepted.

**Accounting decisions before implementation.** The common settings editor already presents options for a non-financial custom voucher and posting by plan date. The current amortization service creates no journal for schedule creation, creates a month-end draft journal for a saved run, and posts on run approval. No consumption of those two flags was found in that service. Confirm the plan's own initial journal effect and event, the posting date for due rows, eligibility by plan state, the meaning of an amortized installment on save/approval/void, and whether edits to remaining rows are permitted after partial execution. Reconcile plan totals and voucher totals under the approved accounting rule. Duplicate prevention must follow the approved installment identity if multiple installments share a month.

| Coverage handoff | Evidence and result |
|---|---|
| Route, state and access | pages/routing.ts → AMORTIZATION_ROUTES → AmortizationWorkspaceComponent. Existing Source/Schedule, Prepare/SaveRun and Runs/decision permissions belong to the current workflow. The controller has no custom voucher detail, update or import operation. SaveRunCoreAsync rechecks the preview and reserves each schedule/month. DecideCoreAsync posts on approval. Preserve separate plan and run states. |
| Shared UI, loading, responsiveness and performance | Current workspace uses EditorTabs, FilterPanel, DataTable, EditorDialog, shared financial/access owners and a local one-column dialog breakpoint at 680px. Operational reads are direct. Branch lookup binds to the reference owner. Export and calculation use the prepared rows. Run history requests both source types. The prior review contains the wider performance/load inventory. Browser widths, RTL appearance and SQL timing were not measured for this functional comparison. |
| Forwarders in the integration reviewed | Keep the four shared dialog callbacks for approval read, decision, journal and log. They bind the shared readers to the run API. The schedule and run HTTP methods map concrete endpoints. No override change is required for the navigation recommendation. |
| Data and acceptance | Compare one eligible bill, one prepaid opening balance and a custom document with deliberately unequal monthly amounts. Check the effect of preparing, saving, approving and voiding the same due row, including a repeat attempt. The first two source paths exist. The custom document scenario is blocked at entry in current source. No stored rows inspected, data changes or cleanup proposed. |
| Guide and verification | The bilingual Amortization guide describes immutable coverage schedules and monthly runs. A future plan page needs its own guide coverage. Application source, contracts and schema were unchanged. Source review only. No build, tests, lint, application, browser or database execution. |

### Accounting decision recommendation for custom plans

| Decision | Speed evidence | Recommended Sigma contract for owner approval |
|---|---|---|
| Initial journal | Images 1–3 show a voucher date, an approval badge, an accounting Detail tab and a separate Monthly Plan tab. C1371 line 54 reads CustomAmortizationIsNonFinancial. Lines 375–426 and 480–530 use the entered header amount in non-financial mode and otherwise derive it from voucher lines. Lines 831–866 submit the plan and voucher inputs together. C1372 lines 364–391 declare approval and unapproval actions. The server event that creates or posts a journal is unconfirmed. | Use the existing non-financial setting to decide whether the plan records an initial movement. When the source was already recorded, select non-financial, trace the amount and account to that source, and approve the plan with no initial journal. When the voucher itself records the initial movement, save it as a draft and post its balanced Detail lines once on approval at the voucher accounting date. Approve the plan before it becomes eligible in either mode. Its monthly account pair applies to installment entries. Prevent the same source amount from being recognized both through the automatic stream and the custom plan. |
| Installment recognition | Image 3 displays Is Amortized. C0473 lines 104–130 save the monthly custom batch separately. The client does not establish the transition of the installment flag. | Prepare previews eligible due installments. Save reserves each installment once and creates a draft entry. Approval marks the installment recognized only after its linked journal posts successfully. A failed posting keeps the draft and reservation. Unapproval returns the installment to reserved. Rejection, eligible draft deletion, or valid void releases it under the existing rules, with past posted/void history retained. Derive displayed status from the linked run and journal. |
| Accounting date | C0473 lines 105–145 send the selected month end in the header for both paths. The capture does not establish whether the server substitutes individual plan dates. Sigma exposes both settings in the common settings form at lines 2100–2107. The current service uses month-end in SaveRunCoreAsync and posts in DecideCoreAsync, without reading either setting. | Retain month-end for the regular stream and as the custom default. With posting by plan date enabled, use the individual installment date and separate generated journals by accounting date when a batch includes multiple days. The approval event posts the journal on its selected accounting date. Validate each period and preserve the chosen dates with the saved run. A closed period blocks posting without silently moving the entry. |

The pinned Odoo 19 reference supports periodic recognition and documents month-end for grouped entries. Speed remains the functional target, and its server behavior remains unverified for the three decisions above.

A representative acceptance scenario is a 24,000 plan with 4,000 due on December 10 and 20,000 on January 20. Verify an initial journal only in financial mode and only upon approval. Saving December should reserve just the 4,000 installment. Approving should post 4,000 on December 31 or December 10 according to the selected rule. Confirm that a repeated preparation cannot reserve the same installment again, and exercise failed posting, unapproval, void and a closed period. This is a proposal. The frozen contract, application code and data were not changed. No runtime check was performed.

## Custom plan implementation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Custom plan vouchers, monthly execution and directly affected journal/report reads |

The owner confirmed implementation of the accounting recommendation above. Discovery and freeze were followed by register, editor, lifecycle, integration and reconciliation. The [custom plan contract](AMORTIZATION_CUSTOM_PLANS_DOMAIN_API_CONTRACT_FREEZE.md) records the active routes, DTOs, write rules, branch scope and existing permissions. No parallel approval engine or AutoMapper map was introduced.

| Check | Result |
|---|---|
| Speed coverage | A separately addressable list provides number, date range and amount filters and shows number, date, total and approval state. Detail/Monthly Plan provides initial voucher lines when financial, planned dates and amounts, the account pair, installment status, Excel import and save/print. Edit/delete apply to drafts, in keeping with Sigma's financial controls. Presentation uses Sigma's routed editor, editable rows, tables, tabs and print controls. |
| Finance and locking | The financial plan posts its balanced initial journal on approval. The non-financial plan links one posted bill line or prepaid opening balance through the existing unique source reservation. Custom prepare filters approved installments by due month; save reserves rows and creates a draft per accounting date in one transaction; each draft becomes recognized on successful journal posting. The existing controls handle unapproval, void and closed periods. A posting preview shares the transaction branch scope used for save. |
| Access and reads | Whole-document branch read scope covers plan list/settings/detail. Writes enforce branch transaction scope and the action-specific grants. Run history exposes the accounting date and its journal identifies the source plan. The journal view deep-links to the initial plan. The prepaid report omits funding reservations and the fiscal-year report includes approved installments without counting funding twice. |
| Calculations and numbering | Plan totals are calculated by the server. Newly added plan money reads use exact decimal text and writes accept decimal strings. The existing number service numbers the plan; the journal resolver independently numbers financial and monthly journals. |
| Build | Angular development bundle generated successfully. The final Angular template/type check passed. The backend API and EF project built in an isolated output directory because the running development API was holding the normal Debug files. The existing API instance was left running. |
| Tests and lint | The filtered .NET suite passed 10/10 across CustomRun, PlanAmounts and both existing amortization report test classes. The three XLSX parser tests passed using the isolated Jasmine runner. The full Angular test build reported unrelated existing spec errors before it could execute the selected spec. Changed Angular TS/HTML lint passed. |
| Migration and data | Applied only 20261207174335_AddCustomAmortizationPlans, from the verified 20261206173500_AddLimousineInvoiceGenerationIdentity baseline, on SQL5106 / db_a82a9c_sigmaoperations1. The reviewed SQL ran under the EF migration lock in a transaction. Re-read the history and schema and checked five trusted checks, eight trusted foreign keys and four core indexes. Subscription 1007 had zero active standalone custom schedules before and after, and zero new plan/detail rows after applying the schema. No correction, backfill or business-row mutation was performed. |
| Guide | The vouchers section now links bilingual plan and monthly guide topics in amortization-topic.ts. Both routes retain the application's shared menu and authorization framework. |
| Runtime and performance | Browser and application acceptance remain pending. Source review compared branch filtering, date selection and grouped execution. No browser widths, print rendering or SQL timings were measured. A tenant operator can confirm the financial and non-financial examples using deliberately unequal installments, an approval, a repeated prepare, and a closed accounting period. |

The frontend and backend workstreams used separate ownership. The root integrated navigation, authorization, monthly execution, reports, schema and verification and reconciled scoped repository diffs. Suggested commit messages: backend "Add custom amortization vouchers and dated installment runs"; frontend "Add custom amortization plan register and editor"; documentation "Record custom amortization plan contract and verification".

### Monthly page with two tabs

The owner narrowed the first screen to a single page with Regular and Custom tabs and approved keeping the plan screen separately. Each monthly mode has an independent month and preview, a five-column grid with a row calculation action, a count and total, and Prepare, Excel and Save. Saving stays in the selected tab and offers access to saved batches after success. Authorized batch and schedule routes remain available through their existing links and the in-app guide. The plan editor route and its implementation were outside this change. No backend, database or accounting changes were needed for this follow-up.

Verified Angular development build, strict Angular template/type checks, lint for the four changed UI files, and scoped whitespace checks. Browser acceptance remains pending.
