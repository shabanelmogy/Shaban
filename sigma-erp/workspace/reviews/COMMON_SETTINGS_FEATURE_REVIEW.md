# Common settings review

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Shape | UI06 tabbed settings workspace, BE16 single-row settings |

Review of Sigma's **Settings > Common** page against the owner's Speed screenshots
(2026-11-21). Source-read only; nothing was changed in the application. The per-setting
map, grouped by consuming screen, is
`references/settings/COMMON_SETTINGS_BY_SCREEN.md`.

## Findings

1. **Save drops 147 settings (blocking).** The page has 232 form controls and saves
   them through one call (`CommonSettingsService` → `SettingsCommonModel`). The
   model and its view models have 89 fields, so 147 controls are shown, editable and
   silently lost on Save. They include half-day slabs, weekends, young-driver age,
   monthly and lease invoicing rules, and about 120 option flags.
2. **Two name mismatches.** The page uses `separateMakeAndModelInFleet` and
   `displayExtendedAgreementDetailsInLogAndExportRentalLease`; the model has
   `SeparateMaleAndModelInFleet` (typo) and `DisplayExtendedAgreementDetailsInLogAndExport`.
   Both are dropped today.
3. **Dead duplicate fields.** `FuelPostExpenseAndRevenueSeparately`,
   `FuelPostNetProfitOrLoss` and `FuelIncludeBuyBack` repeat
   `AssetDisposalPostingOption` and `IncludeBuyBack` under fuel names; no control
   binds them.
4. **Dead parallel settings tables.** `RentalSettings`, `TimeSettings`,
   `GeneralSettings`, `LeaseInvoicingSettings`,
   `WebBookingSettings`, `UtilizationSettings`, `ServiceSettings`, `FuelSettings`,
   `OtherSettings`, `TripSettings` and `TollSettings` (eleven) each have a table,
   service and controller, and many of their columns are the dropped Common fields. No
   screen calls them (their frontend services are commented out in `layout.module.ts`).
   `RentalQuotationSettings` stays: the Fields settings page owns it.
5. **78 Speed settings are missing** from the page, for example the hour-based grace
   periods, Post Tax Inclusive, Make Tariff Card Mandatory, two invoice-merging cases,
   excess-KM invoicing rules, charge-type allocation, credit-card commission options,
   fiscal-year and month-close checks, amortization plan options and loan-bill options.
6. **Saved but unread.** 64 saved settings have no reader outside Settings; 20 are
   read. A saved flag without a reader changes nothing in the application.

## Completion plan (decision needed)

| Step | Work | Owner rule |
|---|---|---|
| 1 | Persist the 147 dropped controls and fix the two names: add the fields to `SettingsCommonModel` and its view models, one scoped migration on the experimental database | BE16 single-row settings; Master1 clean-start model |
| 2 | Remove the three dead fuel fields and the eleven dead parallel settings tables, services and controllers | Master5 dead roots are removed |
| 3 | Add each Missing setting to the Common page in the task of the screen that consumes it, with its reader | Guide section of that screen |
| 4 | Implement readers screen by screen during each screen's review, using the guide | Screen contract records default and enforcing owner |

Decision (owner, 2026-11-21): steps 1 and 2 store everything in the one Common row.

## Implementation state

Steps 1 and 2 were built on branch `feat/common-settings` (backend `565c0321` +
`0405d365` on `Test`, frontend `b7adc459` on `master`) and merged into `feat/reports`
on 2026-11-21 (backend `680ad60a`, frontend `d1cfaf30`; not pushed). Backend test
`SettingsCommonPersistenceTests` (`f5cde81b`) round-trips every scalar Common option and
checks the expand-step column mapping.

- Backend: 145 fields added to `SettingsCommonModel` and its five view models (defaults:
  young driver age 25, weekend Friday/Saturday with 200 km, half-day slabs 0-5 and
  13-17, monthly and lease invoicing Calendar Month/Advance, sales person designation
  Rental Agent); `SeparateMakeAndModelInFleet` replaces the misspelled property;
  `PercentageFuelSurchargeInvoice` is `decimal`; eleven unused settings tables and their
  code removed.
- Frontend: controls renamed to the saved names, monthly and lease Type lists use
  `InvoicingType` (Advance/Post), the unbound `renalQuotationsValidityDays` control and
  the unused `invoiceType` enum removed.

**Split schema change (owner decision, 2026-11-21).** The expand migration
`CompleteCommonSettingsAndRemoveDeadSettings` added 145 columns plus
`PercentageFuelSurchargeRate` and dropped the eleven tables while older builds still read
the old columns; the contract migration `ContractCommonSettingsColumns` (`1cdc6761`)
then dropped the old `PercentageFuelSurchargeInvoice` bit column and the three fuel
posting columns by hand and restored the final names. Both are applied to
`db_a82a9c_sigmaoperations1`; no migration is pending and the model matches the snapshot.

**Database events, 2026-11-21 (experimental data, owner accepted).** The older
`AddLeaveDeductionHistoricalBranches` was blocked by one soft-deleted Deduction row
(Id 2, company 1007) without an employee; that row, with no references, was deleted and
the migration applied. Applying it with `dotnet ef database update <that migration>`
first reverted the five later migrations, so their data reset when they were re-applied:
`CustomerDepositRefund` rows, `Driver.StaffId` links, `RentalAgreement.SourceBookingId`
and the new Common columns (back to defaults). Use `database update` without a target to
apply an older pending migration.

**All Speed options on the page (owner request, 2026-11-21).** Step 3 was done at once
instead of screen by screen: 79 options (the 77 missing ones, `PostTaxInclusive` as its
own flag, and the two grace-period hour fields) were added to the page, the model and the
view models; migration `AddRemainingCommonSettings` adds 79 columns and is applied. The
page now has 311 controls, all saved. Reviewer assumption: the two Excess KMs Invoicing
Rule selects use a new `ExcessKmsInvoicingRule` enum (`Monthly`, `AgreementClosing`);
Speed showed only Monthly, so the owner confirms or corrects the other option.

**Tax Inclusive was inverted.** `TaxInclusionType` is `TaxInclusive = 0`,
`TaxExclusive = 1`, but the page sent 1 for a ticked Tax Inclusive box, so the tax
policy read the opposite. The page now sends 0 when ticked and reads 0 as ticked.

Verification: backend Release build, `SettingsCommon*` and `SettingsWorkspaceAdminEndpointTests`
73/73 passed after the contract step, `has-pending-model-changes` reports none; frontend `tsc`, ESLint and Angular
development build passed. Pending: browser save/reload of the Common page, push and PR.
Step 4 (readers) follows screen by screen.

## Common tab grouping review (2026-11-21)

Tier S, source review of the Common tab's grouping in the current working tree.
UI06 owns the workspace shape, and the Settings Layout UI contract owns its
vertical sections and horizontal groups. The backend shape is BE16 single-row
settings. The current frontend saves the form once through `SettingsCommonModel`
and uses the same form across tabs.

The template has 311 distinct controls across 11 sections and 39 horizontal
groups. The section arrays and inner `groupControls` match the rendered fields.
The labels **Additional options** and **More options** each appear eight times.
The five largest sections are Rental and Movements (62), Invoicing and Purchases
(54), Fleet and Assets (40), Reporting and Printing (35) and Receipts and
Payments (34). General and System (30), Booking and Quotations (17), Customers
and Contacts (16), Workshop (10), Fuel (7) and Tax and Pricing (6) hold the rest.

| Where the user looks today | Finding and proposed placement |
|---|---|
| General and System → More options | Fiscal-year requirements, month closing and voucher imports belong under Accounting and Period Closing. General and System can focus on date, time, currency and session preferences. |
| Rental and Movements → Rates and Grace / More options | Group minute- and hour-based grace periods together. Move the merge-on-to-date option and Lease excess-kilometre invoicing to Invoicing. Keep distinct groups for pricing and duration, agreement lifecycle, and vehicle movements. |
| Invoicing and Purchases → Weekly Invoicing / Payment Methods | Receipt allocation by charge and receivables and DDA receipt methods belong in Receipts and Payments. Group invoice merge options together. Use separate sections for Invoicing and for Purchases and Supplier Bills, with a dedicated Advance Tax group under Invoicing. |
| Receipts and Payments → More options | Give allocation, cards and commission, and cheques and deposits their own groups. Put loan bill and instalment options together under Accounting and Period Closing. |
| Fleet and Assets → Alerts and Defaults | Keep the mileage alert there. Move invoice-date rules to Invoicing, month-closing checks to Accounting, and tariff selection and initial confirmation to Booking and Quotations. Group vehicle master data separately from asset valuation, depreciation and disposal. |
| Reporting and Printing → Time of Day / Additional options | Move the required card information option to Receipts and Payments. Group the utilization report's time and the driver timesheet rule under operational reports. Use named groups for statements of account, dashboards, and printing or export. |
| Tax and Pricing | Rename this section Tax. The current six controls are tax fields. Place tax exceptions that apply to toll, fine and parking surcharges with tax policy. |

The field catalog by consuming screen supports these placements. Its reader
status and the labels describe different evidence. The proposed names and
destinations are presentation choices, and this review does not infer that a
stored flag has an enforcing reader or that similar options are interchangeable.

UI13 and the frozen Settings Layout UI contract specify searching translated
tab names. Common's vertical strip and shared inner groups render `EditorTabs`
without a search input, and the current `EditorTabs` API has no `searchLabel`.
The in-app guide also describes two General and System groups while the current
template renders three. Both are source/documentation differences.

References read include the Speed analysis guide section 17, original local
explanations S191, S071 and S250, and the dated Settings cycle R0103/C0431.
They support the date and currency, rental calculation, and invoice cadence
distinctions and show one Common save. The pinned Odoo collection was checked
for applicability. Sigma's group placement follows the existing screen and
field map. The relevant Sigma sources are the Common template, component and
service, the shared EditorTabs and SettingsGroupTabs components, the Arabic
labels, and `UserGuide/content/settings-topics.ts`.

Verification was static. No application changes, build, tests, lint, browser
or database work were performed. Runtime acceptance for a future regrouping
should exercise navigation, draft retention, invalid-field focus and the one
whole-form Save.

## Common regrouping and search (implemented 2026-11-21)

Owner decision: regroup by the consuming-screen families of
`references/settings/COMMON_SETTINGS_BY_SCREEN.md` and add search over option names.
`common-settings-layout.ts` is the single source: 14 sections (System, Tax, Rental,
Bookings and quotations, Lease, Invoicing, Receipts and payments, Purchasing and
supplier bills, Accounting and closing, Statements and reports, Customers and
contacts, Fleet and movements, Assets and amortization, Workshop fuel and fines) and
44 named groups, at most 18 options each; no group is called Options or More options.
The template keeps every field's markup, the form, validation reveal and the single
Save; section control lists come from the layout. All 311 controls are placed once.

Search above the sections matches option, group and section names in the current
language, lists up to 40 results with their Section › Group path, and opens the
option through the existing section activation, `SettingsGroupTabs.revealControl`
and `focusField`; Enter opens the first result and Escape clears. It never reads
values or calls services. The in-app guide describes search and the new grouping.
Verification: `tsc`, ESLint (no errors) and the Angular development build passed;
browser acceptance is pending.

## Compact settings on smaller desktops (2026-11-22)

The owner asked for a denser Common tab starting at approximately a 19-inch
display. UI1 and UI13 continue to own the bounded editor and the shared
settings grids and tabs. The Common stylesheet applies smaller search, section,
field and checkbox spacing at a viewport width of 1440 CSS pixels or less.
This width is a practical threshold because physical size varies with display
resolution and scaling.

The existing settings content container allows three field columns from 820px
and two checkbox columns from 640px in compact mode. The shared stacked layout
continues at narrow pane widths. Text size, control bindings and the fixed Save
stay on their existing owners.

The Angular development build passed. The targeted CommonComponent Karma
suite passed both tests, covering widths of 860px, 690px and 510px for the
settings content. ESLint passed on the changed test, and scoped diff checks
passed. Live visual acceptance on a 19-inch display remains pending.

Suggested commits: "Compact Common settings at smaller viewport widths"
(Angular) and "Record Common settings responsive density" (documentation).

## System desktop fit and removal of Common search (2026-11-22)

The owner requested a more compact System section and removal of the Common
search above the section navigation. This supersedes the search portion of the
2026-11-21 decision. The bilingual in-app guide now directs users to the section
tabs. All 311 settings remain mapped to the same validation groups and Save.

Common opts into compact desktop vertical navigation through the shared
EditorTabs owner. The System field grid uses three columns from 700px of content
width and four from 850px. The existing scroll owners remain available for
narrow or short spaces. Four targeted ChromeHeadless specs passed, including
both internal System groups and the section navigation in a 1080 × 520 CSS-pixel
workspace pane in English and Arabic.

The development build passed. ESLint reported zero errors and one existing
CommonComponent lifecycle-interface warning across seven checked files.
Scoped diff and control-inventory checks passed. Live application acceptance
is pending.

Suggested commits: "Fit System settings on short desktops and remove Common
search" (Angular) and "Record System layout and removal of Common search"
(documentation).

## Web Booking settings layout (2026-11-22)

In Bookings and quotations, Web Booking places the rate card and the
available-vehicle groups option together above the two API key fields.
The shared Generate Key button stays with the Web Booking API Key field
and wraps below the input when necessary. UI24 owns the action styling.
The Common grid adopts two columns from 640px of available pane width
and stacks below that threshold. The four form bindings, validation paths
and the existing command are intact. The bilingual in-app guide shows
the section order and action location.

The five scoped CommonComponent tests passed. Layout assertions cover
the settings and key rows at 860px and stacking without overflow at 260px.
ESLint on the template, test and guide passed. Live visual acceptance
remains pending.

The final Angular development build and scoped diff checks passed.
Suggested commits: "Organize Web Booking settings and key action" (Angular)
and "Record the Web Booking settings layout" (documentation).

## System date, time and currency rows (2026-11-22)

The owner requested three fields in the first row, more space for Time Zone,
and Currency Code at the start of the second row. In the tabbed settings
workspace (UI06), `CommonComponent` uses the UI1 shared settings grid and the
existing content-width query. From 700 CSS pixels of pane width, Time Zone spans
two tracks next to Date Format and Tenant Login Timeout. The four currency
fields fill the second row in form order. The shared narrow layout, form bindings
and UI13 tab and scroll owners remain in place. The Common settings topic in
`settings-topics.ts` documents the row order in both languages and is available
through the Administration guide at `/UserGuide/administration`.

The default `ng test` configuration failed during compilation in unrelated
specifications. The targeted command `ng test --watch=false --browsers=ChromeHeadless
--include=src/app/modules/Administration/Settings/components/common/common.component.spec.ts
--ts-config=<temporary scoped spec config>` used the same test setup with only
the CommonComponent spec and declaration files included. The two System layout
checks failed against the prior stylesheet and all five specs passed after the
change. The checks cover first-row widths, second-row placement and short-pane
fit in English and Arabic. ESLint passed for the template, spec and guide.
The Angular development build (`npm run build -- --configuration=development`
with output directed to a temporary folder) and scoped diff checks passed.
Live visual acceptance in the Settings workspace remains pending.

Suggested commits are "Arrange System date, time and currency fields" (Angular)
and "Record the System field layout" (documentation).

## Single System panel in Common (2026-11-22)

The owner approved placing Date, time and currency above Branches and entry as
two visible cards in the System tab. The Settings layout contract records the
exception to the earlier agreement for internal tabs.

| Concern | Owner and evidence |
|---|---|
| Cards and scrolling | UI1 and UI13. `CommonComponent` renders two compact FormSection cards directly under the System panel. The shared settings content scrolls and the Save footer remains outside it. |
| Controls and validation | The 13 System field bindings, control paths and order match the prior template. The System mapping still activates the section before the shared focus helper reveals the field. |
| Field order | The wider Time Zone field and Currency Code at the start of the second row use the existing grid on wide panes. |
| In-app guide | The bilingual Common topic in `settings-topics.ts`, linked from `/UserGuide/administration`, shows both cards, their order and the Save behavior. |

On screen, each heading keeps its sliders icon in a 20px container. It uses 5px
of spacing on either side of the divider below the title and 8px of card block
padding through the shared compact FormSection style. Before the heading
change, both languages needed 423px of content height in a
1080 × 420 CSS-pixel workspace with a 374px content pane. After the change both
cards fit. At a 190px workspace height, the content pane still scrolls.

All seven scoped CommonComponent and FormSectionComponent tests passed in
ChromeHeadless. The checks cover the two headings, icons and cards, currency
row order, fit and scrolling in both languages, and Save focusing the invalid
Currency Code control when System was inactive. The temporary test config
restricted compilation to the two specs and project declarations.

```powershell
$common = 'src/app/modules/Administration/Settings/components/common/common.component.spec.ts'
$section = 'src/app/modules/shared/components/form-section/form-section.component.spec.ts'
npm run ng -- test --watch=false --browsers=ChromeHeadless "--include=$common" "--include=$section" "--ts-config=$testConfig"
& .\node_modules\.bin\eslint.cmd 'src/app/modules/Administration/Settings/components/common/common.component.html' $common 'src/app/modules/UserGuide/content/settings-topics.ts'
```

ESLint passed for the template, Common spec and guide. The Angular development
build (`npm run build -- --configuration=development` with a temporary output
path) and scoped diff checks passed. Live application visual acceptance remains
pending.

Suggested commits are "Show both Common System cards in one tab" (Angular)
and "Record the Common System layout decision" (documentation).

## Single Tax panel in Common (2026-11-22)

The owner approved using the same single-panel layout as System for Tax.

| Concern | Owner and evidence |
|---|---|
| Composition | UI1 and UI13. The Tax panel uses the same two-card arrangement and compact FormSection heading styles as the System panel. |
| Scroll and validation | The shared settings content owns scrolling. The existing Tax section mapping points to the same form controls and the same Save. |

The scoped source comparison confirmed the nine control bindings, labels and
order against the prior template. The bilingual Common topic in
`settings-topics.ts` describes both cards under Tax in the Administration guide.

The new layout test failed on the prior nested tabs. All seven CommonComponent
tests passed after the change. The new test clicks the Tax tab, checks both
visible headings in order and confirms the nine fields share the content pane.
It ran in ChromeHeadless using a temporary TypeScript config limited to the
selected spec and project declarations.

```powershell
$base = 'src/app/modules/Administration/Settings/components/common'
npm run ng -- test --watch=false --browsers=ChromeHeadless "--include=$base/common.component.spec.ts" "--ts-config=$testConfig"
& .\node_modules\.bin\eslint.cmd "$base/common.component.html" "$base/common.component.spec.ts" 'src/app/modules/UserGuide/content/settings-topics.ts'
```

ESLint passed on three files. The Angular development build
(`npm run build -- --configuration=development` with a temporary output path)
and scoped diff checks passed. Live visual acceptance remains pending.

Suggested commits are "Show both Common Tax cards in one tab" (Angular) and
"Record the Common Tax layout decision" (documentation).

## Rental tab grouping review (2026-11-22)

This Tier S source review covers the Rental section of Common settings
(UI06, UI1 and UI13). The template and `common-settings-layout.ts` agree
on 57 unique fields, with seven groups of 8, 4, 8, 2, 18, 12 and 5.
The short grace-period and young-driver groups require separate navigation
from closely related pricing and opening settings. Check-in mileage and
vehicle status after closing sit under contract changes, away from the
inspection and fuel options.

Suggested grouping for owner decision:

| Tab | Cards or field sets |
|---|---|
| Pricing and duration | Rate rules, grace periods, half-day and weekends |
| Opening an agreement | Opening options and a separate driver-eligibility card containing the age and experience thresholds |
| Extension and closing | Extension, upgrade or downgrade, and agreement closing requirements |
| Vehicle movements and inspection | Check-in mileage confirmation and zero-mileage restriction, vehicle status after closing, check card and fuel |

The field catalog's rental pricing and agreement sections support the grouping.
This review compares presentation and field placement. Application source,
build, tests and live visual acceptance were outside the review scope.

### Approved Rental grouping implementation

The Settings layout contract records the owner's approval. The Common
template and its field map now have four groups with 20, 20, 9 and 8 controls.
The source comparison verified all 57 field blocks after normalizing line
endings and indentation and accounting for the two fluid width inputs. The
labels, bindings and IDs match the baseline.

| Concern | Owner and evidence |
|---|---|
| Tabs and cards | UI1 and UI13. The Rental panel reuses SettingsGroupTabs and compact FormSection. The existing inner pane scrolls and retains the mounted draft while moving between groups. |
| Validation and persistence | Common's section map and the group controls match the template. The existing Common form and Save still own validation and submission. |
| In-app guide | The bilingual Common topic in `settings-topics.ts`, linked from `/UserGuide/administration`, describes where to find each group. |
| Pricing rules row | UI1 shared settings grids. The Pricing rules card shows all eight controls in one row from 1200px of group pane width. From 820px, each of the two existing grids gets four columns. Smaller panes use the shared responsive grid. |
| Card headings | Rental uses the same FormSection settings as System and Tax, with a 20px icon container and 5px heading spacing. |
| Grace periods row | The four fields share one row from 700px of group pane width. The hourly number inputs use PrimeNG's fluid input so they fit their tracks. Smaller panes use the shared responsive grid. |
| Half-day ranges | Each slab's From and To fields share a separate two-column row above the weekend fields from a pane width above 520px. The fields stack in their original order on narrower panes. |

All twelve CommonComponent tests passed. The added coverage checks the four
tab keys and field counts, the three moved options, retention of an edit across
tab switches, and selection of Pricing and duration and focus on a required
grace-period input. The row test checks measured placement at 1250px, 860px,
and 510px, including horizontal fit at the widest and narrowest test widths.
The grace-period test checks width and row placement at 720px and 510px. The
half-day test verifies two aligned From/To pairs at 1100px. The group test
checks icon width and title spacing across the four tabs.
During baseline verification, the shared focus helper
opened the correct group for the half-day PrimeNG select. Focus stayed on
the page body because the select exposes a focusable combobox span and the
helper looks for native input controls. The helper is outside the grouping
change. Live visual acceptance remains pending.

```powershell
$base = 'src/app/modules/Administration/Settings/components/common'
npm run ng -- test --watch=false --browsers=ChromeHeadless "--include=$base/common.component.spec.ts" "--ts-config=$testConfig"
& .\node_modules\.bin\eslint.cmd "$base/common.component.html" "$base/common.component.spec.ts" "$base/common-settings-layout.ts" 'src/app/modules/i18n/vocabs/ar.ts' 'src/app/modules/i18n/vocabs/en.ts' 'src/app/modules/UserGuide/content/settings-topics.ts'
```

The temporary test config included the selected spec and project declarations.
ESLint passed on six files. PrimeNG's generated InputNumber metadata and
usage validator accepted the fluid width input. The Angular development build
(`npm run build -- --configuration=development` with a temporary output path)
and scoped diffs passed.

Suggested commits are "Simplify Common Rental settings layout" (Angular) and
"Record the approved Rental settings layout" (documentation).

## Bookings and quotations grouping review (2026-11-22)

This Tier S source review covers the Bookings and quotations section
(UI06, UI1 and UI13). The Common template, its group declarations and
`common-settings-layout.ts` agree on 17 unique controls in three tabs,
with 9 booking controls, 4 tariff and quotation controls, and 4 web controls.

Keep three tabs. The booking tab has the clearest opportunity for improvement:
its single grid mixes booking details and deposits with confirmation and
conversion to an agreement. Use two compact cards in this tab.

| Tab | Recommended presentation |
|---|---|
| Booking | Booking details and deposit: optional vehicle type, manual booking number, deposit without receipt, and flight/contact visibility. Confirmation and conversion: manual confirmation, creating a booking as confirmed, optional vehicle at confirmation, pending-delivery status, and conversion to an agreement when the vehicle is at another branch. |
| Tariff and quotation validity | Make the validity period easy to find and group the three tariff-card choices together beneath it. Keep these four settings in the existing tab. |
| Web booking | Keep rate card and vehicle availability above both integration keys. Keep Generate Key beside the Web Booking API Key, as described in the Administration guide. |

The booking and rental quotation field catalog supports these placements.
They describe presentation and the option labels. Verification was limited
to source comparison. Application source remained untouched, and no builds,
tests or browser checks ran.

### Approved Bookings and quotations implementation

| Concern | Owner and evidence |
|---|---|
| Booking and quotation cards | UI1 and UI13. Common keeps the three group tabs and uses two compact FormSection cards in Booking and two in Tariff and quotation validity. The manual and default confirmation choices appear together. |
| Form and actions | The source comparison matched all 17 field mappings and the 13 regrouped field blocks. The full Web Booking template matched the prior source. The same form owns validation and Save, and the Web Booking action sits beside its key. |
| In-app guide | The bilingual Common topic in `settings-topics.ts` describes the cards and points to Web Booking for the integration settings. |

The CommonComponent suite passed 13 tests in ChromeHeadless, including the
new test for both card pairs and the existing Web Booking action placement
at 860px and 260px. The TypeScript test config selected only the spec and
project declarations. ESLint passed on six files.

```powershell
$base = 'src/app/modules/Administration/Settings/components/common'
npm run ng -- test --watch=false --browsers=ChromeHeadless "--include=$base/common.component.spec.ts" "--ts-config=$testConfig"
& .\node_modules\.bin\eslint.cmd "$base/common.component.html" "$base/common.component.spec.ts" "$base/common-settings-layout.ts" 'src/app/modules/i18n/vocabs/ar.ts' 'src/app/modules/i18n/vocabs/en.ts' 'src/app/modules/UserGuide/content/settings-topics.ts'
```

The Angular development build (`npm run build -- --configuration=development`
with a temporary output path) and scoped diff checks passed. Live visual
acceptance remains pending.

Suggested commits are "Organize Common booking and quotation cards" (Angular)
and "Record the approved booking settings layout" (documentation).

## Remaining Common sections grouping review (2026-11-22)

This source review covers the ten Common sections after System, Tax, Rental,
and Bookings and quotations. The current template renders 311 unique controls
across all fourteen sections. The ten sections reviewed here account for 215
controls and 30 internal tabs. Their control inventories match
`common-settings-layout.ts`, each template's `groupControls`, and the
rendered Angular bindings. UI1 and UI13 own settings cards, tab navigation,
and the bounded pane. The field catalog supports grouping by the task an
administrator is configuring.

| Section | Controls | Current → proposed internal tabs | Recommended organization |
|---|---:|---:|---|
| Lease | 7 | 2 → 0 | Put Lease agreement and Lease invoicing in two cards in the main section. In the invoicing card, pair each individual or company rule with its invoice type. |
| Invoicing | 40 | 6 → 5 | Put Weekly and Monthly invoicing in two cards under Recurring invoicing. In Invoice generation, group when invoices are generated, invoice dates, and invoice content. Retain Merge, Advance tax, and Credit and miscellaneous. |
| Receipts and payments | 40 | 4 → 4 | In Receipts and allocation, group receipt setup and payment methods, allocation rules, and rounding and refunds. In Cards and deposits, group card details and commission, card transfers, and cash deposits. Keep Cheques and Supplier payments and loans as separate tabs. |
| Purchasing and supplier bills | 15 | 2 → 2 | In Purchase orders and goods receipt, distinguish ordering and pricing from receipt and stock issue. In Supplier bills, group preparation and approval separately from fine-bill options. |
| Accounting and closing | 10 | 2 → 0 | Put Vouchers and journals above Fiscal year and period closing as two cards in the main section. |
| Statements and reports | 37 | 4 → 4 | Group Statements by scope and balances versus displayed details. Rename Operational reports to Reports and split its contents into Operations, Revenue and assets, and Tax return cards. Keep Dashboard and Print and export separate. |
| Customers and contacts | 9 | 2 → 0 | Put Customers above Contacts, branches and broker as cards in the main section. |
| Fleet and movements | 24 | 3 → 3 | Retain Vehicle details, Alerts, and Movements. Group maintenance and mileage alerts separately from status and document alerts, and group movement entry separately from movement restrictions. |
| Assets and amortization | 19 | 3 → 3 | Retain Valuation and depreciation, Disposal and loss, and Amortization. Split Disposal and loss into disposal settings and total loss and accidents cards. |
| Workshop, fuel and fines | 14 | 2 → 2 | In Workshop, group movements and purchase orders separately from invoicing and printing. Place the toll and fine download option apart from the four fuel settings in the second tab. |

Prioritize Receipts and payments, Statements and reports, and Invoicing.
They account for 117 controls and contain the largest groups of settings
currently presented together. The smaller Lease, Accounting, and Customers
sections can remove an entire level of navigation. The proposals keep fields
within their existing parent section and use the current control and Save
contracts. Approval is pending. Source comparison was the only verification
executed. The application, builds, tests and live visual acceptance were
outside the scope of this review.

### Approved implementation of the remaining Common sections

The Settings Layout UI contract records the owner's approval of the
ten-section table above. The local Speed analysis guide's settings references
and the dated settings controller support the existing whole-page settings
flow. This change applies the approved presentation to Sigma's current
field catalog and UI06 workspace.

| Concern | Source verification |
|---|---|
| Settings cards and tabs | UI1 and UI13. Common renders 23 internal tabs in the ten affected sections. Lease, Accounting and closing, and Customers and contacts each render two cards in their shared content scroll pane. Invoicing renders both cadence cards in Recurring invoicing. |
| Grid and visible labels | Lease invoice rule and type share a two-column grid above 520 CSS pixels of content width. The shared compact FormSection styling applies to the new cards, and every used group title has Arabic and English text. |
| Field ownership and validation | Angular template AST comparison verified all 311 field blocks, including each control's owning section, input markup, parent field markup and grid type. The merged group maps to the same ordered fields. Common's field validation and Save continue to use the existing form and shared focus helper. |
| In-app guide | The bilingual Common topic in `settings-topics.ts`, under `/UserGuide/administration`, explains the inline sections, the lease field pairs, recurring invoices, and where to find the receipts and reporting options. |

The two added checks failed against the prior layout. All 15 CommonComponent
tests passed in ChromeHeadless after implementation, including the counts and
visibility across the ten sections, the lease invoice pair layout, and the
two recurring invoice cards. The scoped config includes the selected spec and
project declarations. ESLint passed on six files.

```powershell
$base = 'src/app/modules/Administration/Settings/components/common'
npm run ng -- test --watch=false --browsers=ChromeHeadless "--include=$base/common.component.spec.ts" "--ts-config=$testConfig"
& .\node_modules\.bin\eslint.cmd "$base/common.component.html" "$base/common.component.spec.ts" "$base/common-settings-layout.ts" 'src/app/modules/i18n/vocabs/ar.ts' 'src/app/modules/i18n/vocabs/en.ts' 'src/app/modules/UserGuide/content/settings-topics.ts'
```

The Angular development build (`npm run build -- --configuration=development`
with a temporary output path) and scoped diff checks passed. Live visual
acceptance in Common remains pending.

Suggested commits are "Organize remaining Common settings sections" (Angular)
and "Record the approved Common settings grouping" (documentation).

### Weekly invoicing row width

| Concern | Owning block and source conformance |
|---|---|
| Responsive field row | UI1 settings field composition in the UI06 workspace. The Link Accounts details reference uses full-width selects within the workspace. The Common card retains FormSection and the shared fields grid, with two equal tracks above 520 CSS pixels of content width and the shared one-column layout below that width. |
| Choices and guide | The four existing choices occupy the shared options grid. The bilingual Common guide still directs users to the weekly options under Recurring invoicing. |

The row-width test reproduced the empty third column before the fix and
passed at 860 and 510 CSS pixels after it. The scoped CommonComponent run
passed all 16 tests. ESLint passed on the changed template and spec. The
Angular development build passed with a temporary output path. Live visual
acceptance in Common remains pending.

### Reports field widths in Revenue and assets

| Concern | Owning block and source conformance |
|---|---|
| Field widths in Reports | The owner requested a dedicated row for the excluded account codes in Revenue and assets and asked that the two fields above it fill their row. UI1 settings field composition and the UI06 Link Accounts workspace reference retain the shared shell and full-width controls. Common's two-track layout lets the sale thresholds share the full first row above 520 CSS pixels, and the shared grid stacks them at narrower widths. The excluded codes field uses the shared full-row modifier, with the label, help text and validation together. |

The focused layout test reproduced both desktop width issues before each
fix. All 17 CommonComponent tests passed in ChromeHeadless after the layout
changes, including the 860 and 510 CSS pixel cases. ESLint passed for the
changed template and spec. The Angular development build passed. The bilingual
guide still points to Revenue and assets in Reports. Live visual acceptance
remains pending.

### Broker charge choices

| Concern | Evidence and decision |
|---|---|
| Multiple charge selections | The screenshot and Speed Settings analysis (2026-10-28, screen 38) show an option picker. Settings controller C0431 reads and saves the multi-selection and loads the charge-type catalog. Sigma's field accepted free text because it used a token-only AutoComplete without suggestions. |
| Option source and saved values | UI16 enum choices and translated options apply within the UI06 Common settings form. Use Sigma's Charge Settings type catalog (`ChargeTypesEnum`, mirrored by backend `ChargeTypes`) and its Arabic and English labels, rather than treating the reference labels as Sigma definitions. Persist enum member names as strings through the existing array field. The lookup is local enum data. No separate query or cache is needed. |
| Scope | Keep the existing required-field validation and Common settings read/save flow. The setting usage reference and a scoped backend search show persistence without an operational reader. This change covers selecting and saving the setting. Any broker charge calculation or exact mapping of additional Speed-only charge names requires an operational contract. |

The Common component spec reproduced the missing picker and then passed all
18 tests, including opening the dropdown and adding a second charge without
losing the first. All 45 catalog keys have both Arabic and English labels.
PrimeNG MultiSelect usage validation passed. ESLint reported zero errors and
the existing CommonComponent lifecycle-interface warning. The bilingual
Common guide explains how to search, select, remove and save charges.
The Angular development build passed. Live visual and save/reload acceptance
remain pending.

### Mix Weekend With Normal Rental width

| Concern | Owning block and source conformance |
|---|---|
| Single-column option | The owner asked that the checkbox line up with the weekend fields. UI1 owns settings field composition in the UI06 workspace. The card uses the same responsive column tracks for the weekend fields and the separate checkbox row. The shared option styling and checkbox binding apply to the toggle. |

The layout spec reproduced the width mismatch and verified alignment at 1100
CSS pixels and matching widths at 510 CSS pixels. All 18 CommonComponent tests
passed. ESLint passed on the changed template and spec, and the Angular
development build passed. The existing Rental guide still describes where to
find weekend settings. Live visual acceptance remains pending.

### Half-day hour labels

| Concern | Evidence and decision |
|---|---|
| Hour choices and selection | Speed Settings screen 38 and controller C0431 use human-readable morning and afternoon labels with integer hour IDs from 0 through 23. The Common template used the enum member names through the legacy pipe. UI16 owns the choice labels and typed values. The four shared half-day selectors use localized 12-hour labels with minutes and retain their existing numeric hour values. |

The focused test reproduced the raw enum text, then verified all 24 choices,
the selected labels in the four controls, numeric selection and an Arabic
language switch. All 19 CommonComponent tests passed. ESLint reported zero
errors and the existing CommonComponent lifecycle-interface warning. The
Angular development build passed on retry with two workers after the first
esbuild process stopped. The Rental guide still locates the half-day rules.
Live visual acceptance remains pending.

### Half-day start and end order

| Concern | Evidence and decision |
|---|---|
| Available end hours | The owner requested later end choices after selecting a start. Speed Settings screen 38 and controller C0431 confirm integer clock-hour IDs 0–23 and show no date offset or overnight indicator for the setting. Each of the two periods uses a same-day start and a strictly later end. The final hour is selectable as an end only. The periods are independent. |
| Form and write validation | UI16 and UI19 own the dependent options, required messages and invalid-field navigation in the Common form. Retain valid end selections, clear an end made invalid by a user start change and validate received values without silently replacing them. BE8 and the single-row Common service enforce both ranges before the existing upsert. |

The Angular range test verifies the locked end picker before a start, both
filtered lists, clearing an invalid end, and rejecting equal times. The six
scoped Common settings .NET tests passed after using a temporary artifacts
directory because the running API held the usual build output open. The
tests cover rejection of equal, reversed and out-of-day choices before a
write. The bilingual guide describes the dependent choices.

### Fuel and receipt setup row widths

| Concern | Owning block and source conformance |
|---|---|
| Fuel settings | The owner asked that both numeric inputs fill the first row. UI1 owns the settings grid. The two fields share equal space above 520 CSS pixels and stack in the shared narrow layout. |
| Receipt setup and payment methods | The owner asked for a full-width Payment methods selector. Use the shared full-row field modifier and let the MultiSelect fill the allocated width. |
| Selected payment methods | The owner asked to show more selected names. Show up to five removable names, allow them to wrap on narrow layouts, and use the existing count at six or more. The installed MultiSelect chip renderer switches to the count at the configured threshold. |

### Customers and contacts scrollbar

| Concern | Owning block and source conformance |
|---|---|
| Scrollbar visibility | The owner asked to hide the scrollbar in Customers and contacts. UI1 retains the same single scroll viewport. Common opts its viewport into the shared scrollbar paint owner only while Customers and contacts is active. Native forced-colors scrollbar paint and normal viewport scrolling are retained. |

The final Common component run passed all 24 tests. The focused checks
verify the row widths, five displayed payment names that wrap at narrow
widths, the count at six, and an overflowing Customers pane that remains
scrollable with its scrollbar hidden. The Tax pane retains scrollbar paint.
The Angular development build passed with a temporary output path. ESLint
reported zero errors and the existing CommonComponent lifecycle-interface
warning. Live visual acceptance remains pending.
