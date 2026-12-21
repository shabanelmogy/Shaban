# QA progress by module and cycle

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-20 · phase five local checks started, earlier approvals open |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Readiness](EXECUTION_READINESS.md) · [Progress](QA_PROGRESS_DASHBOARD.md) · [Vouchers](VOUCHER_QA_VARIANTS.md) · [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) · [Platform](PLATFORM_QA_MATRIX.md) · [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) · [Attempts](QA_EXECUTION_TRACKER.md#attempts) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

## Current position · 2026-12-20

**المرحلة الرابعة مفتوحة** · اعتمد المالك المتوسط المرجّح المتحرك حسب الفرع والصنف. نجح [التعديل المحلي في 29 حالة](QA_EXECUTION_TRACKER.md#moving-50) مع ثبات مجموع قيم الفروع عند 1,450 وتقييم تسع قطع بمبلغ 900. لم يُنشر هذا التعديل بعد. اكتمل [تجهيز الأصل ومطابقة الكميات على الاستضافة](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-48). الأصل 37 بتكلفة 36,000 وإهلاك 1,000 وصافي 35,000. تطابقت كميات 29 صنفًا دون عجز، وتطابقت تسعة أزواج Excel على مقاسي الهاتف والكمبيوتر. نجح [التشغيل المحلي](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-46) في 25 من 25 حالة، يليه [فحص 11 شاشة](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-47-results) ثم [إعادة اختبار العينة](QA_EXECUTION_TRACKER.md#hosted-48).

[فحص الديمو والمخرجات](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-45) أكد 78 مركبة بأرقام فريدة وموديلات صحيحة وصحح 15 بطاقة صنف. نجحت قراءة 16 تنزيلًا فعليًا من Excel و16 ملف PDF بتنسيق طباعة محلي. ما زال نشر إصلاح القص وفحص الجهاز والطابعة والصلاحيات مطلوبًا. عالج [تصحيح الديمو](DATA_CORRECTION_REGISTER.md#demo-48) العجز القديم −8400 وتعارض الوحدات. أظهرت نسخة الاستضافة قبل تعديل التقرير تسع قطع بتكلفة صفر. نجحت [حالات SQL الـ12](QA_EXECUTION_TRACKER.md#valuation-49) وأثبتت أن مجموع قيم الفروع يتغير باختلاف تكلفة الوجهة رغم ثبات إجمالي الشركة. تعرض [ورقة الاعتماد](PHASE_FOUR_FINANCE_REVIEW_AR.md#valuation-49) تقدير التسع قطع وحدود استخدامه.

[Phase 3.7](PHASE_THREE_SEVEN_CURRENCY.md) · [FX01–FX11](QA_EXECUTION_TRACKER.md#currency-settlement) in progress. The earlier focused checks passed 144/144 on the backend and 24/24 in Chrome with intercepted HTTP. [Cash valuation 2](PHASE_THREE_SEVEN_CURRENCY.md#cash-retest) was posted once under concurrent retry and reversed on the trial server. Hosted statements and ageing matched after FX corrections. [Finance review](PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md) pending. Five sites published. See [hosted checks](PHASE_THREE_SEVEN_CURRENCY.md#hosted) for actual transactions and outstanding acceptance.

[Phase 4 local results](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-11) include 152/152 access and workshop checks, 19/19 SQL stock cases and one additional SQL [branch isolation check](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#access-retest). [Original valuation differences](DEFECT_REGISTER.md#z4-val01) were corrected in the local report and await hosted retest. [SC01–SC12](QA_EXECUTION_TRACKER.md#stock-costing), the 78-entry review and financial acceptance remain open.

[Z4-12 receipt editing and approval](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) passed two focused backend groups of six cases and eight Angular checks. [Read-only trial history](DATA_CORRECTION_REGISTER.md#sc12-dec19) found 18 effective lines without a branch, including five unmatched returns. Stock corrections and financial acceptance remain open.

[Z4-13 supplier posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) passed 27 SQL cases and a later four-case billing run with three overlaps. After a higher-priced purchase and split credits, the stock debit was 141.79 for eight units while the stock report showed zero. [Branch and unit simulation](DATA_CORRECTION_REGISTER.md#sc12-rehearsal) rolled back locally. Of 18 unassigned lines, 15 fall in closed periods and three have unresolved source or quantity conflicts.

[Z4-14 independent costing model](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#cost-model) passed 54/54 checks. [Returning the last unit](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#bridge) exposed a residual-value risk in the original-price proposal. Finance must decide how to value the return and account for the difference. No application, data, acceptance or screen-count change.

[Z4-15 stock access and recovery](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#sql-boundaries) passed 9/9 local SQL tests including two lost HTTP responses and 25/25 Angular component tests. A cancelled transaction left no decision. Losing the response after commit left exactly one decision. Hosted and financial acceptance remain open.

[Z4-16 settings and workshop](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) passed 12/12 backend checks including five SQL cases and 33/33 Angular checks. Return reasons and job quality requirements affected operations. The receipt choice controlled issue creation and the supplied job price stayed unchanged in both pricing configurations. No policy change.

[Z4-17 receipt preference](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-preference) passed 45/45 local Angular tests, ESLint and the development build. A new stock receipt in the base currency respects the company default and the user's override. Hosted verification of the full cycle remains open.

[Z4-18 workshop posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#job-posting) passed 17/17 backend and 36/36 Angular checks locally. A competing receipt was rejected. Customer invoicing, revenue cost centre and vehicle release passed. [Stock at zero units](DEFECT_REGISTER.md#z4-val02) retained a debit of 250. Cost recognition, hosted workflow and finance review remain open.

[Z4-19 workshop closing](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) passed 126/126 selected backend tests locally on rerun. Workshop revenue now follows the vehicle on each charge, and draft edits preserve journal history and branch ownership. Month-end and year-end both left a stock debit of 250 at zero units. Annual closing transferred 300 to retained earnings. The [11 timing scenarios](evidence/Z4-20261219-19/timing.csv) are illustrative. Cost recognition under D26, hosted checks and financial acceptance remain open.

[Z4-20 workshop return dates](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-dates) passed 88 distinct local tests including [9 SQL cases](evidence/Z4-20261219-20/sql.csv). Future issues cannot cover earlier returns. Competing return approval and issue cancellation produced one commit and one conflict. Daily quantity coverage is separate from return valuation under D26. Financial and hosted acceptance remain open.

[Z4-21 workshop return references](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-source) passed [12 SQL tests](evidence/Z4-20261219-21/sql.csv), including three new cases. Paged and complete output agreed. The report excludes future-dated and nonpositive issues. [19 independent allocation checks](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source) showed why an inferred header cannot determine return cost. D26 and hosted acceptance remain open.

[Z4-22 workshop source links](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-source-links) passed 10/10 local SQL tests and 22/22 Chrome component checks. The editor allocates a return across issue lines, preserves splits on edit and uses the correct action permission. Matching issue and return IDs no longer exclude a valid source. Runtime migration, hosted workflow, visual checks, print/export, D26 and external acceptance remain open.

[Z4-23 return editor and competing approvals](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-ui) passed 31/31 Chrome component checks including eight real-template flows with intercepted HTTP, and 5/5 local SQL tests. Allocation and saved details fit at 360, 390, 768 and 1366 px in Arabic and English. Competing drafts could not silently use a different issue. Runtime migration, hosted workflow, devices, output, valuation and acceptance remain open.

[Z4-24 workshop return capacity](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-legacy) passed 15/15 local SQL cases after two failures in the initial three. Legacy returns now reduce the individual limits without receiving invented links. The server checks the combined allocation. Two lines on one issue retain a single report reference. Hosted migration, valuation and acceptance remain open.

[Z4-25 detailed stock valuation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) passed 11 local SQL cases and one in-memory reversal check after three new tests exposed later opening journals repricing earlier days. Dated unit costs and quantities now use the same cutoff. The opening-only valuation basis, D26 and hosted acceptance remain open.

[Z4-26 detailed stock export](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#period-workbook) passed 4/4 Chrome checks. Two translated flows parsed four XLSX files and rejected stale and incomplete output. Two summary access checks passed. HTTP was intercepted and print invocation simulated. Hosted and physical verification remain open.

[Z4-27 stock openings](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) passed 16 distinct local cases including 13 SQL tests. Existing branches survived replacement, reductions could not overdraft stock and January ledger and trial balances agreed. The missing branch selector was addressed in Z4-28. Historical replay, D26 and hosted acceptance remain open.

[Z4-28 stock opening branches](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) passed 10 local SQL and 13 Chrome cases. An item can open in two branches without pooling availability. New rows require a writable branch. Existing unassigned rows retain their identity. The editor passed Arabic and English layout checks at 390, 768 and 1366 px with intercepted HTTP. Hosted and independent acceptance remain open.

[Z4-29 opening history](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) passed 16 local SQL tests including six new cases. Reductions and deletions now check earlier day-end quantities even after replenishment or cancellation. [D26 sensitivity](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#reversal-sensitivity) identified a 50 difference in closing value at the same 12 units. Intraday sequencing, hosted data review and independent acceptance remain open.

[Z4-30 intraday stock](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) passed 27 distinct SQL cases after correcting two receipt fixtures. Later replenishment cannot cover earlier consumption on opening reduction or receipt unapproval. Final void retains its own date. Identical timestamps share a checkpoint. Hosted validation, D26 and independent acceptance remain open.

[Z4-31 hosted stock](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-intraday) matched 20 movements and six live item totals in the trial. All three equal-time groups were within one document each. Before [Z4-48](DATA_CORRECTION_REGISTER.md#demo-48), item 28 stood at −8400, 18 lines lacked branch assignments, and five workshop returns had no earlier issue for the same job and item. [Receipts 6 and 7](DATA_CORRECTION_REGISTER.md#sc12-dec20) remain separate pending source evidence. Read-only review. No hosted action or deployment test.

[Z4-32 local stock demo](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-demo-rehearsal) passed five SQL tests and a separate repeat of the full cycle. Branch totals 18 and 3 reconcile to 21. Three balanced bills debited inventory by 3325. The report still shows zero without an opening. [All seven branch choices](DATA_CORRECTION_REGISTER.md#sc12-demo-rehearsal) failed at least one check. Hosted data, D26 and external sign-off remain open.

[Z4-33 hosted catalogue](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-demo-catalog) corrected 14 unlinked trial items for company 1007. Of 29 live items, 22 now have a unit. Rechecking the same set found zero differences. All 20 movements and six balances matched the original evidence. [Seven linked exceptions](DATA_CORRECTION_REGISTER.md#sc12-catalog-repair) and account-level verification remain open.

[Z4-34 vehicle display](QA_EXECUTION_TRACKER.md#vehicle-display-run) corrected 70 trial fleet cards and two QR labels. All 78 non-deleted vehicles have distinct plate-based displays. [Phase 4 remains open](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#vehicle-display-review). Vehicle counts do not measure screen coverage.

[Z4-35 operating cycles](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) passed 245 distinct server cases and 308 ChromeHeadless cases across focused runs. SQL Express covered trip billing, transport and hourly billing retries, and asset depreciation. [Hosted review](DATA_CORRECTION_REGISTER.md#operations-history-35) reconciled 30 daily equipment periods and flagged five legacy limousine links. The 78-entry inventory is reconciled structurally. Screen acceptance remains open.

[Z4-37](QA_EXECUTION_TRACKER.md#hosted-37) reached one path for each of the 71 menu-linked roots at two widths. Seven other roots have no menu link. These are observations, not accepted operations. The workshop vehicle list fix awaits hosted retest. [Demo labels and years](DATA_CORRECTION_REGISTER.md#fleet-37) were updated on the trial. The historical stock deficit, D26 and owner acceptance remain open.

[Z4-38](QA_EXECUTION_TRACKER.md#hosted-38) normalized 52 random or empty vehicle internal numbers on the hosted trial. Independent readback returned 78 distinct `VEH-####` values and no changes to plates, relationships, QR labels or financial documents. The vehicle-data sub-gate passed. Phase 4 remains open for D25, D26, hosted write/approval, print/device checks and independent financial/external acceptance.

[Z4-43](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-43) closes the demo-preparation gate. Vehicle numbering is clean for 78/78 live vehicles, hosted T39 and T40 passed in their documented scopes, and local regression passed 118/118 backend plus 193/193 Angular cases. D25 and D26 are recorded as demo-only assumptions. Formal phase acceptance remains open for print/download artifacts, physical device evidence, stock-to-ledger reconciliation and independent financial/external sign-off.

[Z4-36](QA_EXECUTION_TRACKER.md#route-run-36) verified two hosted vehicle searches, four repaired trips and read-only detail navigation at desktop and mobile viewport widths. A lost trip date filter was fixed locally. The [31 fallback paths](evidence/Z4-20261220-36/unmapped-routes.csv) have a separate review list. No screen closure or finance acceptance was added.

[Phase 3.6](QA_EXECUTION_TRACKER.md#date-range-layout) · Date range clipping was reproduced with expanded navigation. Local checks passed on 17 routes and the hosted retest passed on three routes in both directions. Physical display verification remains open. No screen counts changed.

[Phase 3.5](PHASE_THREE_HALF_STARTUP_RESULTS.md) · Deployed to all five trial sites. [Hosted runs](QA_EXECUTION_TRACKER.md#startup-hosted) confirmed complete sessions at both widths. [ST13–ST17](QA_EXECUTION_TRACKER.md#startup-retest) passed after the follow-up deployment. [ST18–ST22](QA_EXECUTION_TRACKER.md#startup-branch-language) passed with 76 backend tests and four hosted sessions. The dashboard appeared in 6.125 s on mobile and 5.858 s on desktop after independent idle periods. Continue monitoring first login, 503 and variable language latency. D12 and independent acceptance remain open. No screen counts changed.

[O50–O54](QA_EXECUTION_TRACKER.md#wave-three-09) cover the merged release on five trial sites. First and repeat sign-ins and lease reads returned 200. First reads were slow. [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-09) for financial and external acceptance.

[O45–O49](QA_EXECUTION_TRACKER.md#wave-three-08) cover sign-in recovery, split lease VAT and the 24 trial agreements. [Phase three is open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-08) for hosted verification and external acceptance.

[O40–O44](QA_EXECUTION_TRACKER.md#wave-three-07) reconciled [24 synthetic leases](DATA_CORRECTION_REGISTER.md#trial-three-07) and verified hosted reads after a retry. [Phase three stays open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-07).

[O35–O39](QA_EXECUTION_TRACKER.md#wave-three-06) restored the default Angular test configuration, exercised attachment replacement during disconnect and reviewed [24 overdue contracts](DATA_CORRECTION_REGISTER.md#trial-three-06). [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-06).

[O27–O34](QA_EXECUTION_TRACKER.md#wave-three-05) completed the local UI quotation journey through early return and verified the register, quota and pricing fixes. [External acceptance remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-05).

[O21–O26](QA_EXECUTION_TRACKER.md#wave-three-04) verified lease file access and interrupted writes, a block warning, closed-month prevention and posted lease prices after a source edit. [Phase three remains open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-04).

[O15–O20](QA_EXECUTION_TRACKER.md#wave-three-03) verified the corrected local date-to-date and tax case, positive rental extension, checklist order and matching print samples. [Fifteen historical pairs](DATA_CORRECTION_REGISTER.md#trial-three-03) remain under review. [Acceptance is open](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-03).

[O06–O14](QA_EXECUTION_TRACKER.md#wave-three-02) added local lifecycle, concurrency, print and [posting evidence](evidence/Z3-20261217-02/README.md). The four parent scenarios remain open. [Financial review and remaining checks](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-02) · [Hosted exceptions](DATA_CORRECTION_REGISTER.md#trial-three-02).

[Phase three](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md) · [O01–O05](QA_EXECUTION_TRACKER.md#wave-three-01) opened T11, T12, T22 and T41. Decisions D04 and D05 recorded. [Screen settings](PHASE_THREE_SCREEN_SETTINGS.md) cover the 51 entry points as a checklist. K variants remain unaccepted. [Demo exceptions](DATA_CORRECTION_REGISTER.md#trial-three) remain open.

## Earlier cycles through 2026-12-16

[Phase two, cycle 07](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · Local selection complete. D03 confirmed. [External sign-off](PHASE_TWO_EXTERNAL_REVIEW_AR.md) pending. [Cycle 08](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08) verified bill 11 on the published trial and lifted its demo exclusion. Historical rows below reflect the status on each run date.

[Phase zero results](PHASE_ZERO_AUDIT_RESULTS.md) · Reviewed 21 roots and 68 registrations. Phase zero results across runs include 334 BranchAccess, 56 platform and 29 portal checks passing. The final targeted rerun passed 44/44, including all five earlier failures. [Attempt history](QA_EXECUTION_TRACKER.md#zero-runs) separates test repairs from product outcomes. [Cycle 02](PHASE_ZERO_AUDIT_RESULTS.md#runtime) ran all five local components and public site checks. [Cycle 03](PHASE_ZERO_AUDIT_RESULTS.md#hosted) verified hosted trial login and data. The separate 16-case report selection passed. [Cycle 04](PHASE_ZERO_AUDIT_RESULTS.md#closure) closed the trial baseline with two verified exports and hosted Edge checks. I12 remains a failed Production check with work deferred by the owner. No module acceptance or business pass rate yet. Counts below track operation definitions only.

[Phase one through cycle 02](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02) · Backend 274/289 distinct tests passed across two cycles. The 15 failures were recorded in [triage](DEFECT_REGISTER.md#wave-one-follow-up). Angular components passed 314/314 on repeat after 312/314. Partial evidence covers all eleven roots. No root closed.

[Cycle 03](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-03) · 19 scoped Chrome checks, 16 workbook comparisons and relational branch diagnostics. U06 now has partial evidence. No additional VQ or core sign-off.

[Cycle 04](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) · Seven additional voucher variants passed locally. Six bank matches reconciled. [Cheque dates, sale status and card net](DEFECT_REGISTER.md#banking-review) entered retest in cycle 05. LC31 and LC32 now have partial evidence.

[Cycle 05](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) · The backend selection passed 290/290 including the 15 earlier failures. After the center guard, the focused 6/6 and related 66/66 reruns passed (292 distinct test names across all three runs). Angular passed 337/337. Separate Chrome checks passed for 12 dialogs, 21 output and print cases and two payroll exports. [Review worksheet](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05). [Retest evidence](DEFECT_REGISTER.md#fixes-05) supersedes earlier open findings for the tested conditions. Independent acceptance is pending.

[Cycle 06](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) · Local Chrome sign-in with six profiles, three decisions and seven workbook comparisons. Four single-page print captures. 365/365 selected tests passed. [Statement review](QA_EXECUTION_TRACKER.md#wave-one-live) separates ledger agreement from the supplier outstanding filter. Independent acceptance remains open.

[Cycle 07](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) · Supplier Outstanding now includes earlier unpaid bills. The December list, both exports and the ledger agree on 40 due. Two competing decisions could not consume the same balance. [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) include local observations. Independent review remains open.

[Cycle 08](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · Supplier bank posting, four concurrent cheque pairs, interrupted writes, cross-branch journal numbers, two-branch ledger and receipt method filtering. [V73 reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) covers six reporting windows. [T27](QA_EXECUTION_TRACKER.md#qt27) moved from Not Run to Open. On 15 December the owner kept the phase open until independent financial acceptance and requested indicative timings only.

[Cycle 10](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · Both [S2 mobile findings](DEFECT_REGISTER.md#retest-10) passed local retests. PF04 remains under observation. [Independent Finance review](PHASE_ONE_FINANCE_REVIEW_AR.md) and acceptance-device checks remain open.

[Phase two, cycle 05](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) · 43 backend checks and four scoped component cases passed. [Hosted corrections](DATA_CORRECTION_REGISTER.md#batch-05) affected 90 records. [Unresolved sources](DATA_CORRECTION_REGISTER.md#pending) remain open. No new acceptance.

[Phase two, cycle 04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · Four SQL Server races reconciled. Chrome covered 156 light layout states, 32 dark searches and 12 PDFs. U04 is now Open after line editor sampling. [B-09 through B-14](DEFECT_REGISTER.md#wave-two-04) passed local retests within the stated limits. Phase one finance approval remains pending.

[Phase two, cycle 03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · 93/93 backend and 20/20 Angular checks passed locally. The owner confirmed B-06. [B-08](DEFECT_REGISTER.md#wave-two-03) passed local retests on both bill allocation paths. All 13 scenarios remain open for operational acceptance.

[Phase two, cycle 02](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) · 265/265 local .NET and 232/232 Angular checks passed with no file exclusions. [Local retests](DEFECT_REGISTER.md#wave-two-02) cover B-01 to B-05 and B-07. B-06 was awaiting a decision during that run. Both phases remain open.

[Phase two, cycle 01](PHASE_TWO_BILLING_AUDIT_RESULTS.md) · T01–T04, T06–T10 and T21 moved from Not Run to Open. T05, T17 and T38 retain their earlier evidence and remain open. Six .NET failures, two repeated Angular failures and five blocked spec files are recorded in the [findings](DEFECT_REGISTER.md#wave-two-01). No phase one sign-off.

| Scope | Definitions or rows | Current status | Authoritative ledger |
| --- | ---: | --- | --- |
| ERP inventory | 260 roots, 28 groups | Open | [Screens](SYSTEM_SCREEN_REVIEW_TRACKER.md) |
| Core | 45 business, 16 accounting, 12 integration, 8 UI | 14 Not Run · 56 Open · 1 Deferred · 5 local and 5 trial passes | [Cases](QA_EXECUTION_TRACKER.md#case-index) |
| ERP extensions | 200 K variants | 200 Not Run | [Root variants](QA_EXECUTION_TRACKER.md#variants) |
| Voucher pilot | 9 PILOT and 28 VQ rows | 9 PILOT rows awaiting acceptance · 28 local VQ samples passed | [Pilot](QA_EXECUTION_TRACKER.md#pilot) and [voucher variants](VOUCHER_QA_VARIANTS.md) |
| Approval | 76 LC rows | 12 Open · 64 Not Run | [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) |
| Platform | 38 active PORT rows | 4 Open · 34 Not Run | [Platform](PLATFORM_QA_MATRIX.md) |
| Cross-cutting | 6 PF, 6 HX and 8 RC scenarios | Partial local checks. No performance verdict | [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) |
| Rules | 12 Confirmed, 2 Derived, 3 Missing, 3 Uncertain, 1 Conflicting | Review nonconfirmed items by operation | [Decisions](BUSINESS_RULES_DECISION_REGISTER.md) |

<a id="modules"></a>

[Cycle 11](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · The earlier 485 backend cases and 367 frontend cases passed. The broader backend run had [17 failures](DEFECT_REGISTER.md#retest-11) in additional catalogue tests. Ledger checks matched with limited query grants and a separate synthetic foreign currency. Acceptance is open.

[Cycle 12](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · The 17 additional failures in Cycle 11 all passed by name. The [model preview](DATA_RESET_COVERAGE.md#voucher-ownership-12) requires owner review. [Financial approval](PHASE_ONE_FINANCE_REVIEW_AR.md) remains pending.

## Module worksheet

The [runtime results](QA_EXECUTION_TRACKER.md#runtime-runs) cover selected variants only. T26 and I05 share evidence. No complete module or portal registration has passed all of its variants.

K counts describe the second inventory batch only. Every group also needs the relevant original paths and operation-level scope. Reports already had a primary mapping. Pending means the applicable variant denominator is still unknown. Keep portal results outside ERP totals. Use one authoritative home for each operation and reference shared attempts across modules.

| Group | Roots | K coverage | Pass | Fail | Blocked | Closed roots | Not Run after scope freeze | Run IDs and open items |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [Access](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-access) | 3 | 3 · [K001](QA_EXECUTION_TRACKER.md#k001)–[K003](QA_EXECUTION_TRACKER.md#k003) | 0 | 0 | 0 | 0 | Pending | — |
| [Vouchers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-vouchers) | 24 | 14 · [K004](QA_EXECUTION_TRACKER.md#k004)–[K017](QA_EXECUTION_TRACKER.md#k017) | 0 | 0 | 0 | 0 | Pending | [Cycle 01](QA_EXECUTION_TRACKER.md#voucher-runs) · [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| [UserGuide](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-userguide) | 1 | 1 · [K018](QA_EXECUTION_TRACKER.md#k018) | 0 | 0 | 0 | 0 | Pending | — |
| [Dashboard](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-dashboard) | 1 | 1 · [K019](QA_EXECUTION_TRACKER.md#k019) | 0 | 0 | 0 | 0 | Pending | — |
| [Accounts](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-accounts) | 23 | 20 · [K020](QA_EXECUTION_TRACKER.md#k020)–[K039](QA_EXECUTION_TRACKER.md#k039) | 0 | 0 | 0 | 0 | Pending | — |
| [Billing](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-billing) | 2 | 2 · [K040](QA_EXECUTION_TRACKER.md#k040)–[K041](QA_EXECUTION_TRACKER.md#k041) | 0 | 0 | 0 | 0 | Pending | — |
| [Data Entry Corrections](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-data-entry-corrections) | 2 | 2 · [K042](QA_EXECUTION_TRACKER.md#k042)–[K043](QA_EXECUTION_TRACKER.md#k043) | 0 | 0 | 0 | 0 | Pending | — |
| [Equipment Rental](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-equipment-rental) | 7 | 4 · [K044](QA_EXECUTION_TRACKER.md#k044)–[K047](QA_EXECUTION_TRACKER.md#k047) | 0 | 0 | 0 | 0 | Pending | — |
| [Sales](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-sales) | 4 | 4 · [K048](QA_EXECUTION_TRACKER.md#k048)–[K051](QA_EXECUTION_TRACKER.md#k051) | 0 | 0 | 0 | 0 | Pending | — |
| [Fleet](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-fleet) | 18 | 18 · [K052](QA_EXECUTION_TRACKER.md#k052)–[K069](QA_EXECUTION_TRACKER.md#k069) | 0 | 0 | 0 | 0 | Pending | — |
| [Lease](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-lease) | 10 | 7 · [K070](QA_EXECUTION_TRACKER.md#k070)–[K076](QA_EXECUTION_TRACKER.md#k076) | 0 | 0 | 0 | 0 | Pending | — |
| [Limousine](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-limousine) | 11 | 8 · [K077](QA_EXECUTION_TRACKER.md#k077)–[K084](QA_EXECUTION_TRACKER.md#k084) | 0 | 0 | 0 | 0 | Pending | — |
| [Movements](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-movements) | 7 | 7 · [K085](QA_EXECUTION_TRACKER.md#k085)–[K091](QA_EXECUTION_TRACKER.md#k091) | 0 | 0 | 0 | 0 | Pending | — |
| [Rental](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-rental) | 8 | 5 · [K092](QA_EXECUTION_TRACKER.md#k092)–[K096](QA_EXECUTION_TRACKER.md#k096) | 0 | 0 | 0 | 0 | Pending | — |
| [Staff](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-staff) | 7 | 6 · [K097](QA_EXECUTION_TRACKER.md#k097)–[K102](QA_EXECUTION_TRACKER.md#k102) | 0 | 0 | 0 | 0 | Pending | — |
| [Customers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-customers) | 8 | 5 · [K103](QA_EXECUTION_TRACKER.md#k103)–[K107](QA_EXECUTION_TRACKER.md#k107) | 0 | 0 | 0 | 0 | Pending | — |
| [HRM](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-hrm) | 21 | 17 · [K108](QA_EXECUTION_TRACKER.md#k108)–[K124](QA_EXECUTION_TRACKER.md#k124) | 0 | 0 | 0 | 0 | Pending | — |
| [Stock](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-stock) | 11 | 7 · [K125](QA_EXECUTION_TRACKER.md#k125)–[K131](QA_EXECUTION_TRACKER.md#k131) | 0 | 0 | 0 | 0 | Pending | — |
| [stockReports](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-stockreports) | 8 | 7 · [K132](QA_EXECUTION_TRACKER.md#k132)–[K138](QA_EXECUTION_TRACKER.md#k138) | 0 | 0 | 0 | 0 | Pending | — |
| [Suppliers](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-suppliers) | 4 | 2 · [K139](QA_EXECUTION_TRACKER.md#k139)–[K140](QA_EXECUTION_TRACKER.md#k140) | 0 | 0 | 0 | 0 | Pending | — |
| [Transportation](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-transportation) | 7 | 3 · [K141](QA_EXECUTION_TRACKER.md#k141)–[K143](QA_EXECUTION_TRACKER.md#k143) | 0 | 0 | 0 | 0 | Pending | — |
| [Workshop](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-workshop) | 9 | 7 · [K144](QA_EXECUTION_TRACKER.md#k144)–[K150](QA_EXECUTION_TRACKER.md#k150) | 0 | 0 | 0 | 0 | Pending | — |
| [Administration](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-administration) | 44 | 41 · [K151](QA_EXECUTION_TRACKER.md#k151)–[K191](QA_EXECUTION_TRACKER.md#k191) | 0 | 0 | 0 | 0 | Pending | — |
| [Banking](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-banking) | 8 | 1 · [K192](QA_EXECUTION_TRACKER.md#k192) | 0 | 0 | 0 | 0 | Pending | [V15–V17](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-check) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| [Loan](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-loan) | 3 | 3 · [K193](QA_EXECUTION_TRACKER.md#k193)–[K195](QA_EXECUTION_TRACKER.md#k195) | 0 | 0 | 0 | 0 | Pending | — |
| [Assets](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-assets) | 6 | 3 · [K196](QA_EXECUTION_TRACKER.md#k196)–[K198](QA_EXECUTION_TRACKER.md#k198) | 0 | 0 | 0 | 0 | Pending | — |
| [Reports](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-reports) | 1 | 0 · prior paths | 0 | 0 | 0 | 0 | Pending | — |
| [Support](SYSTEM_SCREEN_REVIEW_TRACKER.md#mod-support) | 2 | 2 · [K199](QA_EXECUTION_TRACKER.md#k199)–[K200](QA_EXECUTION_TRACKER.md#k200) | 0 | 0 | 0 | 0 | Pending | — |

| Platform group | Inventory | Pass | Fail | Blocked | Open / Not Run | Closed | Evidence |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| [Portal](PLATFORM_QA_MATRIX.md#portal) | 38 | 0 | 0 | 0 | 4 / 34 | 0 | [R05–R07](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |

The 10 temporary CustomerMVC views are held in the [retirement inventory](PLATFORM_QA_MATRIX.md#mvc). They contribute neither pending tests nor completed tests to any active count.

## Update and reconcile

1. Freeze the candidate and store a [scope row](QA_EXECUTION_TRACKER.md#scope) for each applicable operation variant, including platform, control and performance checks. Record exclusions with decision and expiry separately. Do not add rows across planning families to infer coverage.
2. Match [attempts](QA_EXECUTION_TRACKER.md#attempts) by cycle and variant. Use only the latest evidenced result for the current revision. Keep the original and retest linked. Reopen expired evidence. Keep known dependencies separate until an affected attempt is actually blocked.
3. Reconcile applicable variants = Pass + Fail + Blocked + Not Run. Resolve missing or duplicated assignments before computing [coverage and pass rate](QA_ACCEPTANCE_CRITERIA.md#counting-rules). Record affected S1/S2 defects, owner decisions, expiry and recovery evidence. A root closes only with all applicable operations accepted.
4. Copy the following summary for every module and the release. Preserve the prior snapshot and name its reviewer. Include open [defects](DEFECT_REGISTER.md), missing rules, unsupported paths and the next authorized action.

| Cycle and revision | Module and reviewer | Applicable operations and variants | Passed operations | Pass / Fail / Blocked / Not Run | Excluded / expired | Execution coverage / pass rate | S1 / S2 and decisions | G6 evidence and UTC |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Z0-20261214-02 | Shared dependencies · Codex | 11 case definitions touched | No closed roots | See core counts above | Hosted scope pending | No acceptance rate | [Evidence](PHASE_ZERO_AUDIT_RESULTS.md#runtime) | Open |
| Z0-20261214-03 | Phase zero · Codex | 11 core definitions with cumulative evidence | 7 scoped case passes | 7 / 1 / 1 / 70 plus 2 open | No complete module | Shared runs counted once | [Cycle 03](QA_EXECUTION_TRACKER.md#hosted-runs) | I12 failed |
| Z0-20261214-04 | Phase zero · Codex | 11 core definitions with cumulative evidence | 10 scoped case passes | 10 / 0 / 0 / 70 | 1 deferred · I12 failed in H06 | No module rate | [Trial decision](QA_EXECUTION_TRACKER.md#close-runs) | Trial only · 19:22 UTC |
| Z1-20261214-01 | Vouchers · Codex | 9 core definitions with new partial evidence | 3 VQ service passes | Core cumulative 10 / 0 / 0 / 61 plus 9 open | 1 deferred | No module rate | [Open findings](DEFECT_REGISTER.md#voucher-triage) | Open · 19:42 UTC |
| Z1-20261214-02 | Wave one · Codex | 35 core definitions with partial evidence | 8 VQ passes cumulative | Core 10 / 0 / 0 / 35 plus 35 open | 1 deferred | No module rate | [Open findings](DEFECT_REGISTER.md#wave-one-follow-up) | Open · 21:35 UTC |
| Z1-20261214-03 | Wave one · Codex | 36 core definitions with partial evidence | 8 VQ passes cumulative | Core 10 / 0 / 0 / 34 plus 36 open | 1 deferred | No module rate | [Output checks](QA_EXECUTION_TRACKER.md#wave-one-output) | Open · 21:50 UTC |
| Z1-20261215-04 | Banking and vouchers · Codex | 36 core definitions with partial evidence | 15 VQ passes cumulative | Core 10 / 0 / 0 / 34 plus 36 open | 1 deferred | No module rate | [Reconciliation and variants](QA_EXECUTION_TRACKER.md#wave-one-banking) | Open · 07:15 UTC |
| Z1-20261215-05 | Fixes and retests · Codex | 37 core definitions with partial evidence | 28 VQ samples passed | Core 10 / 0 / 0 / 33 plus 37 open | 1 deferred | No module rate | [V42–V52](QA_EXECUTION_TRACKER.md#wave-one-fixes) | Open |
| Z1-20261215-06 | Browser and statements · Codex | Selected pilot operations | Six profiles, four PDFs, seven workbooks | No change to core dispositions | 1 deferred | No module rate | [V53–V59](QA_EXECUTION_TRACKER.md#wave-one-live) | Open |
| Z1-20261215-07 | Supplier and voucher retest · Codex | Selected pilot operations | D21, five date windows, four workbooks, two print captures and two races | No change to core dispositions | 1 deferred | No module rate | [V60–V65](QA_EXECUTION_TRACKER.md#wave-one-cutoff) | Open |
| Z1-20261215-08 | Recovery and branch retest · Codex | Selected pilot and T27 operations | LocalDB copy and Chrome | Core 10 / 0 / 0 / 32 plus 38 open | 1 deferred | No module rate | [V66–V73](QA_EXECUTION_TRACKER.md#wave-one-recovery) | Open until Finance acceptance |
| Z1-20261215-09 | Mobile and desktop · Codex | T28, U01–03, U05–06, PF04 | Two S2 findings | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V74–V78](QA_EXECUTION_TRACKER.md#wave-one-devices) | Open until fixes and independent Finance acceptance |
| Z1-20261215-10 | UI and ledger · Codex | V79–V83 | Two S2 local retests passed | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V79–V83](QA_EXECUTION_TRACKER.md#wave-one-layout) | Open pending acceptance and Finance |
| Z1-20261215-11 | Regression · Codex | V84–V87 | 17 additional catalogue test failures | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V84–V87](QA_EXECUTION_TRACKER.md#wave-one-regression) | Open · acceptance and independent Finance pending |
| Z1-20261215-12 | Permission retests · Codex | V88–V90 | 56/56 and 13/13 focused retests | Core 10 / 0 / 0 / 29 plus 41 open | 1 deferred | No module rate | [V88–V90](QA_EXECUTION_TRACKER.md#wave-one-catalogue) | Open · owner decisions pending |
| Z2-20261216-08 | Trial publication · Codex | B-09 verified | Two API routes and two browser widths | Bill 11 demo cleared | Approvals open | No module rate | [B54–B56](QA_EXECUTION_TRACKER.md#wave-two-08) | [External review open](PHASE_TWO_EXTERNAL_REVIEW_AR.md) |
| Z2-20261216-07 | Receipts and billing · Codex | D03 confirmed | 89/89 backend, 5/5 Angular, two PDF and two workbook checks | Three local fixes | Hosted B-09 open | No module rate | [B45–B53](QA_EXECUTION_TRACKER.md#wave-two-07) | [External review open](PHASE_TWO_EXTERNAL_REVIEW_AR.md) |
| Z2-20261216-06 | Advances and tax · Codex | Three local fixes | 97 and 23 overlapping backend passes, 234 component checks, 4 final PDFs | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B37–B44](QA_EXECUTION_TRACKER.md#wave-two-06) | Open · hosted checks and approvals pending |
| Z2-20261216-05 | Procurement and history · Codex | Earlier phases revisited | 38 + 5 backend, 4 component checks, 90 repairs | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B29–B36](QA_EXECUTION_TRACKER.md#wave-two-05) | Open · trial exceptions and approvals pending |
| Z2-20261216-04 | Runtime and output · Codex | U04 started | 8/8 backend, 47/47 components, four races | Core 10 / 0 / 0 / 18 plus 52 open | 1 deferred | No module rate | [B22–B28](QA_EXECUTION_TRACKER.md#wave-two-04) | Open · D03 and operator acceptance pending |
| Z2-20261216-03 | Billing and procurement · Codex | 13 partial cases | 93/93 backend, 20/20 components | Core 10 / 0 / 0 / 19 plus 51 open | 1 deferred | No module rate | [B15–B21](QA_EXECUTION_TRACKER.md#wave-two-03) | Open · D03 and operational checks pending |
| {cycle} | owner | pending | 0 | pending | pending | not measured | references | open |

19 December 2026 · [Hosted cash cards verified](PHASE_THREE_SEVEN_CURRENCY.md#cash-cards-hosted) on three viewport sizes. After idle the saved translations failed to load once, then recovered on reload. Follow up [FX-H11](PHASE_THREE_HALF_STARTUP_RESULTS.md#fx-recheck-19). The [bank mappings](DATA_CORRECTION_REGISTER.md#fx-bank-repair) were corrected. Financial and external acceptance remain open.

<a id="fx-bank-status"></a>
19 December 2026 · [Bank disposal on site 74](PHASE_THREE_SEVEN_CURRENCY.md#bank-disposal-hosted) consumed valuation 3 and closed account 235 at zero. All 7 journals balanced. [Combined reconciliation](PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md#bank-review) matched 14 statement lines and seven cutoffs per party. Bill 14 retained its supplier date and passed approval after a new demo recognition date. Fees, internal transfers, startup after idle, restricted access, load, financial and external checks remain open.

<a id="remaining-hosted-checks"></a>
19 December 2026 · [Hosted completion retest](PHASE_THREE_SEVEN_CURRENCY.md#remaining-ui-checks) passed login, dashboard rendering, balanced customer statement data and responsive width checks. Print invocation, Excel download, physical device and external financial acceptance remain open. The first filtered dashboard read after idle remains the measured PF09 slow path.

<a id="financial-repeat-status"></a>
19 December 2026 · [Financial reconciliation repeat](PHASE_THREE_SEVEN_CURRENCY.md#financial-review-repeat-19) confirmed seven balanced hosted journals and zero net balance on the documented currency accounts. The idle comparison was fast on its second run, so the first slow read remains an intermittent follow-up rather than a closed defect.

19 December 2026 · [Statement workbook validation](PHASE_THREE_SEVEN_CURRENCY.md#fx-workbook-19) passed in memory for both exports. [Browser sign-in and site probes](PHASE_THREE_HALF_STARTUP_RESULTS.md#pf09-browser-19) succeeded. Hosted file saving, native output, physical devices, finance and the cause of the intermittent delay remain open.

في إعادة [Z4-40](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-40) نجحت دورة T39 المستضافة من حيث الكمية والعكس، ونجح T40 في الحفظ والاعتماد والعكس. استقر رصيد صنف الديمو `0000000004` عند 9 بعد صرف وحدتين ومرتجع وحدة. عولجت أرقام المركبات العشوائية بالكامل في Z4-38، ولا يوجد حقل اسم مستقل يحتاج كتابة. فحص 390×844 مرّ بصريًا. لم يظهر ملف تنزيل أو معاينة طباعة مستقلة في جلسة الأتمتة، وتظل مطابقة التقييم بالأستاذ وقرارات D25/D26 والاعتماد المالي والخارجي مفتوحة.

في [Z4-41](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-41) أُصلح مصدر سعر وظيفة T39 التجريبية. بعد حفظ سعر 125 للصنف أصبح الصرف والمرتجع مقيمين بمصدر `Matched Job Price`، وإجمالي الصرف 250 وعدد السطور غير المقيمة صفرًا. هذا يغلق سيناريو تكلفة الوظيفة والتقرير، بينما تظل مطابقة تقييم المخزون العام بالأستاذ قرارًا مستقلًا تحت D26.

نجح [Z4-42](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-42) في 193/193 من اختبارات Angular للورشة والمخزون، مع نجاح البناء. ما زالت نتيجة التصدير المستضاف والطباعة الفعلية وتقييم الأستاذ والاعتماد الخارجي مستقلة.

20 December 2026 · أضيف [Z4-51](QA_EXECUTION_TRACKER.md#z4-51-performance) كقياس محلي استرشادي لإعادة تقييم المخزون. نجحت ثلاث تشغيلات على 10,000 حركة بزمن 44.9–49.9 مللي ثانية. ما زال قياس SQL وAPI والاستضافة والتصدير والطباعة والاعتماد المالي والخارجي مفتوحًا.

20 December 2026 · [Z4-52](QA_EXECUTION_TRACKER.md#z4-52-performance) قاس SQL على 10,000 حركة وسجّل قراءة الاستضافة بعد النشر. نجح القياس المحلي، وظهرت 503 وقراءة بطيئة بعد النشر ثم استقرت القراءة بعد الخمول. فحص الكمبيوتر والهاتف مرّ للعينة. ما زالت سجلات الخادم، p95، التصدير والطباعة والاعتماد المالي والخارجي مفتوحة.

<a id="z4-53-dashboard"></a>
### 20 ديسمبر 2026 · Z4-53 · 503 بعد النشر

اكتمل نشر المواقع التجريبية الخمسة. بعد إضافة إعادة محاولة محدودة لقراءة الاشتراك ورفع مهلة العميل، نجحت 5 قراءات تقرير متتالية وقراءة أخرى بعد خمول 35 ثانية، كلها HTTP 200 دون 503. بقيت أول قراءة باردة عند 32.578 ثانية، لذا تُعد المعالجة ناجحة للعينة مع إبقاء قياس p95 وسجلات الخادم والإقلاع البارد مفتوحة. الاعتماد المالي والخارجي والطباعة والجهاز الفعلي ما زالت مفتوحة.

[تفاصيل Z4-53](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-53) · [حزمة الدليل](evidence/Z4-20261220-53/README.md)

<a id="z4-54-dashboard"></a>
### 20 ديسمبر 2026 · Z4-54 · فحص ما بعد إعادة النشر

اكتمل نشر الـcommit النهائي للمواقع الخمسة. نجح الدخول و3 قراءات مخزون بـHTTP 200 دون 503. بقي زمن القراءة الباردة حوالي 31 ثانية، لذا تستمر متابعة الأداء والاعتماد الخارجي.

[تفاصيل Z4-54](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-54) · [الدليل](evidence/Z4-20261220-54/README.md)

<a id="z5-01"></a>
### 20 ديسمبر 2026 · بداية المرحلة الخامسة

بدأ [فحص 24 مدخلًا](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-01). أظهر اختبار معزول أن حفظ إعدادات الموارد البشرية المختصرة يعيد حقولًا مالية أخرى إلى قيمها الافتراضية. [الإصلاح وإعادة الاختبار](DEFECT_REGISTER.md#z5-01) أولوية قبل تجربة الصرف. نجح 220 من 230 اختبار خلفية و120 من 162 اختبار واجهة، ونجحت ثلاث حالات من أربع في الفحص الإضافي. تبقى [ملاحظات المرحلة الرابعة](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#handoff-5) والاعتمادات المالية والخارجية مفتوحة.

### متابعة المرحلة الخامسة - Z5-02

نجحت إصلاحات إعدادات الرواتب في الاختبارات المعزولة. تبقى دورة الصرف والقيد واختبار SQL Server والاعتماد المالي والخارجي مفتوحة.

### Z5-03 · A12

اكتمل اختبار دورة الصرف المحلية على SQL Express بنتيجة 1/1. لا يعني ذلك اعتمادًا ماليًا أو قبولًا على الاستضافة.

<a id="z5-04"></a>
### 20 ديسمبر 2026 · Z5-04 · شاشة القسائم

نجح [الإصلاح المحلي للطباعة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) للقسائم الـ37 في المقاسين واللغتين. توازن 13 قيدًا مرتبطًا بمسير نوفمبر على الاستضافة. تبقى إعادة الفحص بعد النشر، [تصحيح البيانات التجريبية](DATA_CORRECTION_REGISTER.md#z5-04)، استكمال دورة التشغيل والاعتماد المالي والخارجي مفتوحة.

<a id="z5-05"></a>
### Z5-05 · مطابقة الموظفين والاستحقاقات

[المرحلة الخامسة مفتوحة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05). نجحت 23 حالة محلية، وظهرت الطلبات السبعة بأرصدة غير سالبة. طابقت كشوف الموظفين الـ12 الأستاذ على بيانات التجربة وصافي المديونية صفر للمسير المدفوع. تبقى دورة نهاية الخدمة والتحقق بعد النشر والاعتماد المالي والخارجي. أُغلقت تعرفة يوليو والاستثناءات القديمة في Z5-08.

<a id="z5-06"></a>
### Z5-06 · 20 ديسمبر 2026 · نهاية الخدمة

[المرحلة الخامسة مفتوحة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06). نجح إصلاح [ثلاثة عيوب](DEFECT_REGISTER.md#z5-06) محليًا، منها تداخل راتب لاحق مع خروج بأثر رجعي. لم توجد [تسويات تاريخية](DATA_CORRECTION_REGISTER.md#z5-06) في عينة الاستضافة. تبقى تجربة الدورة المنشورة بصلاحيات محدودة، وفحص الأجهزة والطباعة، وإعادة التحقق بعد النشر، والاعتماد المالي والخارجي. استُغلقت استثناءات يوليو وديسمبر في Z5-08.

<a id="z5-07"></a>
### Z5-07 · دورة الراتب

الدورة المحلية متسقة من البنود إلى القيد والقسيمة والدفع، مع بقاء التحقق المنشور والصلاحيات المحدودة والبيانات التاريخية والاعتماد مفتوحة.

<a id="z5-08"></a>
### Z5-08 · بيانات الديمو

تم تصحيح الحركات القديمة غير المرتبطة ماليًا في قاعدة التجربة. تظل مراجعة النسخة المنشورة والاعتماد مفتوحة.

اختبارات حدود صلاحيات مسير الرواتب المحلية نجحت 9/9. يبقى المستخدم المحدود على النسخة المنشورة مفتوحًا.

<a id="z5-09"></a>
### Z5-09 · توافر الاستضافة

المواقع الخمسة تستجيب في فحوص القراءة. لا تعتبر النتيجة قبولًا للنشر أو اعتمادًا ماليًا.

حُفظت بصمات البناء الحالية في دليل Z5-09. لم يبدأ النشر أو اختبار الحساب المحدود.

## Z5-20261220-11 status

Automated hosted financial reconciliation passed for payroll run 4. Employee totals, accrual voucher, and twelve payment journals are balanced at AED 33,600.00 with zero outstanding. Phase five remains open only for human financial sign-off and physical device/printer verification.

## حالة الانتقال

- المرحلة الخامسة: مغلقة تقنيًا.
- الاعتماد المالي والخارجي: مفتوح كملاحظة مستقلة.
- المرحلة السادسة: بدأت، وأول جولة هي مراجعة جاهزية الإصدار والإعدادات المنشورة.

## حالة المرحلة السادسة

- المرحلة السادسة: مفتوحة لمراجعة 32 مدخلًا ومطابقة التقارير. نتائج Z6-01 إلى Z6-03 فحوص مساندة. راجع [الخطة](PHASE_SIX_PLAN.md).
- بوابات الاستضافة: SSL للموقعين 74 و75، وBackup/Restore المزوّد ما زالت مفتوحة.
- بوابات الجودة: lint وBranch Access تحتاج معالجة أو بيئة اختبار مدعومة قبل Production، بينما Platform Tests نجحت 226/226 بعد إصلاح تجهيز الاختبار.
- الاعتماد المالي والخارجي والطابعة والجهاز الفعلي: مفتوحة كمراجعة بشرية مستقلة.


<a id="z6-20261220-03-dashboard"></a>
### Z6-20261220-03 · إغلاق شريحة الاختبارات المركزة

نجحت 71/71 حالة مركزة بعد إصلاح بيانات fixtures ومسار اختبار المرفقات. أُغلق العائق السابق لهذه الشريحة. يظل تشغيل Branch Access الشامل واختبارات SQL، إضافة إلى بوابات الاستضافة والاعتماد الخارجي، مفتوحًا.

### متابعة 21 ديسمبر 2026

المرحلة السادسة مفتوحة. انتقلت 28 حالة K إلى Open وبقيت 172 حالة K دون تشغيل في سجل المتغيرات. لا تحل هذه الأعداد محل سجلات الدورات التاريخية أعلاه. شملت المراجعة أربعة مداخل أخرى دون K وفُتح 59 رابطًا داخل مجموعة التقارير على المقاسين. تفاصيل الحالات والمخرجات في [سجل الجولة](QA_EXECUTION_TRACKER.md#z6-reports).

نجحت [إعادة الإخفاقات](evidence/Z6-20261220-04/README.md) بمعدل 85/85 وإعادة مجموعة SQL بعد عزل الأقفال بمعدل 15/15. تحقق [فحص المخرجات](evidence/Z6-20261221-05/README.md) من 63 ملف Excel و54 ملف PDF لكل مقاس. لا تعني هذه المؤشرات نجاح التشغيل الشامل على النسخة الأخيرة أو اعتماد الأرقام ماليًا.

نُشرت تغييرات المرحلة السادسة على موقعي الديمو 74 و75 واجتازت [إعادات التقارير](QA_EXECUTION_TRACKER.md#z6-release) على المقاسين. لا يوجد قبول أداء نهائي مع تفاوت زمن الصلاحيات. يظل اعتماد التصنيف المالي والطابعة والجهاز الفعلي مفتوحًا.

تحديث آخر جولة في 21 ديسمبر 2026. أصبح [تشغيل Branch Access الشامل](evidence/Z6-20261221-06/branch-access.json) ناجحًا دون تخطٍّ على النسخة المنشورة. ما زالت المتابعة مطلوبة لزمن الدخول وAngular lint الشامل والاعتماد المستقل.

## المرحلة 6.5 · أداء الدخول في 21 ديسمبر

نُشر تحسين تحميل الواجهة وجرى التحقق من [ملفات الديمو والمقارنة](PHASE_SIX_HALF_STARTUP.md). انخفضت ملفات JavaScript بين الضغط وظهور بيانات اللوحة من 232 إلى 48. لا تُضاف شاشات، ولا يُغلق بهذا القياس القبول المالي أو الخارجي للمرحلة السادسة أو D12.

## المرحلة R · تحويلات الروابط القديمة

اكتمل [التحقق المحلي](PHASE_R_REDIRECTS.md) من 11 مدخلًا و18 تسجيلًا في 21 ديسمبر. نجح [التحقق بعد النشر](PHASE_R_REDIRECTS.md#hosted) على 75. تستمر متابعة استجابات التهيئة المتقطعة. لم تتغير أعداد الشاشات في الخطة أو اعتمادات المراحل السابقة.

## القبول الشامل · لقطة 21 ديسمبر بعد المرحلة R

بدأت [المراجعة الشاملة](FINAL_ACCEPTANCE_REVIEW.md) بتحديث T23 وT24 إلى تحقق جزئي. يضم سجل K الآن 39 صفًا مفتوحًا و161 صفًا بحالة لم يُنفّذ. هذا تعداد حالات السجل الحالي، ويحتاج إلى مطابقة مع أدلة المراحل السابقة قبل اعتباره قائمة أعمال فعلية. تبقى بوابات الملكية والاعتماد المالي والخارجي مفتوحة.

## الانتقال إلى المرحلة السابعة

أُغلقت المرحلة السادسة تقنيًا بعد نجاح Z6-07 للتقارير والخمول المستضاف. انتقلت المراجعة المالية المستقلة والطباعة الفعلية وSSL وBackup/Restore والحساب المحدود إلى [المرحلة السابعة](PHASE_SEVEN_RELEASE_READINESS.md). لا يعني ذلك اعتماد Production.

## المرحلة السابعة · Z7-01

نجح فحص Swagger وOpenAPI وبصمة الواجهة على الديمو. بقي SSL وBackup/Restore والاعتماد المالي والطباعة الفعلية والحساب المحدود مفتوحًا وفق [خطة المرحلة السابعة](PHASE_SEVEN_RELEASE_READINESS.md).

### Z7-02 · الصلاحيات والعزل

نجحت 142 من 142 حالة محددة محليًا. لم يُغلق هذا فحص الحساب محدود الصلاحيات على الاستضافة.

## المرحلة الثامنة · الاعتماد النهائي

أُغلقت المرحلة السابعة تقنيًا، وانتقلت بوابات التوقيع المالي والطباعة الفعلية وSSL وBackup/Restore والحساب المحدود إلى [المرحلة الثامنة](PHASE_EIGHT_FINAL_ACCEPTANCE.md). القرار النهائي ما زال No-Go حتى اكتمال الأدلة.

## المرحلة الثامنة · Z8-01

بدأ Final Acceptance Preflight. نجحت فحوص المواقع والبصمة، وسُجل 503 متقطع على الموقع 10 مع تعافٍ لاحق. القرار الحالي No-Go حتى الاعتمادات الخارجية والمتابعة.

### Z8-02 · تعافي الاشتراكات

استقر الموقع 10 في خمس جولات بعد 503 عابر. يستمر رصد الخدمة واختبار دخول البوابة.

### Z8-03 · متابعة موقع الاشتراكات ودخول البوابة

استقر الموقع 10 في خمس جولات بعد حادث 503 السابق. نجح دخول بوابة الموقع 14 وتحميل لوحة التحكم وتحديث العدادات دون خطأ أو تغيير بيانات. [الدليل](evidence/Z8-20261221-03/README.md). تستمر مراقبة 503 وتبقى الاعتمادات المالية والخارجية مفتوحة.

### Z8-04 · حصر النواقص المتبقية

أكد فحص ثلاث جولات أن TLS للموقعين 74 و75 غير مكتمل، مع استجابة HTTP فقط. أغلقت الأدلة التقنية المتاحة لموقع الاشتراكات والبوابة، وبقيت الاعتمادات المالية والطباعة والنسخ الاحتياطي والحساب المحدود وقرار المالك مفتوحة. [الدليل](evidence/Z8-20261221-04/README.md).

### Z8-05 · إغلاق البوابات التقنية

أُغلقت تقنيًا متابعة 503 ودخول البوابة وتحميل البيانات وفحوص القراءة وبصمة الإصدار. بقيت ستة بنود خارجية أو مالكية مفتوحة، وهي الاعتماد المالي والطباعة وSSL وBackup وRestore والحساب محدود الصلاحيات وقرار Go أو No-Go. [الدليل](evidence/Z8-20261221-05/README.md).

### إغلاق المرحلة الثامنة · 22 ديسمبر 2026

الحالة مغلقة للديمو. يبقى الإنتاج معلقًا بقرار No-Go. يتضمن [سجل المتابعة](PHASE_EIGHT_FINAL_ACCEPTANCE.md#z8-close) ستة بنود مفتوحة تشمل الاعتماد المالي والطباعة الفعلية والشهادات والنسخ والاستعادة وإعادة اختبار الحساب المحدود وقرار المالك. يستمر رصد عودة 503 للموقع 10.
