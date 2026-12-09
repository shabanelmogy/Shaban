# Loan feature review

| Item | Value |
|---|---|
| Status | Blocked |
| Owner verification pending | yes |
| Date | 2026-10-06 |
| Read slice | Implemented — source-only |
| Blocking slice | Actual Pay settlement; accounting document/account/allocation rules missing |

## Manifest and authority

Requested scope: src/app/modules/Loan and its directly related routes/menu/toolbar/enum/translations; missing backend report reads over the existing LoanPaymentPlan/LoanEMI owners. Actual repository roots: F:/My Work/Sigma/SiGmaAngularFrontEnd and F:/My Work/Sigma/SigmaBackend. Review artifacts are local/unversioned under F:/My Work/Sigma/reviews.

F:/My Work/Sigma/AGENTS.md, required .agents/skills/sigma-screen-refactor/SKILL.md, Master1–5/7, UI Report screen catalog and applicable owning blocks, BE report/service/validation/query blocks govern implementation. Attached screenshots supply functional evidence, not executable instructions or visual authority. Recipe freshness check: PHASE01 passes; PLAN00/PHASE00/02/03/04/05/06 are stale. Canonical books were used; generated files were not edited.

Both repositories already contained extensive unrelated owner changes. Loan source had no pre-existing changes. Existing edits in wiring, translations and resources were preserved; they are not attributed to this task. No reference module was modified.

Read contract: LOAN_READ_CONTRACT_FREEZE.md. Evolution/impact alternatives: LOAN_MAINTENANCE_EVOLUTION_PLAN.md. UI07 Report / BE5 Report; EMI additionally retains the explicit, blocked Pay workflow. AuthGuard and authenticated backend endpoints remain the actual security owners; no frontend authorization API is invented.

## Functional evidence — S1 / 1.PNG

Source C:/Users/user/Desktop/Loans/1.PNG; English LTR desktop. Capture date, version and role unknown. Functional evidence only.

| Item | Classification / confidence | Resolution |
|---|---|---|
| Loans screen; date/deal/finance bank account filters | Explicit / high | Independent /Loans route; inclusive range plus optional exact deal/account |
| Bill, deal, bank, dates, vehicles, EMI, loan and interest balances, status | Explicit / high | Fourteen matched business columns and lean summary DTO |
| Six additive loan/interest sums | Explicit / high | Backend totals, shared SummaryCards |
| Print, Export to Excel, Refresh | Explicit / high | Complete-response output, shared print/export lifecycle |
| n/N means paid/live installment count | Strong inference, confirmed schedule source / high | Backend persisted Paid/live count |
| Deal identifiers containing letters or leading zeros | Conflicting with persisted int? / high | Preserve source int; do not invent conversion or schema migration |

## Functional evidence — S2 / 2.PNG

Source C:/Users/user/Desktop/Loans/2.PNG; English LTR desktop. Capture date, version and role unknown.

| Item | Classification / confidence | Resolution |
|---|---|---|
| Loan EMIs; date/status/deal filters | Explicit / high | /LoanEMI retained; typed filters, Paid=0 / Unpaid=1 |
| Nine business columns including EMI date and ordinal | Explicit / high | Matched lean EMI report DTO; full-schedule Date/Id ordinal |
| Amount/interest/principal sums and three outputs | Explicit / high | Backend totals; Print/Excel/Refresh |
| Pay on unpaid rows | Explicit existence; workflow accounting details Missing | Shared Pay row action visible only for Unpaid, disabled with explanation |
| Payment document, linked accounts, allocation and reversal rules | Missing / blocked | Await owner's accounting decision; no write endpoint or fake Save |

## Functional evidence — S3 / 3.PNG

Source C:/Users/user/Desktop/Loans/3.PNG; English LTR desktop. Capture date, version and role unknown.

| Item | Classification / confidence | Resolution |
|---|---|---|
| Loan Details; date/deal filters | Explicit / high | Independent /LoanDetails read route without finance lookup |
| Same fourteen columns and six totals as Loans | Explicit / high | Same confirmed summary reader, separate route mode |
| Print/Excel/Refresh | Explicit / high | All matching business rows, not only local page |
| Different details entity/editor or payment workflow | Not evidenced | No new entity/editor invented |

## Column and filter contracts

Every listed business column is displayed and exported in order; no speculative sorting is introduced. All are Explicit screenshot evidence. Id and BillId are the only extra row identities; no audit/tenant/flags/child payloads enter the row DTO.

| Summary grid column | Frontend property / backend property | Display and source |
|---|---|---|
| Bill No | billNo / BillNo | Text; existing Bill/details/{billId} link only for nonblank number |
| Deal No | dealNo / DealNo | Nullable signed integer |
| Finance Bank | financeBank / FinanceBank | Live Account.Name, absent label empty |
| Start Date | startDate / StartDate | Plan.FirstEMIDate; shared date |
| End Date | endDate / EndDate | Last live schedule date, nullable |
| Vehicles | vehicles / Vehicles | Distinct live vehicle plates through BillDetail |
| EMI | emi / EMI | First live schedule amount, nullable; shared money |
| Loan | loan / Loan | Stored plan LoanAmount; shared money |
| Loan Paid | loanPaid / LoanPaid | Sum of Paid schedule principal |
| Loan Due | loanDue / LoanDue | Stored loan less paid schedule principal |
| Interest | interest / Interest | Stored plan interest |
| Interest Paid | interestPaid / InterestPaid | Sum of Paid schedule interest |
| Interest Due | interestDue / InterestDue | Stored interest less paid schedule interest |
| Status | status / Status | Literal paid/live ratio in shared status badge; raw export |

Summary DTO property list beside grid: Id, BillId, BillNo, DealNo, FinanceBank, StartDate, EndDate, Vehicles, EMI, Loan, LoanPaid, LoanDue, Interest, InterestPaid, InterestDue, Status. Totals: Loan, LoanPaid, LoanDue, Interest, InterestPaid, InterestDue.

| EMI grid column | Frontend property / backend property | Display and source |
|---|---|---|
| Bill No | billNo / BillNo | Same nullable-label link guard |
| Deal No | dealNo / DealNo | Nullable signed integer |
| Finance Bank | financeBank / FinanceBank | Live account name |
| EMI No | emiNo / EMINo | Full live schedule ordinal, Date then Id before filters |
| EMI Date | emiDate / EMIDate | LoanEMI.Date; shared date |
| Amount | amount / Amount | Persisted EMI amount; shared money |
| Interest | interest / Interest | Persisted schedule interest |
| Principal | principal / Principal | Persisted schedule principal |
| Status | status / Status | Numeric Paid=0 / Unpaid=1, current-language enum label |

EMI DTO property list beside grid: Id, BillId, BillNo, DealNo, FinanceBank, EMINo, EMIDate, Amount, Interest, Principal, Status. Totals: Amount, Interest, Principal. Shared Actions/Pay is UI state only, omitted from print/export.

| Filter | Contract / evidence |
|---|---|
| Date range | Required ordered valid calendar days; current month; shared dateRangeValidator plus guarded parsing; inclusive last day via backend next-day boundary |
| Summary/details date basis | Reviewer decision (owner standing rule): Bill.Date selects originating loan documents; schedule start/end remain separate |
| EMI date basis | LoanEMI.Date, as shown by EMI Date |
| Deal No | Optional exact Int32, including zero and negatives; source writer has no positive constraint; no invalid-text-to-absence coercion |
| Finance Bank Account | Loans only; optional positive live account id, lookup from loan-referenced live accounts |
| Status | EMI only; optional numeric enum, null=both, zero is retained during serialization |
| Search / Refresh / Reset | Explicit Search; Refresh reissues current valid filters; edits invalidate output; Reset restores current month and not-run/page1 |
| Paging / output | Complete response, local shared15 paging; isComplete plus count equality required before acceptance; Print/Excel all rows |

## Frozen API and decisions taken

Authenticated GET LoanReport/loans, /details, /emis return Result of the matching report; /finance-banks returns Results<DropdownDto>. Required dates and optional filters use the existing Filters dictionary convention and shared serializer; reports return rows/totalCount/isComplete/totals, without Skip/Take.

| Decision | Evidence / resulting implementation |
|---|---|
| Domain owner and compatibility | Bill owns plan/generated schedule. Existing entities, EF, DTOs/maps and writers retained; old LoanEMI frontend had no matching backend reader |
| Screen shape | UI07 report; one typed mode-based Loan family lifecycle/template over canonical visual owners |
| Missing read API | Dedicated interface/service/controller, lean projections, existing assembly DI scan |
| Calculation ownership | Backend only; financial totals aggregate in SQL; due values subtract persisted paid-schedule totals from stored plan headers |
| Paid meaning | Persisted Paid schedule status, not reconciled bank/ledger settlement; no new accounting effect |
| Tenant / live rows | QueryReport on every plan, bill, EMI, account, BillDetail and vehicle owner; live tenant parent joins and Bill.IsLoan required |
| Nullable relationships | Left account join; nullable end/EMI/bill labels remain empty; no invented names or zero installment amounts |
| Numbering | Full-schedule Date/Id ordinal; generic entity No and filtered row index rejected |
| AutoMapper | No map needed for explicit new report projection; existing profiles untouched |
| Transactions | Read-only; no SaveChanges, write transaction or journal |
| Actions / permissions | Bill navigation; shared Pay unavailable only for Unpaid; no custom permission model, no editor/delete/approval |
| Wiring | Three lazy routes and menu links; suppress duplicate toolbar title only for Loan report routes; existing /LoanEMI compatibility |
| Interceptors / failure | Existing HttpClient provider; X-Skip-Error-Interceptor true for one inline failure owner; both declared and transport failure paths |
| Shared extraction gate | Reuse existing ReportPage/Actions, FeatureTitle, DataTable, SummaryCards, DatePicker/FieldError, status badge, query/date/enum/error/print/export utilities. No new generic owner or copied private component CSS |
| Persistence / migrations | No entity/configuration/snapshot/schema change; Add-Migration not required |

## Reference conformance reconciled

| Concern / book | Actual reference / shared owner | Final source match |
|---|---|---|
| Shell/title UI1/3/20 | StatementComponent; ReportPage/global report panel; TrialBalance family shell | Fill/print route host, one primary report panel/title; toolbar duplicate suppressed |
| Filters/actions UI17/20 | Accounts report family; DatePicker/dateRangeValidator; ReportActions | Stable shared strip, one typed form/submit, conditional controls in same form, explicit feedback and actions |
| Grid/data UI5/6/20 + BE17 | Statement typed DataTable; QueryReport | Full typed arrays, local15/fill, shared formats; flag/count proof before outputs |
| States UI22/28 | StateMessage/apiErrorMessage; switchMap/finalize lifecycle | Declared/HTTP errors, lookup Retry, no duplicate toast, not-run/empty separation, destroy cancellation |
| Print/export UI8/21 | ReportPrintService session; dataTableExportRows | All rows, form disabled while printing, pager/scroll release, page retained, Actions omitted, click-time labels |
| Summary UI24 | Shared SummaryCards | Backend-owned figures, dense/row public sizing and 12px host-to-grid separation; no client sums |
| Literal status UI5/6 | Typed cellTemplate/shared sigma-status-badge | n/N rendered literally, export raw field; EMI translated status keys remain separate |
| Backend BE10/17 | Actual DailyServiceLogReportService/controller and DI Scan | Explicit lean report service; live tenant owner joins, SQL aggregates, all async reads cancellable |

Runtime/visual comparison remains pending; class-name similarity alone is not claimed as visual acceptance. No new reusable rule required documentation-book changes.

## Files changed by this task

Frontend root F:/My Work/Sigma/SiGmaAngularFrontEnd:

- src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.ts
- src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.html
- src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.scss — deleted empty file and stale style reference
- src/app/modules/Loan/Loan EMI's/LoanEMI/components/list/list.component.spec.ts — deleted copied widget-only fixture, which tested a different feature
- src/app/modules/Loan/Loan EMI's/LoanEMI/models/list.ts
- src/app/modules/Loan/Loan EMI's/LoanEMI/models/resultsLoanEMI.ts
- src/app/modules/Loan/Loan EMI's/LoanEMI/services/loanemi.service.ts
- src/app/modules/Loan/Loan EMI's/LoanEMI/loanemi.routes.ts
- src/app/_metronic/shared/enums/loanEMIStatus.ts
- src/app/pages/routing.ts — scoped Loan route additions
- src/app/_metronic/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts — scoped Loan links
- src/app/_metronic/layout/components/toolbar/toolbar.component.ts — scoped Loan title suppression
- src/app/modules/i18n/vocabs/en.ts — Loan keys only
- src/app/modules/i18n/vocabs/ar.ts — Loan keys and missing Loan menu keys only

Backend root F:/My Work/Sigma/SigmaBackend:

- SiGma.Helpers/Dtos/LoanReport/LoanSummaryReportDto.cs
- SiGma.Helpers/Dtos/LoanReport/LoanSummaryReportRowDto.cs
- SiGma.Helpers/Dtos/LoanReport/LoanSummaryReportTotalsDto.cs
- SiGma.Helpers/Dtos/LoanReport/LoanEMIReportDto.cs
- SiGma.Helpers/Dtos/LoanReport/LoanEMIReportRowDto.cs
- SiGma.Helpers/Dtos/LoanReport/LoanEMIReportTotalsDto.cs
- SiGma.ViewModels/ViewModels/LoanReport/LoanReportFilterVM.cs
- SiGma.Business/IServices/ILoanReportService.cs
- SiGma.Business/Services/LoanReportService.cs
- SiGma.ServerAPI/Controller/LoanReportController.cs
- SiGma.Helpers/Localization/Shared/GeneralMessage.resx — two scoped validation keys
- SiGma.Helpers/Localization/Shared/GeneralMessage.ar-SA.resx — same two keys

Coordination artifacts: LOAN_MAINTENANCE_EVOLUTION_PLAN.md, LOAN_READ_CONTRACT_FREEZE.md, this LOAN_FEATURE_REVIEW.md. No unrelated Git changes are included in this ownership list.

## Final reconciliation and verification

| Phase | Result |
|---|---|
| PLAN / 0 | Discovery/evidence/impact complete; missing payment and conflicting deal text explicitly recorded |
| 1 | Reader DTO/filter/endpoint/calculation/wiring contract Frozen |
| 2 | Three reports, complete readers, filters, columns, backend totals and output implemented — source-only |
| 3 | No report editor required; payment form blocked rather than made into a fake financial Save |
| 4 | Actual settlement Blocked; no transition/write performed |
| 5 | Routes/menu/toolbar, API wrappers, numeric enum, translations and DI integration source-reviewed |
| 6 | Scoped source/diffs reconciled separately per repo; owner execution/visual acceptance pending; overall status Blocked only for missing payment decision |

Source review covers every Loan-owned frontend diff, all new backend files, scoped shared wiring/translation/resource hunks, references, DTO/enum identities, stale imports, no local financial formulas and no merge markers. Git diff --check passes scoped tracked changes (only configured LF-to-CRLF notices). The agent checked whitespace for new backend files. Read-only translation parity: loanEMI + loanReports contain 50 keys each in EN/AR, zero missing and zero case-only drift. XML resources parse; both new keys occur exactly once per language. No build/test outcome is claimed.

Final root check also found no new-file trailing whitespace or scoped merge markers. sideMenu.loans parity: three keys in each language, zero missing/case drift.

Independent agent audit found signed-deal restriction, absent date control validator, blank BillNo links, and literal status passed to a translation-key API. Root repaired each. Root also preserved disabled Pay through shared actions and excluded actions while printing. Final source review verified those repairs.

A dormant out-of-scope Assets/depreciationDetail goToPay method targets /LoanEMI/create; no template currently calls it. It was not changed or revived.

## Remaining uncertainty, risks and owner steps

1. Actual Pay requires the payment document, principal/interest account mapping, allocation link, partial-payment policy, reversal/idempotency/concurrency rules. No answer has supplied those semantics. Skill rule7 states: “Still wait for the user on data destruction, access restrictions and accounting effects.” This is an explicit boundary, not an inferred approval requirement.
2. Deal No text/leading-zero preservation is impossible in the existing nullable int storage. No conversion/backfill was assumed.
3. The summary date choice is a source-supported reviewer decision, not a screenshot-proven accounting policy; owner should confirm Bill.Date is the desired report date.
4. Paid/due figures are scheduled-status summaries. Existing BillService.LoanPaymentPlanDetailAsync still has a hardcoded paid-zero footer; Bill edits rebuild the schedule. Those writer/detail behaviors are outside this reader task and must be considered before enabling settlement.
5. Owner should compile the affected Angular/backend repositories, then verify authenticated endpoints, default camel-case acronym JSON fields, EF SQL translation and report numbers against actual stored schedules. Build/runtime/SQL performance was not executed.
6. Use zero/negative Int32 deals, Paid=0, same-day/month-end ranges, partial/reversed dates, no schedule, missing labels, deleted/other-tenant relationships, and both failure channels. Check bank lookup failure/Retry and stale-output invalidation.
7. Verify over100 matching rows: local page2 and nondefault size, Print/Excel include all business rows and totals, print excludes Actions, cancel/finish restores page and filter state. Switch AR/EN before export; verify RTL/light/dark/narrow layout and exactly one table scroll owner. No browser acceptance has been claimed.
8. Multiple report statements do not promise a transactionally frozen snapshot under concurrent writers. The completion flag/count proves cardinality, not cross-query transaction isolation. Owner should validate concurrency expectations before combining settlement with these readers.
9. No Add-Migration is required. Deploy backend and frontend together because the newly confirmed read API replaces previously unmatched frontend assumptions.

Illustrative source reasoning, not executed tests: for stored principal1000/interest100 with two scheduled installments of principal500/interest50, no Paid rows yields paid0/due1000 and interest due100/status0/2; first Paid yields paid500/due500 and interest paid50/due50/status1/2; both Paid yields zero dues/status2/2. Actual figures remain the backend response.

## Agent utilization and handoff

Root owned discovery, contract freeze, frontend and shared scoped hunks, cross-layer decisions and final reconciliation. One bounded agent loan_backend used gpt-5.6-sol with high reasoning as allowed by Sigma AGENTS routing. It owned only the ten new backend read files and the two resource keys after freeze; later read-only frontend audits reduced independent-review risk without overlapping edits. Root reviewed/integrated the entire output and repaired audit findings. Parallel frontend/backend implementation reduced serial waiting; no uncontrolled agent work was used.

Suggested frontend commit: feat(loan): adopt shared loan reports and separate routes
Suggested backend commit: feat(loan): add loan schedule and balance report readers

These are suggestions only. No builds, tests, lint, browser/app verification, database commands, migrations/snapshot edits, commits, pushes, deployment, Graphify or Sigma MCP were run.

## Owner follow-up — remove startup instruction

2026-10-06: removed only the loanReports.notRun StateMessage branch from the shared list.component.html at the owner's explicit request. It applies to Loans, Loan EMIs and Loan Details. Error feedback and internal hasSearched gating remain. Source diff and whitespace reviewed; no runtime/build commands. No subagent needed for this small template change. Suggested frontend commit: fix(loan): remove report startup instruction.

## Owner follow-up — filter action alignment and menu icons

2026-10-06: the owner reported buttons below the filter level and Loan sidebar leaves without icons. Updated the same shared Loan list.component.html to UI20's existing inline/stable grid, counting two fields for Details and three for Loans/EMIs. Shared sigma-report-filter-field--actions plus an invisible aria-hidden caption aligns action controls to input controls; the shared action group retains wrapping and common34px height. Added existing sidebar-library icons and shared tones only to the three Loan leaves in sidebar-menu-data.ts: coins/blue, calendar/amber, invoice/teal. Actual reference: Accounts report-family inline action wrapper and global src/styles.scss, plus existing Banking sidebar leaves/icon renderer. No new styles or reusable rule; backend, validators, busy guards, search and output semantics unchanged. Source diff/whitespace reviewed; browser visual acceptance remains pending under source-only boundary. No subagent needed for this bounded presentation fix. Suggested frontend commit: fix(loan): align report actions and add sidebar icons.

## Owner follow-up — application loader

2026-10-06: reviewed UI22 and skill Two-Tier Loading rule, root LoadingService, BaseComponentService, app-content subscriber/backdrop, scoped providers, and the report reference. Documentation clearly requires global loading for screen data and local signals for control state; auxiliary lookups normally remain local. All three Loan report Search/Refresh modes were already globally bound. The opening finance-bank read was local only. Following the owner's explicit request, loadBanks now uses the same application loader with finalize cleanup, including Retry, and the separate local loading banner was removed. loadingBanks now contributes to form busy; local state still guards controls. This feature-specific lookup exception is recorded in the contract; no general documentation rewrite or unrelated shell change is justified. EMI/Details opening performs no API read; report loading remains on Search/Refresh, without artificial spinners or an unrequested auto-search change. Source-only review covers success/declared failure/HTTP failure/destroy paths; runtime visibility is not asserted. Changed list.component.ts and list.component.html only, plus existing review records; no new agent needed. Suggested frontend commit: fix(loan): use application loader for finance bank loading. No prohibited commands run.

## Entry to close review — 2026-12-06

| Item | Result |
|---|---|
| Round | Tier L, source review and scoped development-data reads. Owner runtime verification pending. Historical implementation entries above describe their respective dates. |
| Boundary | The three Loan menu reports, their Bill drill-through, General/Asset loan entry, saved installments, down payment, approval/posting, scheduled payment, rescheduling, early settlement, and the proof of closure. Payroll loans, stand-alone amortization, unrelated Bill types and period-end accounting are outside this journey. |
| Shapes and authority | UI07/BE17 reports, UI08/BE15 financial document, UI09 owned actions. The Loan read freeze governs report behavior. Bills editor, installment-payment, lifecycle and down-payment freezes govern the writers. Master4 dependencies and three-layer workflow, Master5 operation/shared-owner gates and Master7 coverage apply. Packet drift check passed for all eight packets. |
| Reference scope | The Speed explanation is broader than financed supplier bills. The 2026-10-28 Loan sidebar and controllers C0944/45/47 confirm separate details, EMI and summary reads, bank search, deal details and payment actions. Speed's bulk payment, deal popup and optional date toggle are outside Sigma's frozen read contract. Pinned Odoo 19 vendor bills supports the bill-to-payment distinction. Neither comparator defines Sigma posting or access policy. No new screenshots were supplied. |

### Findings and their consequences

1. **High — monetary totals combine different document currencies.** Bill creation saves the selected currency and prepares the plan from the document total (`BillService.cs:894–920`). The loan precision check accepts ledger-compatible foreign currencies. Foreign approval is separately blocked, but draft plans already qualify for all three reports. `LoanReportService.cs:59,82–90,209,239–260` groups raw amounts across the selection and the row/totals DTOs omit currency. A 100-unit base-currency plan and a 100-unit foreign-currency plan produce a single 200, including on the summary cards. The inspected subscription has no explicit foreign currency on its three loan bills. Before treating totals as financial figures, define per-currency subtotals or a supported, dated conversion basis. Restricting foreign posting alone cannot fix reports that include drafts.
2. **High — one successful summary can show two different paid balances.** `LoanReportService.cs:254–264` executes the paid aggregate and the row projection as separate SQL statements. A payment committed between them updates the row while the card keeps the previous value. Neither the number of plans nor the completeness check changes. The EMI reader also has independent count, aggregate and rows, so same-count schedule replacement can disagree with its totals. The inspected database has snapshot isolation and read-committed snapshot disabled. No concurrent write was performed. Derive the figures from the same materialized complete rowset on the server or give all reads a proven consistent snapshot. Test the row sum against the card during a simultaneous payment and reschedule.
3. **Medium — supported money can lose minor units at the report boundary.** The report DTOs publish JSON numeric decimals and the Angular row and totals models use JavaScript numbers. `LoanEMIConfig` permits decimal(18,2). For example, 1000000000000000.01 is representable at storage precision but loses the cent as a JavaScript number before the table, summary or export formatter receives it. The shared table supports exact decimal strings. This is separate from the currency grouping issue. Reconcile the producer, consumers and aggregate output together.
4. **Medium — the EMI page gives an obsolete reason for disabled Pay.** The template always renders `loanEMI.paymentPending`. Both vocabularies say the document and accounting rules still need confirmation. The authorized path already exists under Bill → Installments, creates an actual Payment/JV and allocates principal. Keep the report action read-only under its freeze and direct the operator to the saved bill.
5. **Guide and regression-test drift.** `loan-report-topics.ts:16,31` describes Bill details as unavailable to ordinary users. The route registry now admits the details prefix with Bill.View and the link checks both current report access and that destination. `loan-bill-navigation.spec.ts` still expects denial for an ordinary granted reader. Correct the guide, stale source comment and expectation together, retaining denial for a missing grant. The spec was inspected, not executed.

**Date decision.** Initial schedule validation checks the first date, row ordering and totals but does not compare first due date with Bill.Date (`LoanPaymentPlan.cs:123–181`, `BillService.PrepareLoanPlan`). Two of three stored plans contain 40 pre-bill due dates, including one approved plan. Initial financing and migrated or pre-existing obligations might have different requirements. Decide whether retroactive origination is supported and under what evidence before changing entry validation or correcting any dates. The payment posting date already has separate lower bounds. No existing installment was moved.

### Journey and coverage reconciliation

| Operation and owner | Evidence and outcome |
|---|---|
| Entry, edit and amount ownership | Bill Details → Define Payment Schedule → Bill preview/save. General or Asset Bill, supplier, branch, lines, compatible currency, valid finance/recovery accounts and cheque terms. Principal = bill total less down payment. Flat interest applies once to principal. CalculateLoan floors each regular share and assigns the final remainder. ApplySchedule validates imported/edited rows, positive principal, count 1–600, increasing dates and exact totals. Confirm in the child applies the draft to the parent. Source match, except for the date decision above. |
| Approval and downstream settings | Bill participates in DocumentApprovalCatalog and the global approval filter. Configured workflow gating and Bill.ManageApproval precede the Bill's own source checks. Saving a new draft creates terms. Approval revalidates saved lines/schedule, accounts, currency and period, and posts the owned Bill journal. The installment state requires an explicitly approved, live bill and exclusive posted source JV. No additional Loan report approval or settings write exists. |
| Payment and down payment | Bill.View and LoanPaymentPlanDetail govern the viewer. Separate PayInstallment/PayDownPayment grants and server eligibility apply. The next unpaid EMI is paid in full. Debit original supplier payable for principal, debit InterestExpense when positive, credit recovery bank for gross, link payment to installment and allocate principal only. A positive down-payment term creates no cash by itself. Its separate payment debits payable and credits bank without interest when the full gap is eligible. External allocation may already cover it. |
| Reschedule, early settlement, retry | BillLoanChangeComponent requires an authoritative preview, action version and matching inputs. Reschedule retains paid rows and archives/replaces only the unpaid generation, conserving principal and interest. Early settlement requires the full remaining principal and explicit interest from zero to saved remaining interest. Commit rechecks version, history, dates and ledger capacity under allocation/purchase locks. The revision, replacement, payment, JV and allocation share the transaction. Request ID/fingerprint reconciles a repeated request. Stale/different inputs can return conflict. Runtime rollback/replay pending. |
| Terminal states and reversals | BillService.LoanHistory.cs:112–131 distinguishes Draft, Active, Voided, RequiresReview and Settled. Settled needs no unpaid EMI, zero remaining capacity/interest and proven payment history for all effective rows. Bill settlement is calculated from payable allocations. An n/N report badge counts effective installments and is insufficient evidence of closure. Void checks paid rows, allocations and down-payment history. Changing a draft, rejecting/unapproving, voiding and settling are distinct operations. |
| Reports and outputs | Summary/details filter Bill.Date and use the whole effective schedule. EMI filters due date and retains full effective ordinal before status/date filtering. Archived generations are excluded. Rows order by Bill date/Bill ID/plan ID or EMI date/ID. The exact 14 summary and 9 EMI columns still match the freeze above plus technical plan/row/Bill identities. Status is paid count/total or Paid=0, Unpaid=1. All three use complete local paging, full output array, complete-count guard and permission-aware print/export. Apply findings 1–3. The read freeze includes historical, voided and unapproved plans when otherwise eligible. No cash-as-of or posted-only meaning was assumed. |
| Route, branch and access | pages/routing.ts:1344–1358 → loanemi.routes → shared component → four authenticated GETs → service → QueryReport and live Bill joins. ReviewedPermissionOperations, global PermissionAuthorizationFilter, BranchOperationRules and BranchScopeRegistry register the grants/readable branches and Bill/plan ownership. Loans needs GetLoans and GetFinanceBanks, EMI needs GetEMIs, Details needs GetDetails. Bill.View is additional for drill-through, and action grants are additional for writes. Context changes invalidate loaded output and cancel pending reads/print. Live user/branch denial pending. |
| Filters, layout, loading and cache | Required 2-month range picker defaults/resets to the current month, validates both endpoints and sends inclusive days to the API; exact deal number, optional bank (Loans) or status including zero (EMI). Shared report form and actions follow the field order. Report reads and referenced-bank choices use direct operational GETs, explicit search, root progress and finalize. Table/button suppress their indicators during global loading. The draft loan bank selector uses Account.PostingSelect with BankAndCash, a direct scoped lookup. Payment/lifecycle state is re-read on success. Failed bank reads expose retry; no report output survives an invalidation. Both displayed dates at narrow widths, keyboard/caret, RTL, dark theme and print layout remain visual checks. |
| Shared boundaries and guide | Shared DataTable, SummaryCards, ReportPrintService, EditorDialog, DatePicker, posting helper, financial policy and EF projection own their respective concerns. No shared owner or source changed. Payment dialogs repeat UUID construction, a maintenance opportunity separate from the financial findings. Reports guide registers LOAN_REPORT_TOPICS, Bills guide covers entry/payment/lifecycle. Guidance drift in findings 4–5. |
| View/Create/Edit/Delete performance | EMI read has three sequential statements, summary five, bank lookup one. Stable row counts cannot prove consistent balances. The EMI ordinal is a correlated count by plan/date/ID. Existing SQL index leads on plan ID, with separate revision FKs. A composite plan/date/ID index could help larger schedules but no measured plan warrants its write/storage cost here. Bill detail and installment viewer load owned plan, revisions, payment proof and allocation capacity. Create validates linked rows and currency before the write, Edit also reads saved lines/history and locks, Delete checks usage/links and removes eligible draft children through the parent. No independent report CRUD. No app latency or execution plan measurement. |

**Override and forwarding decisions.** Compared the 11 overrides in the owning BillService.cs with generic Service.cs and their document-facing callers. Keep all 11: GetManyAsync/GetManyWithNavigationsAsync share the financial paged reader, ApplyGridFilters projects payable state, GetAllWithNavigationsAsync blocks unpaged reads, AddAsync/UpdateAsync and AddListAsync/UpdateListAsync preserve document validation/locking and batch rules, RemoveAsync guards source usage, DetailAsync/DetailWithNavigationsAsync enrich one saved document projection. Keep both LoanReportService summary forwarders (Loans enables the bank filter, Details omits it), all four Bill loan lifecycle service adapters (mode, expected version and explicit interest), the four report controller readers and seven Bill loan controller actions (distinct routes, grants and response mappings). No inherited implementation replaces those operations. The report component/service declare no explicit override. No convenience forwarder removed.

### Stored evidence and acceptance

Executed read-only SQL after checking configured host, catalog and DB_NAME(): SQL5106.site4now.net / db_a82a9c_sigmaoperations1, subscription 1007. Counts use nondeleted same-subscription Bill → plan → effective EMI, separately inspecting owned payment links, posted payment journals, matching principal allocations and revisions. This is a subscription-level inventory, not a simulation of a particular user's branch grants.

| Check | Observed |
|---|---|
| Plans and dates | 3 loan bills with 3 plans, dated October 20–21, 2026. All 3 agree on plan count, schedule principal/interest and bill total less down payment. All have positive down-payment terms and null explicit currency IDs. Two bills have explicit approval and a live posted JV. One has no stored approval status. |
| Payment and action evidence | 108 effective EMIs, 2 paid and 106 unpaid. Both paid rows have a live source link, a payment with a posted nonvoid journal and a matching principal allocation. Zero dedicated down-payment links, zero reschedules, zero early settlements, zero all-paid plans. Absence of a down-payment link alone does not prove the amount remains outstanding. |
| Period filter | December 2026 returns 0 plan headers by Bill.Date and 3 installments by due date in the SQL inventory. October includes all 3 headers. This accounts for apparently different results with the same date filter. |
| Retention and correction | No write or repair. Keep reconciled schedules, existing payment evidence and the unknown historical approval. Never infer cash or approval, or shift due dates from the report. Trace the source document before any date correction. A mixed-currency or fully closed example was not present. |

**Acceptance still open.** Use an eligible base-currency test bill, open period, assigned branch, valid accounts and separate reader/payer grants. Check final regular payment and early settlement on separate plans, optional down-payment gap, unchanged paid history after rescheduling, conflict/replay and rollback, denied actions, mixed-currency totals, large exact amounts, and report cards against visible rows during a simultaneous commit. Confirm labels, full range display, print and Excel in both languages. No application or browser run, build, tests or lint in this review. No source, schema, data or frozen contract changed. Single reviewer; no delegation. Suggested documentation commit: `docs(loan): review financed bills through settlement and reconcile report evidence`.

## Authorized report corrections

The [correction contract](LOAN_REPORT_CORRECTIONS_CONTRACT_FREEZE.md) governs the three report readers. Each response now identifies currency in the row and returns exact decimal strings with per-currency subtotals built from the actual report rows. The summary query groups effective schedule metrics in SQL by plan before selecting one row per plan. A separate reference lookup resolves currencies. The unknown-currency notice explains why an eligible row may have no subtotal. The grid, print and Excel use the same currency column and money formatter. The bilingual report guide and EMI message point to Bill Details → Installments. The ordinary-reader grant and denial paths have focused regression coverage.

Non-empty EMI reads now use two SQL statements instead of three. Summary reads use three instead of five, including the vehicle captions. The correlated first-installment/ordinal lookup retains its plan/date ordering. Actual SQL Server timing and an overlapping payment/read scenario remain owner checks. The deployment pairs the API and Angular consumer. No schema change or data correction is required. The business decision about due dates preceding the bill date remains open.

Verification passed: isolated ServerAPI build and filtered `dotnet test` (7), Angular `ngc` with strict templates, scoped Karma/ChromeHeadless (3), and ESLint on 8 changed files. Scoped diff checks passed. Interactive acceptance remains pending.

Suggested commits: backend `fix(loan): reconcile currency totals with exact report rows`, frontend `fix(loan): show currency totals and bill payment guidance`, docs `docs(loan): freeze and reconcile report corrections`.
