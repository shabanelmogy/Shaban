# تسليم صلاحيات محرر عقود الإيجار

| البند | القيمة |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| التاريخ | ١٠ نوفمبر ٢٠٢٦ |
| العقد | [عقد الوصول](RENTAL_AGREEMENT_ACCESS_CONTRACT_FREEZE.md) |
| النطاق | محرر الإنشاء والعرض والتعديل والطباعة وتقسيم الرسوم، واستهلاك مصدر الاتفاقية الرئيسية، وسياق طلبات الكتابة |

العرض يقرأ صفًا واحدًا عبر `RentalAgreementService.getView` تحت `RentalAgreement.View`، ويستخدم إسقاط `RentalAgreementListVM` الذي يطابق أعمدة الجدول الحالية. لا يطلب العرض قراءة التفاصيل أو قوائم التعديل. التعديل يستخدم `RentalAgreementService.getDetails` ويحمل `RentalAgreementDetailVM` الكامل عند فتح مسار التعديل. الطباعة تظل قراءة مستقلة عند طلبها، لأن مستند الطباعة يعرض الرسوم والتفاصيل المالية المحفوظة. زر التعديل يعتمد على حالة الصف الخفيفة وصلاحية التعديل، ثم يعيد قراءة التفاصيل قبل التعديل.

Owner verification boundary — 2026-11-28: the owner requests source-only iteration for this slice. Do not run an application build, standalone TypeScript checks, or Angular tests for development speed. TypeScript and template diagnostics are reviewed through the owner's IDE; any reported IDE error is fixed in source and recorded in the next handoff. Source inspection and scoped diff review remain the agent checks.

Branch-write correction — 2026-11-28: Rental Agreement rental-only booking options now return vehicles from the actor's transaction branches. The writer validates the selected vehicle branch before creating BookingCharge children, and `BranchAccessDeniedException` remains an expected 403 path through the outer exception middleware instead of being recorded as an unexpected 500. Read access to a branch does not grant transaction access.

الإنشاء مستقل عن عرض العقود. يحتاج إلى `RentalAgreement.Create` ومصادر التهيئة والتعرفة وإعداد الضريبة. التعديل يحتاج `RentalAgreement.View` و`RentalAgreement.Update` ومصادر التهيئة والتعرفة المشتركة بين مساري الكتابة. طلب إعداد الضريبة خاص بالإنشاء. يبقى مالك الضرائب والحساب والتعرفة الحالي مسؤولًا عن السلوك المالي. حارس `currentAccessGuard` تحت تخطيط التطبيق يستهلك السجل المركزي، والمسارات الحالية تستبقي حارس الخروج لمسودة غير محفوظة وتحويل `details/:id` إلى العرض.

إرسال حمولة تحتوي معرّف اتفاقية رئيسية يحتاج `RentalMasterAgreement.View` حتى إذا ظل المعرّف كما كان في تعديل عقد مرتبط، وفق فحص الخادم الحالي. تغلق نافذة اختيار الاتفاقية إذا سُحبت تلك المنحة، ويبقى محتوى باقي محرر العقد حسب منحته. فتح العقد من بند الاتفاقية الرئيسية يتبع عقد المصدر المثبت، بما فيه تطابق الاتفاقية والبند والعميل واعتماد المصدر.

| القراءة | المالك والتصنيف | الإلغاء وعرض التقدم |
|---|---|---|
| `RentalAgreement/{id}/view` | قراءة خفيفة لعرض صف الاتفاقية الحالي | داخل تهيئة العرض، يلغى بتغير الوصول أو هوية العقد |
| `RentalAgreement/GetByWithNavigationsId/{id}` | قراءة التفاصيل الكاملة للتعديل أو الطباعة عند الطلب | داخل تهيئة التعديل أو طلب الطباعة، يلغى بتغير الوصول أو هوية العقد |
| `RentalAgreement/VehicleTypes` و`RentalAgreement/Projects` و`Booking/options?rentalAgreementOnly=true` | مصادر خيارات مباشرة بلا تفعيل تخزين مرجعي محلي لها | طلبات متوازية ضمن دورة تهيئة الإنشاء والتعديل |
| `Customer/GetSelect` و`Country/GetSelect` | التخزين المرجعي المعتمد في `BaseService`، وإبطال القائمة من الكتابات الناجحة بواسطة خدمة المصدر. يستعمل `ReferenceLookupBindings` مراقبة منفصلة بعد أول نتيجة ناجحة | تُفصل المراقبات عند السحب وتُعاد بعد التهيئة. تحتفظ المسودة بالتسميات المنتقاة بصورة مقيدة وتعرض الأخطاء وإعادة المحاولة |
| `RentalMasterAgreement/GetSelectByCustomer?customerId={id}` | قائمة مباشرة مقيدة بالعميل المختار؛ يمسح المحرر القائمة والاختيار السابقين عند تغير العميل | ضمن محرر الكتابة بعد اختيار العميل، مع إلغاء الطلب عند تغير الوصول أو هوية العقد |
| `RentalMasterAgreement/{id}/view` | قراءة وثيقة مباشرة للمحرر المضمّن من اتفاقية رئيسية | تُعاد عند استعادة المنح للتحقق مجددًا من المصدر قبل الحفظ |
| `SettingsCommonModel/GetMySetting` | استثناء الإعداد المفرد في التخزين المشترك عبر `TaxSettingsService` و`CommonSettingsService`، مع إبطال من حفظ الإعداد | طلب إنشاء تحت مالك تقدم التهيئة. جرى فصل إلغائه عن إعادة تهيئة خيارات نفس الوثيقة |
| `Tariff/GetBookingCharges` | حساب تشغيلي مباشر حسب النوع والتواريخ، مع تأخير قصير لاستيعاب تغير المدخلات | تُلغى النسخة القديمة عند طلب جديد أو سحب المنحة، وتبقى نتيجة التعرفة المكتملة ومسودتها بعد عودة المنحة |

مالك تقدم القراءات هو `ReferenceLookupStatusComponent`. يستخدم المحرر المستقل تقدم الصفحة، ويورث المضمّن نطاق الحوار. تدار نتيجة الحفظ المرسلة بواسطة `CAN_PRESENT_API_OUTCOME`. يستكمل الطلب عند انقضاء الممثل أو الوثيقة، ويثبت نجاحه قبل محاولة إغلاق المحرر أو إظهار النتيجة. تمتد معالجة السياق كذلك إلى الحذف وإعادة الفتح والإبطال والوثائق والتأمين وتغيير موعد التسليم والمندوب عبر معاملات اختيارية في خدمة العقود.

يُثبت المحرر هوية الممثل ونمط العقد ومعرّفه، أو هوية الاتفاقية والبند للمحرر المضمّن. انتهاء الهوية دائم على المثيل المركب. سحب المنحة داخل الهوية نفسها يوقف القراءات والتركيز والطباعة ونوافذ الاختيار والقرار والتوليد، ويخفي الملخص والطباعة والمحتوى المحمي. يستأنف المحرر التهيئة عند الاستعادة دون استبدال المسودة. تظل تغييرات تقسيم الرسوم غير المطبقة متاحة عند إعادة فتح الحوار، ويُعاد فتحه قبل الحفظ إذا بقيت فيه تغييرات. الخروج المحلي يبقى متاحًا بعد انتهاء المنحة مع مراعاة قرار تجاهل المسودة وعمر طلب الحفظ. يعود مستخدم الإنشاء فقط إلى صفحة الوصول.

مرجع Speed المؤرخ ٢٨ أكتوبر يدعم فصل العرض عن فتح الإنشاء والتعديل في `C0539`، الأسطر ١٤٧٩–١٤٩٣، ويدعم اعتماد خيارات العملاء والمركبات والتعرفة وتقسيم الرسوم في `C0530`، الأسطر ١٨٨ و٥٧٨–٥٩٣ و٨٤١ و١٤٤٦. الدليل الأصلي `S206` يسمي المسار Lease، ولذلك لم يُستخدم لإثبات دورة تحرير Rental. Odoo متاح كمرجع مكمل، ولم توجد فجوة مفاهيمية تستدعي نقله إلى عقد الصلاحيات. أحداث الإغلاق والاستبدال والتمديد من Speed خارج نطاق تفعيل صلاحيات محرر سيجما الحالي.

أُضيف المتطلب المشترك في `rental-agreement-access.ts`، وطُبق في `components/details/details.component.ts` وقالبها. يتولى الجذر جرد التغطية والدليل داخل التطبيق. تغييرات الخدمة والمواصفات في `services/agreement.service.ts` و`services/agreement-source-access.spec.ts` و`components/details/master-agreement-source-access.spec.ts` تغطي القراءة المستقلة، انتهاء المسار، استعادة مسودة تقسيم الرسوم، الوصول الآمن عند الخروج، ونقل سياق نتيجة الكتابة.

فحص المصدر حلل ٨ ملفات وقوالب، وراجع ٩٠ مسار استيراد و١١٤ اسمًا مستوردًا دون نتائج، ومرّ `git diff --check` في المسارات المحددة. هذه الأعداد تشمل المسار الحالي ومواصفات المصدر السابقة في النطاق. بناء Angular والاختبارات وتجربة الواجهة وقياس الشبكة عند المالك. اقتراح القياس هو مقارنة طلبات فتح العرض بملف شبكة واحد والتأكد من غياب قوائم الخيارات الخمس، ثم تجربة السحب والإعادة أثناء فتح محرر وطلب حفظ. لا حاجة إلى هجرة أو فهرس من تغيير المحرر. اقتراح رسالة Git للواجهة `Apply rental agreement editor access and outcome ownership`.
