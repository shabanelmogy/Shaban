---
name: sigma-screen-refactor
description: Review, create, fix, or refactor Sigma Angular screens and their directly related .NET APIs using the current canonical books, shared owners, and frozen feature contracts. Use for Sigma screen work; unrelated application or artifact tasks use their own skills.
---

# Sigma screen review and implementation

Start with [AGENTS.md](../../../AGENTS.md) and the [core](../../SIGMA_WORKFLOW_RULES.md).
Core §2 owns modes and stop points. Paths below use the [documentation root](../../../../README.md).

## 1. Select the route

Choose the [tier](../../../../master/01-governance-and-review-principles.md#proportional-process),
check the active state and contracts (core §3), then select by impact.

| Requested scope | Start here | Follow when affected |
|---|---|---|
| Translation or label only | [UI23](../../../../ui/23-translations.md) and the actual key and consumers | UI25/27 for direction or accessible text. Check server messages only if the contract supplies them. |
| One field or button | Its shared owner and affected rule in §3 | Trace bindings, validation, permission or payload changes to their writers and readers. |
| Period filter | UI17 [range topic](../../../../ui/17/03-date-ranges.md) and UI4 or UI20 | Trace both endpoints, reset and query mapping. Use BE9 or BE17 where filtering is affected. |
| Save defect | [Write contract](../../../../master/04-required-decisions-artifacts-and-contract-invariants.md#detail-and-write-contract), UI13/14 or BE3/5/8 at the failing boundary | Follow DTO, mapping, transaction and dependent state or totals. |
| Whole UI screen | [Catalog](../../../../ui/screens/00-catalog.md), selected shape and common gates | For reports use shape 07 even with transport paging. Trace the consumed contract. |
| API or backend | [Five patterns](../../../../backend/00-preamble.md#the-five-patterns), selected BE13–17 pattern | Follow direct consumers if the contract changes or evidence is missing. |
| Cross-layer or shared workflow | Both affected routes and Master4 dependencies | Freeze shared contracts before dependent work. Check state transitions and downstream readers. |

Use the catalog's [topic conditions](../../../../ui/screens/00-catalog.md#topic-files-when-to-open)
and §3 as lookups. Select the approved reference for the shape. Follow
Master2 for affected functional evidence. Check drift before packet use.

## 2. Evidence gates (tier M/L; tier S only where the element is touched)

- [ ] **Reference** — Speed guide/explanation, then dated Speed code cycle, then
  pinned Odoo only for remaining gaps. Map each field/group/filter/action/default order/
  state/validation/link/charge/output to Sigma source, contract and guide as matched/
  partial/missing/blocked/excluded. Frontend evidence never proves server,
  accounting or permission rules. (Master2/4/7)
- [ ] **Loading** — UI22 gate and Master5. Verify real route import, request
  visibility, ownership and query-only navigation.
- [ ] **Cache** — UI2 read classification and lifecycle at the actual source.
- [ ] **Screen operation performance** — apply Master5 topic `05/02` for
  View, Create, Edit and Delete and record the evidence in the current review.
- [ ] **Shared owners** — reuse/extend Sigma's PrimeNG-based owners; extract
  genuinely shared behavior; no competing wrappers. (Master5)
- [ ] **Overrides and forwarding methods** — apply Master5 topic `05/03` §Review of overrides and forwarding methods.
- [ ] **Numbers** — quantities/fractional hours/meters → shared quantity policy;
  counts/identities integer; money → financial policy. (BE18; UI14/19)
- [ ] **Screen dependencies and workflow** — Master4 §Screen dependencies and workflow (D4-28).
- [ ] **Data** — experimental data: correct clean-start model, no compatibility
  paths for old rows (Master1). Record the plan and evidence per in-scope screen
  (Master5 §Screen data readiness and cleanup).
- [ ] **Verify** — scoped build, affected specs and changed-file lint during
  authorized implementation; report each separately. (Master5/7)

## 3. Read only the applicable owners

Read named sections in the block or its topic folder (core §3). Within a
row open only the owners for the affected concerns.

| Concern in scope | Blocks · key shared owners |
|---|---|
| Route, shell, layout, width/scroll, sidebar/drawer navigation | UI1 §Global viewport and vertical-scroll ownership, §Authenticated-shell sidebar disclosure; UI3/27/28/29; Master5 · PermissionTree, LayoutComponent |
| Services, envelopes, lookups and cache | UI2/16/28; BE3/5/6/8/10 · ReferenceLookupBindings |
| List, filters, grid menus, action eligibility, complete export | UI4/5/6/7/8/10; BE7/9 · DataTable |
| Dialogs, routed/step/tab editors, draft exit, child completion | UI13 §Shared accessible tabs, §Routed document editor baseline, §Closing a dirty tabbed modal; UI10/11/12/15/28 · EditorDialog, EditorTabs, TabSearch |
| Mock data generation | UI13 §Shared mock-data form assistance · MockDataFieldDirective, mockDataIgnore |
| Editable collections, source-line pickers, document children | UI14; UI13 §Shared source-document line picker; UI18; BE8/14/15/18 · EditableRows |
| Dates, uploads, private files, typed validation, numeric previews | UI14/17/18/19/27; BE2/3/8/15/18 · FileField, FileLink, calendarDaysBetween, toMonthPickerDate |
| Money, currency, VAT allocation, settlement, exact lexemes | UI19; BE3/15 · FinancialNumberPolicy, DocumentCurrencyComponent, TrimIncomingStrings |
| Exact monetary list/journal reads and aggregates | UI5/6/19; BE9 |
| Reports, summaries, footer rows, printing, tab/side-list titles, report context changes | UI20 §Filter bar, §Search: validate, then run, §Tabbed report sections, §Shared summary/KPI cards, §Totals footer, §Export; UI6/8/21/22/28/29; BE2/7/17 · AccountReportConfig, ReportPrintSession, DataTable.footerRows, `.sigma-print-only`, `.sigma-report-filter-context`, noReportOptions, VehicleStatusQueries.Latest |
| Inline report/filter feedback | UI22 · StateMessage.compact |
| Branch-scoped report reads and company-wide exclusions | BE9 · AgreementReturnReportQueries.LatestIdsAsync |
| Domain actions, approval workflow, journals, linked documents | Master4 §Three-layer workflow and state-machine model; UI7/9/13/22/26/28; BE8/11/12/14/15/18 · injectApprovalStatusAction, DocumentApprovalCycle, LeaseAgreementLifecycle |
| Authorization, current-session access, write invariants | UI7/21/26/28; BE6/8/9; Master4/5/7 · PermissionPrerequisites, CapabilityPermissions |
| Permission changes while editors/overlays are mounted | UI13 §Access changes while a body-appended editor is open; UI26/28 · EditorDialog access requirement |
| Concurrent writers, conditional grants, shared catalogs | BE8; Master4/5 · TransactionWriteLock |
| Entity/EF/DTO/mapping/service/controller, transactions, MVC routes, upload paths | BE1–6/8/13–18; Master4/5 · PrivateUploadPath, IReleasesLinksOnRemove |
| Loading, authentication, session and independent write lifetime | UI22 §Mandatory loading conformance gate, §One visible indicator, §Sign-in progress, §Sign-out transition; UI1/2/13/26/28/29 |
| Document journal dialog | UI13 §Shared document-journal read dialog; UI22/26/27/28 · DocumentJournal |
| Presentation, translations, RTL/themes, icons, keyboard/focus | Master5; UI3/4/6/13/14/19/23/24/25/27 · focusField |
| Settings screens | BE16; UI1/13 · `references/settings/README.md` |
| Settings inputs and outputs, approvals and access for every reviewed screen | Master4 §Screen dependencies and workflow (D4-28) · `references/settings/README.md` |
| Migrations for authorized implementation | Master1/7 · companion `workflow/implementation-rules.md` |

## 4. Reconcile and hand off

Apply Master7 and [the report guide](../../workflow/artifacts-and-report.md#final-report).
Reconcile the same checks with final evidence, including the bilingual
guide for authorized screen work. Preserve core §2 write boundaries.

## 5. Maintain this router

Follow Master8 and core §9. Keep new lessons in the owning block and add
only the necessary routing keyword here.
