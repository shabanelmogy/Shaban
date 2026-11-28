# Settings layout UI contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-01 |

Consumes the frozen SETTINGS_LAYOUT_MAINTENANCE_EVOLUTION_PLAN.md.
Owner: root; consumers: SettingsLayout and its24 child templates, global shared
styles, EditorTabs, FeatureTitle, Administration guide. No delegated writes.

- Shared route/page/panel shell; parent card and child content stretch to the
  same inline edges. No viewport-height calculations or local page palette.
- Shared child allocation separates title, body and Save. Body is the vertical
  content scroll owner; vertical section navigation is an independent region.
- Internal vertical tabs on Common, Document Number and Fields only; stable
  IDs/labels, one selected section, persistent parent model and mounted controls.
- Keep current fields, field types, control names, enum meanings, requiredness,
  child data, action handlers, route paths, GET/write URLs and response wrappers.
- BE16 single-row/keyed settings and one owning Save remain unchanged. In
  particular tabs do not POST individual fragments or delete omitted settings.
- Preserve API Key independent Google/DeepSeek actions and dirty-exit guard;
  preserve list/dialog actions on holiday, toll and traffic-file settings.
- Source-supported layout/accessibility corrections only. Financial policy,
  numeric policy, permission changes and legacy backend migration are separate.
- Source checks only; no executed build, test, lint, browser, database or migration.

Final binding/control preservation, scoped changes, cache/loading/performance
evidence and remaining owner checks live in SETTINGS_LAYOUT_FEATURE_REVIEW.md.

## ملحق مجمد — تحسين محتوى التبويبات، ٢ نوفمبر ٢٠٢٦

طلب المالك تحسين تنسيق العناصر داخل التبويبات بعد التنظيم الأول. يقتصر
التعديل على عرض الحقول الحالية: المجموعات الدلالية في بطاقات FormSection
المشتركة، وشبكة حقول منتظمة تتكيف مع عرض المحتوى الفعلي، وخيارات منطقية
في صفوف واضحة قابلة للالتفاف بعمودين ثم عمود واحد. تُزال أعمدة العرض
والهوامش القديمة من الحقول التي تتبنى الشبكة. تظل الجداول والحوارات
ومجموعات الحقول والتبويبات والنماذج وعمليات القراءة والحفظ كما هي.

يملك styles.scss توزيع محتوى الإعدادات العام؛ تملك FormSection البطاقات
والعناوين والثيم؛ وتبقى عناصر الإدخال الحالية بمالكيها. لا CSS خاص لكل
صفحة، ولا إعادة تشكيل سياسة مالية أو خلفية. تبقى بيانات التحميل والكاش
والأداء في التقرير السابق صالحة لأن هذه الشريحة لا تغيّر أي طلب.

تُقارن جميع ربطات الحقول والمدخلات والإجراءات بالنسخة الموجودة عند بدء
المتابعة، لا برأس المستودع وحده، مع حماية تعديلات الإيجار والفواتير
والأدوات المشتركة المتزامنة. الفحص مصدري؛ قبول العرض والتشغيل عند المالك.

## ملحق مجمد — مجموعات داخل تبويبات داخلية، ٢ نوفمبر ٢٠٢٦

طلب المالك تحويل المجموعات المتتالية داخل القسم إلى تبويبات داخلية،
ومثاله مجموعات العام والنظام في العامة. يُحتفظ بالتنقل الرئيسي الرأسي،
وتستخدم المجموعات المتعددة داخله شريطًا أفقيًا من EditorTabs الحالي.
تظل المجموعة الوحيدة بلا شريط إضافي. ينطبق التركيب على العامة والترقيم
وأجزاء الحقول ذات المجموعات المتعددة، والإشعارات.
The [User Management layout decision](USER_MANAGEMENT_SETTINGS_CONTRACT_FREEZE.md)
owns the current presentation for that tab.
في النماذج والحقول يظل اختيار نوع النموذج ظاهرًا قبل تبويبي الإلزام والإضافة.

يُستخرج تركيب قوالب المجموعات إلى رفيق ضمن مالك EditorTabs، بمفاتيح
ومعرّفات مستقلة لكل مستوى. تبقى جميع القوالب مركبة مع إخفاء غير المختار؛
ولا طلب أو حفظ عند التبديل. يفتح التحقق القسم الرئيسي والمجموعة الداخلية
قبل استعمال focusField الحالي. الشريط ثابت ومنطقة المجموعة هي مالك
التمرير الوحيد؛ الطباعة تطلق الحدود وتظهر المجموعات. لا عقد خلفي متغير.

## ملحق مجمد — البحث عن التبويبات، ٣ نوفمبر ٢٠٢٦

يبحث كل حقل في أسماء التبويبات المترجمة في شريطه: صفحات الإعدادات،
والأقسام الرأسية، والمجموعات الداخلية. البحث محلي وفوري ويطابق جزءًا
من الاسم. يعرض حالة عدم المطابقة ويعيد المسح كل الخيارات المتاحة.
يبقى المحتوى الحالي والمسودة عند التصفية، وتفتح النتيجة بالتنقل المعتاد.
يعيد التحقق إظهار تبويب القسم أو المجموعة إذا أخفاه البحث. لا تعتمد
التصفية على قيم الحقول أو استدعاء خدمات ولا تدخل في حمولة الحفظ.

## Amendment — Common settings search, 2026-11-21 (owner decision)

On the Common page one search above the sections replaces per-strip tab-name search:
it matches option labels as well as group and section names, shows the matching
options with their Section › Group path, and opens the chosen option in its section
and group. The other rules of the tab-search addendum (local, immediate, no values,
no service calls, no effect on the save payload, draft kept) still apply. Layout and
evidence: `COMMON_SETTINGS_FEATURE_REVIEW.md` § Common regrouping and search.

## Amendment — Settings tab titles, 2026-11-22 (owner decision)

The Settings navigation supplies the visible name of each routed tab. Remove
the repeated heading and icon inside those pages. Keep the FeatureTitle slots
for projected commands and useful guidance, and collapse the entire header
when neither is present. Preserve field-group headings, dialog titles and
print context. This workspace-specific UI3 exception is applied by the routed
Settings styles. Forms, actions and persistence use the existing contracts.

The SettingsLayoutComponent suite passed both ChromeHeadless tests, including
the regression for hidden titles and retained actions and guidance. ESLint
passed on the changed TypeScript specification. Live visual acceptance remains
pending, including narrow widths and RTL.

The Angular development build completed successfully. Suggested commits are
"Hide repeated Settings tab titles" (Angular) and "Record Settings tab title
presentation" (documentation).

## Amendment — Common System cards (2026-11-22, owner decision)

Within Common, the System tab shows Date, time and currency and Branches and
entry as two titled cards in one panel, in that order. The owner approved
removing the two internal System tabs. The shared settings content pane owns
scrolling and the existing Save applies to both cards. The current row order,
field bindings and validation mapping still apply. The other Common sections
use the previously approved internal tabs.

Both System card headings use a tighter layout on screen so the cards fit in
short desktop panes. Keep the labels, icons and available heading actions visible
with a small gap between the title and its fields. The same content pane scrolls
when the available height is insufficient.

## Amendment — Common Tax cards (2026-11-22, owner decision)

The Tax tab shows Rate and inclusion above Tax on imports as two titled cards
in one panel, using the compact headings and icons of the System layout.
The shared settings content owns scrolling and the existing Save applies to
both cards. The nine field bindings, their order and validation mapping still
apply. The owner approved removing only the internal Tax tabs.

## Amendment — Common Rental groups (2026-11-22, owner decision)

The owner approved four internal Rental tabs, in this order: Pricing and
duration, Opening an agreement, Extension and closing, and Vehicle movements
and inspection. Keep the existing 57 controls. Pricing combines the three
existing rate, grace and half-day/weekend cards. Opening includes the
young-driver card. The three check-in mileage and vehicle status controls
belong with vehicle movements above check card and fuel. The existing
settings-group component owns tabs, focus and the bounded content pane.
The current form, validation and whole-page Save still apply.

In Pricing rules, the four rate fields and four choices share one row when
the available pane width supports all eight controls. At intermediate widths
the fields and choices each get their own row. Narrow panes retain the shared
responsive stacking and wrapping labels.

Rental card headings use the same compact icon and spacing as System and Tax.
The inner tab label supplies any heading repeated by its card.

Grace periods shows its four fields in one row when the pane is at least
700px wide. Narrower panes use the shared responsive grid.

In Half day and weekends, each half-day From/To pair occupies its own row
above the weekend controls. The same order applies when fields stack in a
narrow pane.

## Amendment — Common Bookings and quotations cards (2026-11-22, owner decision)

The owner approved retaining the three existing tabs. Booking shows Booking
details and deposit above Confirmation and conversion to agreement. The
manual and default confirmation choices sit together. Tariff and quotation
validity shows Quotation validity above Tariff card options. Web booking
keeps the rate card and vehicle availability options above the integration
keys and Generate Key beside the Web Booking API Key. The shared FormSection
and settings group component own card presentation and tab navigation.
The form, field bindings, permissions and Save and Generate Key actions
continue to use their existing owners.

## Amendment — Remaining Common groups (2026-11-22, owner decision)

The owner approved the ten-section recommendations in Common settings review.
Lease, Accounting and closing, and Customers and contacts show both cards
in their main panel. Lease invoice rule and type appear next to each other
for each customer type when the pane can fit two columns. Weekly and monthly
invoicing share Recurring invoicing. The other approved card splits keep
their existing parent section and internal tab. The resulting ten sections
contain 215 existing controls and 23 internal tabs.

Keep the current Common form, validation order, permissions and one Save.
UI1 and UI13 own the cards, responsive grids, navigation, and scroll
allocation. Existing control bindings and values remain the source of truth.

The owner requested that Weekly invoicing use the full row width. The
individual and company rule fields share two equal columns above 520 CSS
pixels of content width and each uses a full row at narrower widths. The
four choices use the shared settings options grid.
