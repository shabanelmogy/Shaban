# Phase one · Payment and Receipt audit results

| Item | Record |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Latest | [Cycle 12](#cycle-12) · permission retests and data ownership. [Pilot review](#cycle-11). [Mobile and desktop](#cycle-10). [Local samples](VOUCHER_QA_VARIANTS.md) · [Independent review](#review-05). |
| Run | Z1-20261214-01 · 14 December 2026 · Codex · local trial |
| Decision | In progress. The 15 original backend failures passed on retest. [Current findings](DEFECT_REGISTER.md#retest-12) and [independent Finance review](PHASE_ONE_FINANCE_REVIEW_AR.md) remain separate from the local result. |
| Starting point | [Trial exit](PHASE_ZERO_AUDIT_RESULTS.md#trial-exit) · [pilot worksheet](QA_EXECUTION_TRACKER.md#pilot) · [attempts](QA_EXECUTION_TRACKER.md#voucher-runs) · [findings](DEFECT_REGISTER.md#voucher-triage) |
| Scope | T29 and T15, selected R02 controls and related allocation, deposit and reporting checks. Partial evidence for LC24 and LC25. No entire regression pack or wave root accepted here. |
| Candidate | Backend a177d6a8 with existing fixture edits in FiscalYearDateBoundaryTests, PaymentWriteScopeTests and RequiredExecutionBranchMigrationTests. Angular 88c9d3f1 recorded in cycle 01 and exercised in cycles 02–03. |

<a id="setup"></a>
## Isolation and method

Used the existing Debug net10.0 assemblies. SHA-256 prefixes were 46DA66CFF18D for BranchAccess.Tests, 35F163DC81D0 for Business and 2B7B7A0DADE5 for DataAccess. A temporary runner outside the repositories called PaymentService, ReceiptService, BillService, the approval provider, posting dependencies and AccountReportsService with the existing UnitOfWork and SQL provider. It used synthetic request context and permission callbacks. The permission tests below independently exercised action prerequisites. No application or test source, configuration or deployment changed.

- SQL Server LocalDB, QAErp only. Synthetic tenant 47001, actor 1 with approval authority, allowed branch 1 and alternate scope 2. No hosted data, external payments or messaging.
- Each independent fixture ran inside an outer transaction. Reloads cleared the change tracker. SQL observations are before rollback. The runner initially needed an open fiscal status stored as text, request services for the approval provider and an empty detail collection for General Payment. Only the temporary setup changed. Earlier setup errors do not count as passing scenarios.
- After rollback a fresh connection found 0 rows in the 24 checked voucher, source, journal, allocation and supporting tables combined, with 2 fixture users and 3 branches retained. The verification connection had no open transaction. LocalDB was stopped. Identity counters can advance despite rollback. IDs below identify observations only.
- This verifies service behavior within the fixture. It does not establish HTTP routing, interactive role behavior, independent commit recovery or simultaneous request handling.

<a id="posting"></a>
## V03 · Draft, posting and balances

FX03 in EGP at two decimals, open FY 2026. Separate supplier and customer fixtures each started with funding 200 and an open item of 100. Opening and source entries were dated 5 November, vouchers 7 December. P denotes Payment and R Receipt. Account numbers below are synthetic IDs.

| Event | Payment against supplier bill | Receipt against customer invoice |
| --- | --- | --- |
| Draft read, P12 and R12 | One editable row for 60, branch 1. No payment journal. | One editable row for 60, branch 1. One unposted receipt journal. |
| Effective balances at draft | Funding 200, payable 100, applied 0 | Funding 200, receivable 100, applied 0 |
| Approval | JV60 debited supplier 60 and credited funding 60 | JV63 debited funding 60 and credited customer 60 |
| Reload | One active two-line journal, funding 140, signed supplier balance −40, payable 40. Applied 60, payment available 0. | One active two-line journal, funding 260, signed customer balance +40, invoice due 40. Applied 60. |
| Repeat approval and Void with settlement | Both refused with 409. One posting and 60 applied. | Both refused with 409. One posting and 60 applied. |

The approved rows were no longer editable. The account balance and the invoice or bill settlement are separate measures. For example, the later unallocated receipt reduced the customer control balance to 40 while the invoice still showed 100 due.

<a id="methods"></a>
## V04 · Funding route

Each entry gives document / journal, then debit → credit for 60 in branch 1. Each accepted method below produced one balanced posting and one effective application of 60. The six non-cheque pairs left funding at 140 for Payment or 260 for Receipt and the corresponding open amount at 40.

| Method | Payment | Receipt |
| --- | --- | --- |
| Cash | P19 / 101 · 166 → 167 | R18 / 104 · 172 → 171 |
| BankTransfer | P18 / 95 · 156 → 157 | R17 / 98 · 164 → 161 |
| CreditCard | P20 / 107 · 176 → 177 | R19 / 110 · 182 → 181 |
| DebitCard | P22 / 119 · 191 → 192 | R20 / 122 · 197 → 196 |
| Other | P23 / 125 · 201 → 202 | R21 / 128 · 207 → 206 |
| CardRefund | P24 / 131 · 211 → 212 | R22 / 134 · 217 → 216 |
| Cheque | Draft refused with PaymentUseChequeCycle | R23 / 139 · 227 → 226 · OBS-V03 open |

Transfer used the configured method account on Payment, leaving bank 159 untouched. Receipt used the selected bank, leaving method account 162 untouched. The tested enum has no separate Bank method. These checks cover routing only. Card metadata, processor fees, settlement batches, cheque maturity and returns remain separate.

**OBS-V03** · A standalone ContactReceipt accepted an active Cheque method without an instrument and applied 60. Payment redirected the equivalent draft to the cheque cycle. Treasury must confirm whether this receipt route is allowed and when collection should become effective under A07. No duplicate collection was demonstrated.

<a id="controls"></a>
## V05 · Scope, edits and recovery

| Scenario | Observed result |
| --- | --- |
| Alternate branch for P12 and R12 | List count 0, detail inaccessible, approval result 404 NotFound. No effective change. The original scope subsequently approved once. |
| Denied Bill allocation check | Payment approval refused with 403 AuthorizationPermissionPrerequisiteRequired. Draft retained without posting. |
| Missing account mapping after draft | P9 returned 409 PaymentAccountsUnavailable. R9 returned ReceiptCreditAccountMissing without a numeric status in the service result. Neither posted or applied anything. Restoring the mapping gave one posting each, JV47 and JV50. |
| Repeated draft edits | P15 saved two updates with no journal or allocation before approval. After a denied grant check, JV78 posted once for 60 with authorization. Funding was 140, signed payable −40 and amount applied 60. |
| Stale allocation edit | R14 changed planned allocation from 60 to 50. A stale request for 45 returned 409 ReceiptDraftAllocationConflict. JV81 posted gross 60 with 50 applied. |
| Two pending drafts of 60 against 100 | P10 / JV53 and R10 / JV56 consumed 60 first in their respective fixtures. The second approvals returned 409 BillAllocationCapacityChanged and ReceiptReceivableChanged. One effective posting and 60 applied in each. This was sequential. |

<a id="allocation"></a>
## V06 · Allocation after posting

| Test | Before | After reload |
| --- | --- | --- |
| Supplier eligibility, P21 / JV113 | Payment 25, bill 30, eligible manual credit 12. A wrong-control bill and a generated journal were excluded. | Applied 5 + 2. Payment available 18, bill due 25, manual credit available 10. Bills-only access returned one target. A further 19 returned 409 and total applied stayed 7. |
| FX04, P25 / JV142 | Available 100, bill 60, manual credit 40 | Applied 60 + 40, available 0. Journal count stayed at four including fixture entries. Repeat refused with 409. |
| FX04 with pending debit note, P26 / JV148 | Bill due 60 with 10 held, usable 50. Manual credit 40. Payment available 100. | The 60 + 40 request returned 409 PaymentSupplierAllocationCapacityChanged. Applied 0, payment available 100, bill due 60 and manual credit available 40. No partial link or additional journal. |

An earlier request with a missing expected available amount was refused. The successful 5 + 2 request supplied 25. This SQL comparison supports the capacity rules. It does not resolve the original in-memory test or prove every eligibility dimension.

<a id="lifecycle"></a>
## V07 · General vouchers and lifecycle

| Scenario | Observed result |
| --- | --- |
| General Payment P27 | Entered debit 110 and credit 10. Method credit 100, funding 100. Three lines, debit 110 and credit 110. |
| General Receipt R24 | Entered credit 110 and debit 10. Funding debit 100, funding 300. Three lines, debit 110 and credit 110. |
| Invalid General inputs | Zero net and double-sided lines refused on both. Reusing the funding account was blocked at Receipt save and Payment approval. |
| Reject P16 and R15 | Missing reason refused, reasoned rejection accepted, subsequent approval refused with 409. No posted effect. |
| Unapprove P17 and R16 without settlement | Missing reason refused. With reason, funding returned to 200 and controls to their starting values. Reapproval activated the same JV89 and JV92 once. |
| Void P13 / JV66 and R13 / JV69 without settlement | Closing the synthetic original year blocked Void with 409 PaymentPostingBlocked or ReceiptLifecycleBlocked. Reopening inside the fixture allowed Void. The original number checksum matched and the cancelled journal retained its actor and reason. No reversing journal. Repeat refused with 409. |

<a id="reports"></a>
## V08 · Ledger and trial balance

AccountReportsService was queried independently for P29 / JV180 and R25 / JV183 with allocation, and P30 / JV186 and R26 / JV189 without allocation. Each row below describes one fixture at a time. The starting 300 per side comprises 200 opening and 100 source activity.

| State | 5 Nov–7 Dec inclusive Dr / Cr | 7 Dec only Dr / Cr | Funding ledger | Signed control ledger |
| --- | --- | --- | --- | --- |
| Payment approved | 360 / 360 | 60 / 60 | 140 | −40 |
| Receipt approved | 360 / 360 | 60 / 60 | 260 | +40 |
| Unallocated Payment voided | 300 / 300 | 0 / 0 | 200 | −100 |
| Unallocated Receipt voided | 300 / 300 | 0 / 0 | 200 | +100 |

The voided vouchers had zero matching effective ledger movements. The settled vouchers remained protected. Release of an existing settlement before Void still needs a separate run.

<a id="automation"></a>
## V01, V02 and V09 · Automated results and diagnostics

Ran dotnet test on tests/SiGma.BranchAccess.Tests with --no-build --no-restore. V01 selected the classes below by fully qualified name. V02 selected PermissionPrerequisiteTests.Payment_ and PermissionPrerequisiteTests.Receipt_. Across both selections **71 passed, 10 failed, 0 skipped out of 81 tests**. These counts are independent of the 81 business and QA definitions.

| Selection | Passed / run | Evidence |
| --- | --- | --- |
| V01 · Authorization221230VoucherTests, BankReceiptClearingTests, BookingReceiptScopeTests | 3/3, 1/1, 5/5 | selected.trx · SHA-256 prefix 51293DB105B2 |
| CustomerDepositAvailabilityTests, JournalVoucherSaveTests | 11/11, 14/14 | Deposit availability and journal controls only |
| PaymentDirectPurchaseReferenceTests, PaymentMethodOptionsTests, PaymentWriteScopeTests, ReceiptBackendRemediationTests | 4/4, 2/2, 2/2, 8/8 | Reference, method, scope and receipt checks |
| PaymentListTests, PaymentSupplierAllocationTests | 0/9, 0/1 | ENV-V01 and ENV-V02. V01 total 50/60. |
| V02 · Payment and Receipt permission prerequisites | 21/21 | permissions.trx · SHA-256 prefix D67C382C0D5C |

Payment saved actions required View and relevant editor dependencies. Receipt allocation reads were denied without Receivables and allowed with the full prerequisites. A separate temporary check retained GetAllocations and Receivables but omitted View. The action did not run and returned 403.

**V09 · diagnostic only.** The original shared test scope lacked a request branch snapshot. Outside the project, the same test bodies were run with a synthetic scope for user 24, tenant 1007 and branch 10. The nine list cases then passed. The supplier failure changed from NotFound to PaymentSupplierAllocationUnavailable. Non-admin journal ownership uses a keyless projection in BranchScopeRegistry. Provider or fixture parity remains a hypothesis. The [SQL comparison](#allocation) used a different role and cannot close ENV-V02. Neither diagnostic replaces the original results.

<a id="remaining"></a>
## Remaining work after cycle 01

1. Review [ENV-V01, ENV-V02 and OBS-V03](DEFECT_REGISTER.md#voucher-triage). Repeat the unchanged test selection after any separately authorized fixture work. Confirm the cheque rule with Treasury.
2. Complete interactive list, edit, legacy links and approval roles. Reconcile party statements, register, income statement, print and exports against the same dates and movements. Check Arabic layout and mobile separately.
3. Exercise settlement release, linked deposits, advances, staff and payroll ownership, fees, tax, foreign currency, stock and remaining voucher variants. Resolve D06, D14 and D15 where applicable. The remaining wave roots and independent Finance acceptance stay open.

<a id="cycle-02"></a>
## Cycle 02 · 14 December 2026 · Codex

The [follow-up attempts](QA_EXECUTION_TRACKER.md#wave-one-follow-up) used the same source revisions and existing backend binary as cycle 01. No application, configuration or test source changes. Local SQL and headless component tests only. Approval of the whole wave remains open. [Findings and retest owners](DEFECT_REGISTER.md#wave-one-follow-up).

| Run | Selection | Result |
| --- | --- | --- |
| V10 | Original PaymentListTests and PaymentSupplierAllocationTests, unchanged, no build or restore | 0/10. All ten previous failures reproduced. repeat.trx SHA-256 prefix 0B542A43E171. |
| V11 | Additional 33 backend classes | 181/186, five failures. wave.trx CADD1B0D6C72. |
| V12 | PayrollOperationBoundaryTests 9, Authorization181190PayrollBranchScopeTests 8, PartnerCurrencyTests 1 | 18/18. payroll.trx 5D1137AD9D35. |
| V13 | Angular CLI and Karma, Chrome Headless 159 on Windows, 30 spec files | First combined run 312/314. Isolated Debit Note editor 5/5. Same combined selection 314/314 on repeat. |

V21 added 4/4 stock controls, stock.trx D6666D2ADA17. The **208 new backend tests** passed 203 and failed 5. Counting distinct tests once across both cycles gives **274 passed and 15 failed out of 289**. No backend skips. V10, diagnostic probes, UI reruns and SQL observations add no extra passes. No full suite, hosted database review or production conclusion.

<a id="branch-check"></a>
### V14 · Why the ten original tests failed

All ten tests build new in-memory fixtures. PaymentListTests explicitly assigns BranchId 10. PaymentSupplierAllocationTests assigns the same branch to payment, journals, source lines and bills. The shared scope seeds user access. The affected tests call the services before loading the request branch snapshot. Historical company records cannot cause these ten failures. The isolated QAErp baseline also had no prior payments, receipts, bills, cheques or journal lines. This observation does not certify any older hosted rows.

| Diagnostic input | Payment list | Supplier allocation |
| --- | --- | --- |
| Original scope | 0/9. Two salary cases, six purpose cases and one date / petty cash case. | NotFound. No visible payment, journals or lines, seven physical detail rows. |
| Branch 10, ordinary user, same in-memory test bodies | 9/9 including stock filter and inclusive dates | Payment visible, five journals, zero of seven lines visible, no ownership rows. PaymentSupplierAllocationUnavailable. |
| Alternate branch 11 | Separate SQL paging control below | No payment, NotFound. |
| Admin control in memory | No additional list credit | Seven lines, including both source lines. Original assertions passed, including job 66. This is only a diagnostic control. |
| SQL Server, permitted non-admin branch snapshot and no admin role on the allocation read | [Register](#bank-check) | P44 / JV327, both source lines visible, 12/12 total lines, including balanced control entries. Alternate branch returned NotFound. |

PaymentService.Approval.cs loads visible journal lines and requires two matching lines for this payment. BranchScopeRegistry.cs lines 202–222 and 547–560 define the SQL ownership projection and the detail filter. The in-memory provider had zero projected edges. It could load the header in branch 10 but could not supply the journal lines. The SQL comparison used equivalent economic inputs with local tenant 47001 and branch 1. The posting used the pilot approver before switching to the restricted allocation context.

On SQL, 25 was available against a bill of 30 and a manual credit of 12. Allocating 5 and 2 left 18 available, 25 due and 10 manual credit. The booking matched the seeded job 2. Bills-only returned one target. A stale retry returned 409 without increasing 7 applied. The original results stand pending standard fixture repairs. Use a real request scope and a relational ownership projection for the restricted user. Do not widen roles or backfill branch IDs based on these failures.

<a id="cheque-check"></a>
### V15 · Incoming and outgoing cheques

Separate 100 EGP runs used the actual PDCReceivableService for Cheque and PDCReceivable. Each started with a bank balance of 200 and customer debit of 100. Values below are posted balances.

| Event | Bank | Customer | Evidence |
| --- | ---: | ---: | --- |
| Add pending instrument | 200 | 100 | No receipt or journal. Return before clearing refused with PDCReceivableReturnRequiresCleared. |
| Mature | 300 | 0 | Dr bank 100, Cr customer 100. R27 / JV192 and R29 / JV197. Duplicate maturity did not post. |
| Return | 200 | 100 | JV193 and JV198 reversed the original entries once. Duplicate return refused. |
| Resubmit | 200 | 100 | Pending again without a new movement. |
| Mature again | 300 | 0 | R28 / JV194 and R30 / JV199. One net collection per fixture. |

**Discrepancy with A07.** The current instrument service recognizes collection at maturity. A07 expects a cheque-in-hand entry on receipt and transfer to the bank at maturity. These policies produce different interim receivables. Separately, an ordinary ContactReceipt with active Cheque method R31 / JV202 applied 60 directly and left 40 due without creating an instrument. ReceiptService.cs lines 722–760 uses a method account for non-transfers. PaymentMethodService.GetPaymentOptionsAsync excludes Cheque on the outgoing side. The receipt editor uses the general lookup. The service result alone does not establish interactive availability. No double collection was observed. [D17](BUSINESS_RULES_DECISION_REGISTER.md#d17) requires Treasury and Finance to identify the intended owner and recognition point.

Outgoing maturity failed in the original AccountingPartnerTests using account 502 with a BankAndCash type but no matching group hierarchy. AccountSelectionPolicy.Apply requires active group, subgroup, category and reporting classification. Supplying an Asset / CurrentAssets hierarchy in the temporary fixture made the existing 80-unit customer-versus-contact assertions pass. Cancellation and the full A08 sequence remain open.

<a id="funding-check"></a>
### V16 · Funding, advance and deposit

| Variant and source | Recorded outcome |
| --- | --- |
| VQ01 · P41 / JV316 | Customer debit 60 and funding credit 60. Funding 140. With the group link removed, P42 stayed pending, 409 PaymentAccountsUnavailable, no journal and funding 200. |
| VQ03 · P43 / JV324 | Supplier advance 100 posted once. Later Bill allocation of 25 succeeded. Remaining capacity 75 by subtraction. A further 76 was refused with 409. Applied stayed 25. |
| VQ16 · R52 / JV321 | The eligible manual supplier debit was 50. Receipt 30 increased funding to 230 and left 20 in the supplier lookup. |
| VQ18 · R49, R50, R51 / JV301, 304, 307 | Ordinary, advance and loan staff receipts each debited funding 60 and credited the staff account 60. Inactive variants all refused with ReceiptPartyUnavailable. Print and payroll schedules pending. |
| VQ20 · linked cheque deposit | Manual receipt without an agreement refused with ReceiptDepositSourceImmutable. For a synthetic PDC-linked deposit, maturity produced R46 / JV284. Bank 300, liability −100, customer still 100. Alternate branch returned CustomerDepositNotFound. |
| VQ11 · deposit 4 | Refund 40 reduced bank to 260 and liability to −60. A further 61 was refused with CustomerDepositRefundExceedsAvailable. The final 60 restored bank 200 and liability zero. Two refund events, no independent Payment. A later bounce was blocked with ReceiptSettlementSourceLocked. |

Receipt editing from an agreement and opening-balance ownership remain separate from the tested PDC deposit. The allocation and refund controls used service calls inside isolated transactions.

<a id="bank-check"></a>
### V17 · Cash deposits, card batches and paging

Banking checks used separate bank and clearing accounts. For the split cases those accounts started at zero. The fee fixture used a synthetic 0% tax policy and 3% commission. Receipts were approved and unallocated to invoices. No payment processor or live bank was involved.

| Operation | Outcome |
| --- | --- |
| Cash R57 / JV355, deposit 2 | Received 100. A pending deposit reserved 80 without posting. Approval moved 80 to the bank and left 20 cash. Customer control stayed zero. Repeating 80 failed with CashDepositAmountExceedsDue. |
| Cash reversal | Receipt Void blocked during settlement. Voiding the deposit restored cash 100 and bank zero. Receipt Void then succeeded, cash zero and customer 100. The separate full deposit of 100 on R55 was also protected from duplication. |
| Card R58 and R59, batch 2 | Gross 60 + 40. Two pending candidates became zero after draft save. Approval credited clearing 100, debited bank 97 and fee 3. A duplicate batch returned CardTransferReceiptAlreadySettled. The separate R56 single receipt of 100 produced the same net and fee. |
| Card reversal | Voiding the batch restored bank and fee to zero, clearing to 100 and both candidates to the picker. Voiding R58 still returned 409 ReceiptLifecycleBlocked. No new financial effect. See OBS-V04. |
| Payment paging | The controller uses GetManyWithNavigationsAsync. Omitted paging and explicit page 1 returned the same ten IDs 72–63, page 2 returned 62–60, total 13. Alternate branch returned zero. A preliminary call to the lower-level GetManyAsync returned all 13 with no paging and does not represent the public list. |

CardTransactionBankTransferService.LiveSettlementDetails excludes voided headers. ReceiptService.IsCardSettlementRecordedAsync uses BankSettlementQueries.TenantCardSourceLinks, which retains the historical detail link. This explains the two different outcomes after batch Void. Confirm whether the original receipt should stay protected even when it can be selected again. No invoice-allocation release was simulated by deleting links.

<a id="finance-check"></a>
### V18 · Statements and reconciliation

| Case | Ledger and customer statement | Income and trial balance |
| --- | --- | --- |
| P45 / JV333 and R53 / JV336 | Funding 140 and 260 respectively. Supplier −40 and customer +40. Customer ledger and outstanding views both returned 40. | Separate two-month fixtures showed supplier expense 100 or customer revenue 100. The settlement date alone had zero profit or loss. Both trial balances were 360 / 360 across both months and 60 / 60 on 7 December. |
| Unallocated P46 / JV339 and R54 / JV342 | Customer statement changed from 40 to 100 after Void. Original control balances and funding restored. | Trial balances returned to 300 / 300 and 0 / 0. Original expense or revenue remained 100. No new income or expense from Void. |

Dates were 5 November to 7 December 2026 inclusive and 7 December alone. The temporary setup initially lacked report selectors, then the other income root. Both were supplied in the fixture using the system group templates. Account categories and subgroups were stored by enum name. An earlier numeric category failed the liability check. Other setup attempts involved a missing MemberPartner base row for Staff or a synthetic source attached to the wrong party type. Those setup failures were retained separately from the valid runs.

<a id="extended-tests"></a>
### V11–V13 and V19 · Extended coverage and open issues

The V11 selection used the same dotnet test flags and project as V01. Class names below omit the Tests suffix. V12 was independent.

| Backend classes | Passed / run |
| --- | --- |
| AccountCostCenter, AccountHiddenJournalScope, AccountingPartner, AccountReportClosingBoundary | 4/4, 1/1, 17/19, 3/3 |
| BankReferenceWriteBoundary, CardSettlementAggregateWriteScope | 8/8, 11/11 |
| CollectionRefundDetailReport, CollectionRefundReport, CollectionRefundReportPermission, CollectionReport, CollectionReportPermission | 2/3, 5/5, 9/9, 6/6, 9/9 |
| CreditNoteAllocationOwnership, CreditNoteAttachmentAccess, CreditNoteJournal, CreditNoteJournalBuild, CreditNoteList, CreditNoteSettlement, CreditNoteSwagger, CreditNoteTaxCollection | 1/1, 1/1, 1/1, 4/4, 1/1, 8/8, 1/1, 1/1 |
| CustomerCollectionReport, DebitorReconciliationReport | 3/4, 9/9 |
| DocumentApprovalNativeReversal, DocumentApprovalUnapprove, FinancialStatementAuthorization | 7/7, 7/7, 9/9 |
| JournalApprovalRevision, JournalsAndAdjustmentsRegression, JournalVehicleAttribution, LinkAccountsSaveAuthorization | 3/3, 6/7, 2/2, 4/4 |
| PayableChequeEdit, SalesAgreementSettlement, SalesInvoiceAllocationBuilder, SalesInvoiceAllocationIntegration, TaxAdvanceService | 2/2, 10/10, 6/6, 7/7, 13/13 |

- **Approval policy.** AccountingPartnerTests line 217 expected the stale decision to throw. The fixture enabled a policy with zero levels. Diagnostic reload confirmed it posted. SiGmaDbContext.DocumentApprovals.cs lines 334–347 require an active level before enforcing the version. Adding one synthetic level to the temporary fixture made the original stale-version rejection and current-version reapproval assertions pass. This does not establish whether a real policy editor can save an empty chain.
- **Other failures.** The outgoing bank case is described under V15. CollectionRefundDetailReportTests line 120 and CustomerCollectionReportTests line 66 returned no report section for restricted scope. Both initialize access. Temporary instrumentation showed one visible receipt and one payment, but zero visible journal lines out of eight seeded in each report. This is consistent with missing ownership projections. Relational report parity remains unverified. JournalsAndAdjustmentsRegressionTests line 52 returned AccrualsBaseCurrency before the expected missing-account issue despite seeding an active currency. Loading access in a temporary copy changed visible base currencies from zero to one. All original accrual assertions then passed.
- **Payroll, notes and journals.** The payroll-owned 125 payment reached zero outstanding, replay retained its version and void reopened 125. Credit note tests covered branch and opening-balance eligibility, VAT and capacity. Debit note tests covered filters and the previous held-bill control. Journal tests covered allocation ownership, branch, save and reversal. The persisted A05/A06 tax corrections and the A11 rounding boundary remain open.
- **Advance replay.** The saved-payload controls matched a prior 20 allocation without another save and refused changed amounts or targets with 409. A live lost response and a distinct second 20 remain unverified under D15.
- **UI.** The first Angular invocation had an invalid temporary tsconfig path and ran no specs. The corrected selection used the existing test bootstrap with intercepted HTTP, a temporary include list and no source edits. The first full component run measured zero panel height at 400 px in both basic and lines tabs for Debit Note types 0 and 1. The fixture also checks 760 and 1240 px. The isolated retest and combined repeat passed. Keep UI-V01 open until verified on a rendered page. This is component evidence only.

<a id="variant-follow-up"></a>
### V20–V22 · Remaining variant controls

| Variant | Observed result | Boundary |
| --- | --- | --- |
| VQ07 · petty cash | P73 / JV373 debited expense 100 and input tax 5 under a synthetic supplier rate of 5%. Funding fell from 200 to 95. Omitting the supporting reference and date blocked save. Customer P74 / JV378 posted 100 without tax and left 100. | Party switching in the editor pending. |
| VQ10 · inventory | Four StockMovementServiceBoundaryTests passed. The checks covered distinct receipt lines, stock reversal period, a closed job and mixed-currency purchase reporting. | The linked receive 5, issue 2, pay bill sequence and stock reconciliation remain open. |
| VQ19 · advance tax receipt | Standalone customer R63 / JV381 and supplier R64 / JV384 each posted balanced 60 entries. Funding rose to 260 in each independent case. | Source-linked identity, editor changes and register actions pending. |
| VQ22 · approval provenance | R60 was approvable with proven journal ownership, then showed one recorded decision. R61 was initially proven. Sharing its unposted journal with R62 in a synthetic historical fixture set IsLegacyUnproven and removed CanApprove. Approval returned 409 and history stayed empty. | Funding stayed 200, party 100 and effective postings zero on the ambiguous path. |
| VQ26 · FX history | R66 and P76 each reopened for 20 foreign units with 7 December rate 3.75 after an 8 December quote of 3.80. Base equivalents 75 and 76 are arithmetic comparisons. Missing rate and missing preview were separately refused. Foreign allocations were refused. | Approval returned 409 ReceiptLifecycleBlocked and PaymentPostingBlocked. No ledger change. PaymentService.Currency.cs and ReceiptService.Approval.cs restrict posting to base currency. No claim of a posted foreign amount. |
| VQ27 · credit note | Temporary variants of CreditNoteJournalBuildTests exercised CounterReceivable and OnDeliveryNote on gross 105. Both journal builders debited 40 net and 2 tax and credited 42. | Arithmetic remainder 63. No persisted note or supplier debit-note reduction inferred from journal construction. |
| VQ27 · rounding | FinancialNumberPolicy.AllocateProportionally split 100 at two decimals into 33.34, 33.33 and 33.33. Total 100.00. | Equal weights assign the residual to the first greatest weight. The worksheet gives a conditional last-line example. Confirm the applicable owner before grading. |

<a id="isolation-02"></a>
### Recovery and remaining scope

Twelve local SQL logs contained 80 case starts and 80 rollback markers, including setup retries. These are execution attempts, not 80 scenario passes. A fresh connection checked 41 business and fixture tables including journals, instruments, refunds, payment and receipt details, bank batches and lookup tables. Combined remaining rows were zero. LocalDB was stopped. Identity values may advance. Test runners and diagnostics used temporary files outside the application projects. Existing test project edits predated this cycle.

All eleven [wave roots](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md#waves) have at least partial evidence. [Open findings](DEFECT_REGISTER.md#wave-one-follow-up) prevent sign-off. Remaining work includes interactive role and route checks, Arabic and mobile layouts, print and file exports against the same fixtures, bank statement matching, eligible currency posting outside the base-only paths, tax and rounding controls, invoice settlement release, pending voucher variants and Finance review. No changes to the production deferral.

<a id="cycle-03"></a>
## Cycle 03 · 14 December 2026 · Codex

Z1-20261214-03 used the [same local candidate](#setup), SQL Server LocalDB and Chrome Headless 159. The browser ran a temporary copy of Angular with its real templates, translations, styles, paging, workbook writer and print preparation. TestBed supplied view permissions, lookup options and captured service results. It intercepted HTTP. This tests component behavior independently of login, deployed APIs, shell navigation and physical devices. [Attempt index](QA_EXECUTION_TRACKER.md#wave-one-output).

<a id="register-output"></a>
### V23–V25 · Registers, previews and Excel

**V23 · SQL setup.** Use a separate transaction per document type. Save 103 unallocated vouchers for branch 1. Include 1 and 31 December, plus a 30 November control for 9,100. Approve 60 and 40. Approve then void 15.25. Keep the remaining documents pending. Request 1–31 December 2026 in two pages of 100, then repeat the first read under branch 2. Both services returned 100 + 2 distinct documents and zero in branch 2.

| Per register | Pending | Effective approved | Voided | All December rows | Posted funding change |
| --- | ---: | ---: | ---: | ---: | ---: |
| Payment | 99 | 2 | 1 | 102 · 1,156.73 EGP | −100 |
| Receipt | 99 | 2 | 1 | 102 · 1,156.73 EGP | +100 |

Two journals remained effective per transaction. Payment had three generated journals and Receipt had 103 including drafts. The register includes pending and cancelled vouchers. For receipts, require approval and exclude the separate void flag when comparing with posted amounts. The cancelled payment was labelled Canceled / ملغى. The cancelled receipt retained Approved / معتمد with Voided = Yes / نعم.

**V24 · Chrome.** Ran Payment and Receipt in Arabic RTL and English LTR at both 390 × 844 and 1366 × 768 CSS pixels. Re-paged captured data for the initial 15-row grid. Clicked the Excel and preview buttons, replaying the two captured pages for each output. Each preview held all 102 IDs in SQL order with 15 rendered initially. The empty response cleared previous rows. When page two returned a simulated failure, neither output produced a partial result. The controls recovered on retry. The receipt report print action prepared 102 DOM rows and restored 15 after the print event in all four configurations. The print call was intercepted. Physical print, PDF pagination and individual voucher prints remain unverified.

**V25 · Workbooks.** Reopened the actual in-memory Payments.xlsx and Receipts.xlsx files with SheetJS. Each of the eight workbooks contained 102 unique numbers, no missing or reordered vouchers, zero date or amount mismatches and 115,673 piastres. Compared the Data sheet after numeric conversion. Amounts were strings in the sampled cells. Verify native spreadsheet aggregation before assuming numeric cell types. No files were sent to the desktop or the host.

<a id="route-layout"></a>
### V26–V27 · Route and responsive checks

| Check | Observed result | Boundary |
| --- | --- | --- |
| V26 · PILOT-05 | Angular Router followed /Receipt/details/168 to /Receipt/view/168. The real details component requested ID 168 once. | A controlled error ended the detail request. Reading saved fields under a live session remains pending. |
| V27 · U01 | No horizontal overflow at the outer page or dialog. Dialog client and content widths matched at 364 and 1338 px. Table heights were 551–593 px on mobile and 481 px on desktop. | A first host-only run gave a zero-height table inside a 379 px page. With the actual test viewport and host both sized, all eight combinations had usable height. Retest within the full shell. |
| V27 · U03 | Debit Note create, types 0 and 1, basic and lines tabs. All 12 measurements at 400, 760 and 1240 px had nonzero height, matched body height minus 8 px and kept footer separation. At 400 px panes measured 270–356 px. | The temporary probe allowed one render frame on tab change. [UI-V01](DEFECT_REGISTER.md#wave-one-follow-up) stays open for the intermittent failure and device check. |

<a id="trial-output"></a>
### V28 · Trial balance and print preparation

Separate allocated fixtures used a 60 settlement on a 100 source. Each report was captured under branch 1 with leafOnly enabled. Generated TrailBalance.xlsx in Arabic at 390 × 844 and English at 1366 × 768. Each workbook had seven accounts. Compared by account code across beginning balance, debit, credit, net activity and ending balance. **Zero differences in 280 monetary comparisons** across eight workbooks. The print hook saw seven rows each time. Changing the leaf filter prevented a second export of stale results.

| Date range inclusive | Debit and credit per fixture | Supplier control | Customer control |
| --- | ---: | ---: | ---: |
| 5 November – 7 December 2026 | 360 each including opening and source entries | 0 → −40 | 0 → 40 |
| 7 December 2026 only | 60 each | −100 → −40 | 100 → 40 |

The prior activity moved to opening balances on the shorter period. Filter summaries contained both endpoints. Results apply to this trial balance sample. U06 remains open for long multi-page financial reports, statement and income statement output and final print layout.

<a id="branch-reports"></a>
### V29 · Relational check for ENV-V07

Posted two customer receipts and two customer payments through the services in the same transaction. Both customers were companies. Each cash method had an exact link for its branch and category. Read CustomerCollectionReportService and CollectionRefundDetailReportService for December under an ordinary user with one synthetic branch snapshot at a time. Both reads used report effects mode. Branch choices came from each service’s OptionsAsync.

| Scope in order | Customer summary | Detail keys | Net in both | Branch options in both |
| --- | --- | --- | ---: | --- |
| 1 | 100 collected, 10 refunded | payment:186, receipt:175 | 90 | 1 only |
| 2 | 900 collected, 90 refunded | payment:187, receipt:176 | 810 | 2 only |
| 1 again | 100 collected, 10 refunded | payment:186, receipt:175 | 90 | 1 only |

The combined funding movement was 900. Each read contained one customer and two vouchers, with no cross-branch rows or options. The runner supplied branch snapshots directly. User assignment loading and UI role changes require separate checks.

**Setup controls.** Three initial attempts used a Staff discriminator on a Company fixture. ReceiptPartyUnavailable and PaymentPartyPurposeMismatch persisted after changing the temporary branch assignment or reversing test order. Using Company with a branch 2 method still linked to branch 1 produced ReceiptCreditAccountMissing and PaymentAccountsUnavailable. Payment saved a draft but did not post. Correcting the method link to branch 2 in the fixture gave the results above. See LinkAccountLookup.cs lines 190–194. This is a concrete example of incomplete reference setup preventing posting. It does not establish a fault in historical records. [The original ten test failures](#branch-check) use fresh in-memory data. These two additional report failures now have a positive SQL comparison. Keep the original tests open pending a normal rerun.

<a id="isolation-03"></a>
### Evidence limits and recovery

- Chrome component runs passed 9/9 and 10/10. The first four register checks were repeated in the expanded matrix and carry no additional credit. The 19 diagnostics are separate from the earlier Angular 314/314 retry and backend 274/289 results. Setup-only stops included a temporary dependency path issue corrected with preserve-symlinks and a compiler import issue before report execution.
- Nine local SQL transactions covered two register fixtures, two trial balance fixtures and five report attempts. All rolled back. A new connection found zero combined rows in the same 41 business and fixture tables. The single original UserBranchAccess assignment remained on branch 1 with view and transact enabled. Identity counters may advance. The dedicated LocalDB instance was stopped. No hosted data was read or changed in this cycle.
- Only documentation changed in the repositories during this cycle. Temporary runners and synthetic outputs stayed outside them. [Open findings](DEFECT_REGISTER.md#wave-one-follow-up) include cheque recognition D17 and card cancellation D18. Wave one remains open. Further work includes live role and shell checks, individual voucher prints, allocation and bank matching, legacy and payroll filters, and Finance sign-off.

<a id="cycle-04"></a>
## Cycle 04 · Cheques, bank settlements and voucher variants

Z1-20261215-04 · 14–15 December 2026, Cairo · Codex · [attempts](QA_EXECUTION_TRACKER.md#wave-one-banking) · [findings](DEFECT_REGISTER.md#banking-review). Same [candidate and local SQL guard](#setup). Amounts below are synthetic. Tests exercised services in isolated transactions, an in-memory payable fixture and Angular components in Chrome Headless. No hosted customer session, processor or external bank statement was involved.

<a id="cheque-dates"></a>
### V30–V32 · Cheque dates and transitions

**V30 · Incoming.** On a customer debit of 100 and bank balance of 200, pending Cheque and PDCReceivable instruments had no posted entry. A different branch received 404. Closing the year prevented maturity. Reopening allowed one receipt, Dr bank 100 and Cr customer 100. Direct receipt Void returned 409 and CanVoid was false. A return before the original journal date was rejected. A closed year also blocked the return. Both period checks raised JournalPostingException at service level and left the balances unchanged. The HTTP mapping was outside this run.

Returning the instrument once restored bank 200 and customer debit 100. A repeated return was refused. Resubmission and a second maturity left one live receipt out of two and no unbalanced journals. The sequences were JV583 → 584 → 585 and JV588 → 589 → 590. In the separate 100 + 40 bulk control, a missing ID and an inaccessible branch stopped the selection. Repeating an ID within a valid selection produced only two receipts. Mixing cleared and pending instruments left the pending one untouched. After both cleared, returning just 100 left bank 240 and customer debit 60. [D17](BUSINESS_RULES_DECISION_REGISTER.md#d17) remains unresolved because the independent receipt path can post on approval while pending instruments post only on maturity.

**V31 · Outgoing.** Five independent in-memory cases used the classified bank account from [V15](#cheque-check) and the actual payable service. Cancellation of a pending 100 left zero journals. A repeated cancellation and subsequent maturity failed. Single and bulk clearance on 20 November for a cheque dated 15 November each posted one journal with Dr customer 601 on account 501 and Cr bank 502 for 100. Duplicate maturity and cancellation after clearing both failed. The instrument pointed to PaymentJournalVoucherId and no separate Payment row appeared. This fixture uses an open-period stub and ignores provider transactions. Supplier clearing, concurrency and the intended document owner still need verification.

**V32 · Reproduced date discrepancy.** Each row below used a fresh pending instrument. An early date was accepted even though the instrument itself was dated later. Hold T32 and T33 acceptance pending [D19](BUSINESS_RULES_DECISION_REGISTER.md#d19).

| Layer and path | Instrument date | Requested maturity | Observed |
| --- | --- | --- | --- |
| SQL · Cheque and PDCReceivable, single and bulk | 5 December 2026 | 4 December | All four recorded maturity, receipt and journal on 4 December. Bank 200 → 300 and customer debit 100 → 0. |
| In-memory · payable, single and bulk | 15 November 2026 | 14 November | Both cleared with the earlier date and one balanced journal each. |
| Angular · both directions, single and bulk | 5 December 2026 | 4 or 7 December | All four dialogs sent the early date to the intercepted service. Valid 7 December controls also sent. Missing dates stopped all requests. |

The eight Chrome checks verified the observed request payloads. Four captured the disputed early date. They confer no business pass for date eligibility. The incoming service checks dates against the instrument for deposits in ResolveMaturityTargetAsync. The ordinary paths tested above did not enforce that comparison. Keep this separate from the recognition point in D17.

<a id="sale-return"></a>
### V33 · Returned cheque and sales installments

A local Delivered sale carried two installments of 50. Read the due installment report with paid rows included. For the comparison cases, the fixture set Closed only after checking full coverage. The full invoice, delivery and CloseAsync sequence was not exercised.

| Case | Before reversal | After reversal |
| --- | --- | --- |
| Ordinary instrument 21 / R208, customer only | No SalesAgreementId. Customer control cleared, installments still due 100. | Return restored customer debit 100. Sale remained Delivered and installments due 100. |
| Instrument 22 / R209, synthetic historical link | Set SalesAgreementId directly on the matured receipt and seeded Closed. Report paid 100, due 0. | Return restored the customer debit once. Report paid 0, due 100 across two rows. Sale remained Closed. A repeated return failed. |
| R210, ordinary receipt with cheque method and explicit sales link | Approved through ReceiptService. Paid 100, due 0. Seeded Closed. | Receipt Void restored customer debit 100 and due 100. The sale reopened to Delivered. |

PDCReceivableService.CreateReceipt copies AgreementId. The model has a separate SalesAgreementId for sales. ReturnChequeCoreAsync voids the receipt directly. ReceiptService.Void invokes ReopenClosedAgreementAsync. No supported way to create the historical link was established here. Keep VQ24 open and check the eligibility of that relationship before any repair or migration. The sample does not establish that hosted data has this shape.

<a id="card-replay"></a>
### V34 · Card reversal and re-settlement

Two independent cases used approved gross receipts of 60 and 40, 3% commission and a 0% batch tax setting. Batches 3 and 5 reserved both receipts while pending. Repeated settlement failed. Approval debited bank 97 and fee 3 and credited clearing 100. Voiding restored clearing 100, bank 0 and fee 0. Both receipts reappeared. The other branch had no eligible receipts.

- Restoring batch 3 without a replacement succeeded and blocked duplicate settlement. Voiding it again released both candidates.
- Replacement batches 4 and 6 were accepted after release. Restoring either previous batch failed with CardTransferReceiptAlreadySettled both during replacement draft and after approval. Each run had only one effective settlement, four retained detail links and no unbalanced journal.
- After voiding each replacement, both candidates returned. Receipt Void still failed with 409 ReceiptLifecycleBlocked. The first release also returned CanVoid and CanEdit false. The cash control allowed source Void after release.

LiveSettlementDetails excludes voided batches. TenantCardSourceLinks preserves history for receipt actions. [D18](BUSINESS_RULES_DECISION_REGISTER.md#d18) concerns eligibility for source cancellation after the final release. No duplicate posting was observed.

<a id="bank-match"></a>
### V35–V36 · Bank reconciliation and card amount snapshots

**V35.** Completed six local reconciliations using AccountReportsService, the posted detail IDs and synthetic closing amounts dated 7 December. Each exact match gave difference zero and no remaining lines. One cent above target, duplicate selection and repeat matching were rejected. An active match blocked settlement Void with 409 BankSettlementReconciliationLocked. Voiding the reconciliation returned the rows. Voiding the settlement then left zero ledger balance and zero eligible lines. The old statement value remained as the difference when queried again.

| Reconciliation IDs | Source | Statement | Matched debits | Result |
| --- | --- | ---: | ---: | --- |
| 1, 5 | Card, 0% batch tax | 97.00 | 2 | 97.00 matched each |
| 2, 4, 6 | Card, 5% batch tax | 96.85 | 2 | 96.85 matched each |
| 3 | Cash deposit 80 on 100 | 80.00 | 1 | Cash 20, bank 80. After release and cancellation, R200 could be voided. |

**V36.** In the final two card runs the configured commission changed from 3% to 6% after approval of the receipts. Both pending candidates still displayed 3%. The batch inputs explicitly used 3%. Receipt gross remained 100, commission 3, tax 0.15 and net 96.85. Checked the posted lines in integer cents.

| Configured batch tax | Bank debit | Fee debit | Tax debit | Clearing credit | Bank less receipt net |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0% | 97.00 | 3.00 | 0.00 | 100.00 | +0.15 |
| 5% | 96.85 | 3.00 | 0.15 | 100.00 | 0.00 |

ReceiptService.cs passes 5m to CalculateCardFinancials. The transfer service obtains the configured rate from the journal resolver. The zero-rate A09 settlement matched 97 exactly once, meeting the narrow VQ23 scenario. The snapshot discrepancy remains open under [D20](BUSINESS_RULES_DECISION_REGISTER.md#d20). Neither synthetic rate defines a tax policy for deployment.

<a id="voucher-variants-04"></a>
### V37–V38 · Editors and posting lines

| Variant | Inputs and observed outcome | Local result |
| --- | --- | --- |
| VQ06 | Transfer P190 retained bank 182 on draft and approval. Method account 1125 moved by −60. Bank account 1127 stayed zero. Credit and debit card samples P191 and P192 retained synthetic reference, last four digits and May 2028 expiry with no bank ID. The editor restored card metadata on edit. Switching transfer → card cleared the bank. Returning to transfer cleared card fields. | Pass |
| VQ07 | The editor showed 5 tax on 100 and 10 on 200 for the 5% supplier. Changing supplier refreshed the rate. Changing supplier / customer role in either direction cleared party, amount, account and job. Combined with [V20](#variant-follow-up), including missing supporting details. | Pass |
| VQ08 | General P188 had no header party. Staff P189 retained employee 179. Both preserved ordered debit 110 and credit 10, with no draft journal. Approval credited the method 100 in one three-line balanced journal. Zero net and double-sided lines failed for each purpose. | Pass |
| VQ17 | R203 retained credit 110 followed by debit 10 on draft and approval. One unposted journal before approval, one effective journal afterwards. Method debit 100, total debits and credits 110 each. Zero net, double-sided and collection-account reuse attempts failed. | Pass |

The four editor checks used a temporary Angular test copy with stubbed lookup and detail responses. The petty cash role change emitted NG0956 about DOM recreation. This does not measure performance. The SQL reads and UI checks ran separately.

<a id="allocation-04"></a>
### V39 · Supplier allocation eligibility

P193 had 25 available, a bill due 30 and a manual credit of 12. A non-admin branch 1 snapshot exposed both targets. Branch 2 could not read the payment. Each negative save requested a valid bill portion of 5 together with a second portion of 2.

| Control | Read and save result |
| --- | --- |
| Bills only, journals only, neither | One, one and zero targets respectively. All mixed saves returned 403. No allocation. |
| Generated journal | Excluded from the two valid targets. A direct attempt returned 409. |
| Different supplier, wrong control account, different currency, other branch | Changed one property at a time on the temporary manual target. Each left only the bill visible. Every mixed save returned 409 with zero applied. |
| Restore valid data | One application of 5 + 2. Reload showed available 18, bill due 25, manual credit 10. Replaying the old available amount of 25 returned 409. Applied total remained 7. |

VQ05 passed for service-level eligibility and atomic allocation. These grant switches are service arguments. HTTP policy and action visibility remain separate under VQ13.

<a id="job-04"></a>
### V40 · Direct job purchase

P194 / JV686 preserved 2.5 units at 40 with the selected item, stock unit and job 4. The pending snapshot held 100 with no effective posting. Approval debited the job expense 100 and Tax Paid 5, credited the method 105 and moved funding from 200 to 95. No GRN, receipt link or bill allocation appeared. P196 repeated the operation and StockBranchBalanceReader returned zero for the item in branch 1 before save, at draft and after approval.

An already cancelled job failed at save with 409. P195 saved against an open job but approval returned 409 PaymentStockPurchaseJobInvalid after cancellation. No journal was created. Another branch’s job was unavailable. VQ09 passed locally. This does not exercise the inventory receipt and issue cycle in VQ10.

<a id="history-04"></a>
### V41 · Approval and cancellation evidence

| Separate fixtures | Observed after reload |
| --- | --- |
| P197 and R211 · draft and reject | Payment accepted two edits. Receipt retained 50 after a stale edit returned 409. Both required a rejection reason. Each stored one decision with its reason. Subsequent approval was blocked. |
| P198 and R212 · no settlement | Closing the year blocked unapproval with 409. Opening it and omitting the reason still failed. With a reason, balances returned to baseline and history grew from one to two. Reapproval reused the journal and added a third decision. Funding was 140 for Payment and 260 for Receipt. |
| P199 and R213 · Void | Both blocked Void during closure. After reopening, each retained its original journal, number checksum, actor and Void reason. One cancelled journal, zero active effects, funding 200, no extra approval decision. Repeated Void returned 409. |
| P200 and R214 · allocated 60 | The active allocation blocked unapproval before and after reopening. Each retained one decision, one effective journal, 60 allocated and 40 outstanding. |

The cash release control in [V35](#bank-match) succeeded. VQ25 remains open for eligible bill and invoice allocation release followed by cancellation. No link was removed manually to simulate a business release.

<a id="isolation-04"></a>
### Recovery and outstanding work

Twelve local SQL logs contained 51 scenario starts and 51 rollback markers. These include setup attempts. Two first-pass period checks stopped at the expected service exception before the remaining assertions. A first cash attempt stopped on a diagnostic reading a null card field. Reruns handled both in the temporary runners. Missing test numbering and an untyped browser capture were corrected outside the repositories. The final read checked 51 tables including bank matches, scheduled payments, posting lines, goods receipts, items and units. Combined remaining rows were zero. LocalDB was stopped. Identity values may advance.

The 12 Chrome checks and five in-memory outgoing cases are separate from the original automated selections. The original backend count stays 274/289. The [variant ledger](VOUCHER_QA_VARIANTS.md) now records 15 scoped passes and 13 open variants. No wave root, business policy or production rollout is approved. Remaining work includes full-session roles and printing, settlement release, linked stock and payroll flows, currency and rounding decisions, request identity, the historical sale relationship and Finance review of [D17–D20](BUSINESS_RULES_DECISION_REGISTER.md#d17). Application code, test projects and hosted records were untouched in this cycle.

<a id="cycle-05"></a>
## Z1-20261215-05 · authorized fixes and verification

On 15 December the owner requested fixes through the end of phase one. The owner explicitly permits same-day or later cheque execution and delegated D17, D18 and D20. Use the existing PDC register with bank posting only on collection, block independent cheque funding, protect active settlements and matching, retain cancelled history, and calculate new commission estimates with the configured tax policy. Saved historical amounts remain intact. See [additional samples](#variants-05) and [review requirements](#review-05).

| Concern | Book | Reference | Shared owner | Target |
| --- | --- | --- | --- | --- |
| Lists, allocations and restricted reports | BE9, Master 4 | ErpApprovalProviderTestScope, BranchRelationalReadTests | CurrentAccessService and BranchScopeRegistry | Load the real request scope and exercise SQL ownership. Preserve the negative controls. |
| Financial effects | BE15/01 and BE15/02 | InvoiceService, PDCReceivableService and CardTransactionBankTransferService | Source services, voucher helper and reconciliation queries | Validate before mutation, keep one atomic effect, preserve branch and period gates. |
| Action dates and receipt inputs | UI8, UI9, UI22 | Cheque action dialogs and Receipt editor | Existing typed dialogs, validation and translation owners | Same rule in both languages, individual and bulk. |
| Journal account overlay test | UI8, UI22 | JournalVoucherDComponent stacked toolbar spec | Editable collection table | Stabilize the desktop fixture before comparing field and overlay widths. Preserve both assertions. |
| Debit Note responsive regression | UI8, UI22 | V27 render-frame probe | Debit Note editor component test | Wait one animation frame after tab changes, then retain the original width, height and separation assertions. |
| Posting center validation | BE15/01, Master 7 | CostCenterService, OpeningBalanceCostCenterService | JournalVoucherResolver | Resolve defaults before validating active centers on new entries and recheck approval. Preserve historical reversal and closing behavior. No new setting precedence. |

### V42 · fixture corrections and regression

Local working copies on the recorded candidate. The previous read-only constraint was lifted for phase-one fixes. No hosted connection, deployment, migration or change to customer records. The original failures in cycles 01–02 remain in the history.

- Loaded CurrentAccessService before list, accrual and allocation reads. Restricted journal ownership now runs against SQLite in memory for the supplier allocation and two collection reports. Sparse test tables use mapped columns and generated version bytes. They do not simulate SQL Server constraints. Assertions still exclude the hidden branch and require 25 less 7 available as 18.
- Supplied a reviewer for the enabled approval policy and the missing active current-asset hierarchy for the bank account. No production authorization filter changed. The first focused run passed 40 of 43. Three failed at SQLite version generation. An overlapping rebuild encountered the test host file lock. The corrected focused run passed 6 of 6.
- Reran the methods from selected, permissions, wave, payroll and stock TRX files. **290/290 passed**, no skips. The extra case exercises the receipt selector with PaymentMethod.Lookup. SHA-256 prefix 53FC9A588FB3. After the agreement change and incoming date message, the affected subset passed **28/28**. These reruns are not cumulative.
- Angular compilation against every spec encountered unrelated fixture errors including BalanceSheet and login. Repeated the scoped Karma selection with receipt context, reference cache and cheque validator coverage. **334/334 passed** in Chrome Headless 159, log prefix 2B703BD6BBFB. The temporary test config used a workspace-relative path. These counts do not certify the unrelated spec tree.

### V43 · D17, D19 and returned sales

The incoming register records the instrument pending without a bank posting. Collection creates the receipt and one journal. The receipt-only selector excludes cheques and the write path refuses direct cheque funding with ReceiptChequeRequiresPDC. The comparison attempt created zero receipts and zero journals. Historical labels remain readable. There is no new interim-account posting.

Both incoming method variants refused earlier dates individually and in bulk. Incoming same-day execution succeeded in both modes. A mixed selection with a future cheque left both pending with zero receipts and zero journals, including on retry. Outgoing early single and bulk attempts left zero journals. Later execution posted a single balanced 100 journal and did not create an ordinary Payment. Twelve additional Chrome dialog checks covered day 4, 5 and 7 for a day-5 cheque on both sides in both modes. Blank and early values sent no request. Same-day and later requests preserved the calendar date. These used real component templates and mocked services.

VQ24 repeated the linked-sale control using a synthetic persisted receipt link. Before return, Closed with 100 paid and zero due. After return, Delivered with zero paid and 100 due on two installments. Funding fell from 300 to 200 and the party balance rose from zero to 100. The unlinked control remained Delivered without a fabricated sale link. Receipt cancellation and cheque return share the effective-receipt calculation and take the sales lock before the allocation lock. Historical fixture coverage does not establish a new link-creation workflow.

### V44 · D18 and D20

Two receipts of 60 and 40 and a 3% fee yielded 3 commission. At zero tax the receipt estimates and settlement both netted 97. At 5% the tax was 0.15 and net 96.85. Both bank matches had zero difference. The match locked the settlement until reconciliation was released. The receipt takes the configured rate on calculation and retains its saved estimate on approval. The batch keeps its own saved rate and final net. No historical values were rewritten.

Both draft and posted card batches blocked receipt Void. After release, Void was available while Edit stayed unavailable. Restoration before receipt cancellation worked. An overlapping draft or posted replacement blocked restoration. After the final release the source could be voided. Reinstating a batch linked to the voided source returned BankSettlementSourceUnavailable. Four historical links remained in the replacement case. No unbalanced journal. Checks ran on guarded local SQL with rollback.

### V45 · VQ26 and VQ28

Created a second Receipt and Payment draft for 20 at 3.80 after reopening the saved 3.75 snapshot. Both pairs yielded 75 and 76 from the persisted quotes. Both foreign approvals were blocked with 409, as required by the base-currency posting contract. No foreign journal was posted.

Suppressed the first service response after saving a 20 allocation on a funded 100 advance against a 100 invoice. Cleared tracking and reconciled the SQL rows. One bridge left 80 on each side. Repeating the same RequestId and payload succeeded without a second bridge. Changing the amount to 21 under that identity returned 409 and kept 80. A fresh identity for the next deliberate 20 yielded two bridges and 60 remaining on each side. Zero unbalanced journals. Log prefix 97928D29D85B. The service test used an outer rollback transaction. A process crash, network fault and independent post-commit reconnect were not exercised.

<a id="variants-05"></a>
### V46 · Inventory and supplier settlement

VQ10 used synthetic approved inventory records and the stock report service. Receiving five and issuing two for the job produced three remaining. Approving and allocating Payment 217 for the full 100 cleared the eligible supplier bill. The report still showed three, one receipt of goods and one issue. A historical GRN-only draft (218) returned 409 PaymentDraftInvalid on approval. No second movement or journal. This checks the accounting boundary with seeded inventory, not the complete warehouse entry workflow.

### V47 · Payment register, payroll and outputs

VQ12 and VQ14 combined the payroll posting and cancellation in [V12](#extended-tests) with two PAY-71 states for 100 in branch 10, run 91 and journal 61. Payroll-owned active and voided states followed payroll status through filtering, paging and both workbook reads. Ordinary payment mutation remained unavailable. With 13 payment rows the default and explicit first ten returned the same ordered IDs 216 through 207. Full output had 13. Stock-only contained 205 and 204. Excluding voids retained 204 with its historical Funding label after method disablement.

Two payroll workbook checks and 21 additional component checks passed in Chrome. The latter covered six payment and three receipt workbook comparisons and twelve bilingual receipt print views in V49. The harness used captured synthetic rows and real components with intercepted services. Workbook comparisons read SheetJS output, including projected receipt export rows. Printing exercised the template, print invocation and afterprint handler. No printer, download destination or authenticated browser session was tested by this harness.

### V48 · Missing grants and receipt reads

VQ13 and VQ21 covered Payment.View separately from edit, delete, approval and void. Removed five required reference grants one by one for create and update. For receipt allocations, removed Receipt.View, Receipt.GetAllocations and Receipt.Receivables individually. A first test assumed one denial type. The action gate returns ForbidResult while the lookup checks return a status response. Assertions now distinguish the two and check that denied service calls never execute. The selection passed 12/12 including branch controls.

On a credit of 100 with four links of 10 (approved, pending, rejected and voided), only 10 counted and 90 remained. Searching SALE100 with and without surrounding spaces returned 243 and 242 in order. Unmatched input returned zero. V47 compared the corresponding output rows.

### V49 · Staff, advances and deposits

- VQ18. Staff, staff advance and staff loan receipts 238–240 each posted 60 against the linked staff account with distinct types 2, 8 and 9. No customer document links or payroll installments. See the [inactive control](#funding-check).
- VQ19. Customer 241, supplier 246 and agreement-linked customer 247 used Advance Tax Receipt type 4. Changing the source party was refused with ReceiptSalesAgreementCustomerMismatch and zero documents or journals. Only the linked case retained one agreement. Component cases cleared obsolete fields on role change, restored supplier role and hid allocation actions for pending and approved advances. V47 checked the three staff and three advance layouts in both languages.
- VQ20. Branch 1 returned linked receipt 248 for 60 and an unlinked opening amount of 37. Branch 2 returned zero and a wrong-branch approval returned 404. Reopening in branch 1 returned both rows without a second journal. The receipt owns approval. Covered manual exclusion and permission-dependent navigation alongside the [cheque-mediated deposit](#funding-check).

### V50 · Corrections, rounding and release

VQ27 used native note creation and approval with synthetic original documents of 105 including 5 tax. A correction of 42 comprised 40 base and 2 tax. Debit note 3 (JV862) changed payable −105 to −63 and input tax 5 to 3. Credit note 4 (JV865) changed receivable 105 to 63 and output tax −5 to −3. A repeated post was refused. FinancialNumberPolicy.AllocateProportionally assigned the residual to the first greatest weight. At equal weights it produced 33.34, 33.33 and 33.33, total 100.00. The earlier last-line example was conditional. Independent policy review remains pending.

VQ25 combines [ordinary lifecycle](#history-04), [cash release](#bank-match), [card release](#cycle-05) and these two note cancellations. Missing reason and closed period preserved the 42 allocation. A permitted Void cancelled the source and its original journal, released 42 to zero and restored both original balances and taxes. Three journals remained in each fixture. Repeat returned 409. A first diagnostic omitted detail-level targets. The repeat joined both target forms and confirmed 42 before cancellation and zero after it. No manual link deletion. No generic release command was identified for ordinary settled supplier payments or customer receipts. Those sources stay protected. Release evidence applies only to the owning operations actually exercised.

<a id="centers-05"></a>
### V51 · Cost centers

The first eight SQL exercises found a defect. JournalVoucherResolver validated references before applying account defaults, and existence alone allowed an inactive center. Payments and receipts both posted against disabled defaults. New journal saves now resolve defaults before validating active centers. Approval rechecks them. Historical reversal and closing paths retain existence checks. No change to the priority of settings, per the owner's 15 December instruction on [D06](BUSINESS_RULES_DECISION_REGISTER.md#d06).

| Guarded SQL repeat | Payment for 60 | Receipt for 60 |
| --- | --- | --- |
| General switches on, control account optional | 223 approved without center, payable 40 | 253 approved without center, receivable 40 |
| Account requires center but none available | Approval blocked, 409 | Draft blocked, 409 |
| Required with active default | 225 approved with center 5, payable 40 | 255 approved with center 6, receivable 40 |
| Default already inactive | Approval blocked, 409 | Draft blocked, 409 |
| Center disabled between draft and approval | Approval blocked, 409 | Approval blocked, 409, prior draft journal unposted |

Blocked rows kept party balances at 100 in magnitude with zero effective funding change. Failed receipt creation exposed a staged source inside the runner's outer transaction before rollback, with no journal. The service rolls back its own transaction when it owns one. These probes do not demonstrate a separate committed request. The disabled, directly selected center and the disabled, inherited center were also refused by two resolver tests. Purchase bill comparison and expense reporting in T19 are still open. The owner deferred precedence, not the active-center guard.

<a id="review-05"></a>
### V52 · Reconciliation worksheet for independent review

The 28 [local variants](VOUCHER_QA_VARIANTS.md) now have passing samples. The nine [pilot rows](QA_EXECUTION_TRACKER.md#pilot) still require review against the applicable operations. The following evidence maps the eleven [wave roots](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) to their owners. The numbers come from separate fixtures, not one shared set of books.

| Root and pilot rows | Evidence ready for review | Remaining verification |
| --- | --- | --- |
| Payment · 01–04 | [P12 / JV60](#posting), [six methods](#methods), [P9 and branch controls](#controls), [V46–V48](#variants-05), [V51](#centers-05) | Check effective roles, historical labels and source account IDs in the signed build. D06 precedence deferred. |
| Receipt · 05–06 | [R12 / JV63](#posting), [R14 stale edit](#controls), [redirect](#route-layout), [V48–V49](#variants-05) | Verify saved values after redirect in an authenticated session with each relevant role. |
| CustomerDeposit · 07 | [R46](#funding-check), [R248](#variants-05) | Confirm linked editor and opening-only behavior in the target tenant. |
| Payment and Receipt · 08 | [Void and audit history](#history-04), [release](#bank-match), [V44](#cycle-05), [V50](#variants-05) | Check protected allocations by source. Do not assume a generic unallocation command. |
| Payment and Receipt · 09 | [Customer and ledger](#finance-check), [register](#register-output), [two periods](#trial-output). Debit and credit 360 each for both months, 60 each for 7 December. 280 monetary comparisons with zero differences. | Verify remaining party statement outputs, physical print or PDF pagination, and sign the account reconciliation. |
| CreditNote and DebitNote | [V50](#variants-05) · 105 → 63 → 105 | Confirm tax signs, source release and residual policy. Repeat both tab layouts on target devices. |
| PDCReceivable and PDCPayable | [Clearance and return](#cheque-dates), [V43](#cycle-05) | Check historical sale linkage, supplier account mapping and concurrent actions on the target provider. |
| CardTransactionBankTransfer and CashDeposit | [Matching](#bank-match), [V44](#cycle-05) | Verify gross, fee, tax, bank amount and cancellation against the independent statement. |
| JournalVoucher | [Period and output](#trial-output), [active centers](#centers-05) | Reconcile historical centers and account-level rules with the finance reviewer. |
| SalaryVoucher | [V12](#extended-tests), [V47](#variants-05) | Check the payroll owner's active and cancelled examples in the target role. |

G6 is open. No business reviewer or independent QA approver signed this worksheet. An authenticated trial rerun of the changed build, actual device/print coverage, agreed workload limits and independent recovery checks are distinct from this local execution. See [acceptance and counting rules](QA_ACCEPTANCE_CRITERIA.md). No operation coverage percentage is asserted.

#### Regression, supplier clearance and isolation

- Backend. The refreshed 290-case selection passed with no skips. It includes the repaired payment method fixture with both required settings strings. After the center fix 6 focused and 66 related tests passed, including selected and inherited inactive centers, account rules, journals, closing reports, reversals, unapproval and posting. There are **292 distinct test names** across the three overlapping result files. Only the affected selections were rerun after the center change.
- Browser. After adding three card estimate checks, one 337-case run showed an account input width of 73 instead of 76. Fixed the desktop table width and settled the initial render before measuring. The test still requires a positive, unchanged field width and the original overlay minimum. The next run passed 337/337. After synchronizing the Debit Note tab measurement with a render frame, the final run passed 337/337 again. The launcher reported slow Chrome cleanup after success. No matching headless Karma process remained on inspection. The three bilingual guide sources parsed without TypeScript diagnostics.
- Supplier-side clearance. Seven independent in-memory supplier cases used an open period and a stub party account lookup. Early single and bulk actions and retries left zero journals. On 15 November (same day) or 20 November, single and bulk each debited supplier 601 on account 501 and credited bank 502 by 100 exactly once. No ordinary Payment. Repeating clearance or cancelling after clearance was rejected. Cancelling while pending created no journal and prevented subsequent clearance. This does not test a live supplier mapping.
- Recovery. Counted 68 SQL starts and 68 rollback markers across 16 logs including setup attempts. A malformed argument list in the first sales runner counted 12 starts and earned no evidence credit. The final partition inventory on the 440-table isolated QAErp database showed only branch, access, user, localization, audit and error tables populated. The most recent audit and error entries predate cycle 05. The 19 named voucher, account, stock and source tables in the final check totaled zero rows. Stopped the dedicated LocalDB instance and confirmed Stopped. Identity counters may advance. No hosted changes, schema migration, deployment or commit.

Temporary evidence fingerprints (SHA-256 prefixes) allow comparison with the local cycle05 files. These are not a shared evidence archive.

| Evidence | Files and prefixes |
| --- | --- |
| Test runs | finalall.trx FFA21BC1811E · centerfocus.trx BECFEF11B4C4 · postcenter.trx 5CFFC5247422 |
| Chrome logs | ng7 F69CD984129C · dates-qa 48B1C2C34C2D · views-qa FE8F42DFDCD4 · salary-qa DAED6C0DF54E |
| Variants | Variants A4A70CFB13F3 · VariantsB CFDEEAB4FB82 · Deposit5 39A62801FC98 · NoteCheck 1BE7B7268F96 |
| Centers and supplier | Center D01E3CD4167E · CenterAfter 6F05ED328396 · OutSupplier 9CC09264880A |

#### Working copy handoff

| Target | Command and scope | Result |
| --- | --- | --- |
| Backend a177d6a8 plus local changes | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter <selected methods> -m:1 /p:UseSharedCompilation=false` and subsequent focused selections | Debug net10.0 project and dependencies built with warnings. Results above. No solution-wide build. |
| Angular 88c9d3f1 plus local changes | `ng test --include <selected specs> --ts-config <temporary scoped config> --watch=false --browsers=ChromeHeadless` and separate fixture runs | Scoped test build passed. No publish build. |
| Frontend lint | `node node_modules/eslint/bin/eslint.js <18 changed TS and HTML files>` | Exit 0, no findings. |
| Documentation and whitespace | `Generate-SigmaRecipes.ps1 -Check`, `Check-BookReferences.ps1` and `git -c core.whitespace=cr-at-eol diff --check` | Passed for the scoped changes. The default whitespace check flags carriage returns in four localization files. Preserved the Windows line endings. Documentation checker ran without application traversal. |

The working changes implement the cycle 05 controls above. The new receipt selector and commission rate require the matching API revision before the client. Keep the ERP client and server revisions paired for rollback. The previous deployment is unchanged. Suggested commits, one per repository, are `fix(vouchers): guard cheque dates, card release and posting centers`, `fix(vouchers): validate cheque actions and align receipt options and fees` and `docs(audit): record phase one retests and reconciliation limits`.

<a id="cycle-06"></a>
## Z1-20261215-06 · Interactive verification on the isolated local build

| Concern | Book | Reference | Shared owner | Target |
| --- | --- | --- | --- | --- |
| Receipt currency access | UI08, BE09, Master 7 | Payment details and the Receipt editor | DocumentCurrencyComponent | Bind the active operation for manual and source-linked receipts. Suppress ungranted currency reads, show access feedback and prevent saving until eligible. Retain normal authorized creation and saved view. |

V53 reproduced a repeated request when the non-admin editor had Receipt.Create but lacked Currency.PreviewConversion. The first missing Partner.GetCurrency request returned 403 and disabled save. Supplying just that grant exposed 69 rejected conversion previews during one test before the browser closed. Supplying both grants allowed a 23.75 receipt. No change to application roles or authorization policy is required. These grants belong to copied QA fixtures only.

| Additional finding | Book | Reference | Shared owner | Target |
| --- | --- | --- | --- | --- |
| UI-V01 reproduced in 362-case run | UI08, UI22 | Debit Note editor and V27 | Component layout test and workspace container | Identify the collapsed measurement before changing the test. Keep both tabs and all three widths. |
| Receipt approval refresh | UI08, Master 7 | Payment approvalChanged, DocumentApprovalCycleComponent | Receipt details | Keep the approval component mounted for its own reload and clear the old active tab on a different record. Verify the single committed decision and restored navigation. |
| Display language and voucher context | UI08, UI22, Master 7 | Receipt and Payment details, currency lookup | ReferenceLookupCacheService | Keep document ownership on language-only refresh. Invalidate localized options and preserve existing context resets on branch, identity, session and explicit clear. |

### V53 · Currency reads and creation

The first run changing only RolePermission.IsActive did not remove the effective grant. It is excluded. Repeated with the assignment removed through its deletion flag in the copy. Without customer currency access, the editor showed the restriction and sent zero partner or preview requests. With partner access alone, there was one partner request and zero preview requests. Neither allowed Save. With both, the editor offered Funding and Card QA, excluded PDC QA and saved R261 for EGP 19.25 on 15 December with one successful POST. It returned to a list of four receipts. The document stayed pending with JV929 unposted. The UI now supplies the operation requirement to the shared currency field. No broader permissions were added to the product.

### V54 · Authenticated routes and boundaries

Chrome 159 used real localhost sign-in through the ERP, Security, SubscriptionAPI and ServerAPI with six non-admin profiles. Initial viewports were 390 × 844 and 1366 × 800. QAErp, QAIdentity and QAPlans were separate files copied from the stopped local trial baseline. Six file paths and the synthetic company and branch were checked before seeding. No hosted writes. Automatic resets, seeding, expiry sweeps and renewals were off. IDs below are local to this copy.

| Actor | Observation |
| --- | --- |
| Viewer, editor · company 47001, branch 1 | Initial lists showed R258, R259 and P228. Legacy R258 details redirected to view with QA Party, 7 December, 60 EGP and Funding. P228 showed QA Supplier and Funding. Edit controls were hidden or disabled for the viewer and available to the editor on pending records. |
| Branch 2, separate company 47002 | Both profiles had empty lists and 404 responses for direct R258 and P228 reads. No deposits returned. |
| Deposit viewer and receipt viewer | Deposit-only access listed two records and omitted the receipt link. Direct voucher routes went to access denied. With receipt access, the link from deposit 7 opened R259 for 37 in a new tab. The opening fixture has no linked receipt. |
| Approver | Only the approver saw decision controls among the two tested readers. An allocated payment offered Reject only until the test approver had Bill.View and Bill.Allocate. |
| All six roles | Signing out and reloading returned each profile to login. Later test sessions used separate browser contexts. |

### V55 · Decisions and reconciliation

The R260 approval returned 200 and recorded the decision, but reloading the parent unmounted the approval component and left the tabs unusable. Kept the panel mounted for its own refresh and cleared old tab state on a record change. In fresh decisions on R258 and P228, both histories showed the new approver, status and time. Details was enabled and opened immediately. Each of the three approved records had exactly one decision in SQL.

| Document | Journal | Debit = credit, EGP | Effect |
| --- | --- | ---: | --- |
| Opening funding | 922 | 200 | Posted |
| Customer invoice and supplier bill | 923 and 926 | 100 each | Posted, 40 remaining each |
| R258 and P228 | 924 and 928 | 60 each | Posted, allocation 71 against 923 and 72 against 926 |
| R260 | 927 | 23.75 | Posted, unallocated |
| R259 and R261 | 925 and 929 | 37 and 19.25 | Pending, excluded from posted balances |

The six posted journals totaled 543.75 on each side. Net debit balances were funding 1701 = 223.75 (200 + 60 + 23.75 − 60), customer 1700 = 16.25 (100 − 60 − 23.75) and expense 1706 = 100. Credits were 1704 = 200, 1702 = 100 and supplier 1705 = 40. Trial totals were 340 on each side. The customer balance includes the unallocated receipt. The invoice residual remains 40.

### V56 · Debit Note layout and setup

The scoped suite reproduced two layout failures in 362 tests. A flex parent reduced the intended 560 px test host to 304 px. Fixed the fixture size and checked it explicitly. No application layout change. The rerun passed 362/362. A first interactive attempt had a missing choices warning. The settings call returned HTTP 200 with a null entity. Added only the missing synthetic company settings in the copy, with EGP, two decimals and a 5% test tax. The warning disappeared. In both modes, Basic and Lines each fit at 400 × 844, 760 × 800 and 1240 × 800. All 12 panels had positive height (411–552 px), document width equaled viewport width and visible summaries ended 6–6.5 px above the footer. Mode 0 Lines intentionally has no summary. These were browser viewports on Windows.

### V57 · Language, saved view and print

Switching R260 from English to Arabic initially replaced the receipt with an access warning. The display language reset localized cache entries and was treated as loss of the document owner. Split those notifications. User, company, branch, session and explicit resets still invalidate editors. The existing policy checks remain in place. The shared cache still fences pending translated responses. On retest R260, P228 and an unsaved receipt kept their context. The unsaved amount 19.25, QA Party, Funding and enabled Save survived the switch. No second save was requested.

Chrome invoked the application's print controls with the system print dialog intercepted. Under print media it produced one A4 page per file for R260 (23.75) and P228 (60.00) in English and Arabic. The amounts, party, currency and approval matched the saved records. The screen returned after each afterprint event. Payment preview closed through Close in both languages. No physical printer or physical phone was used. Amount in words was empty on R260, with no saved wording and automatic spelling off. Existing payment wording remained in its stored language.

### V58 · Spreadsheet checks

Read seven browser downloads using the installed XLSX reader. In each language the receipt and payment registers matched the five SQL document numbers, dates, amounts, currency codes and approval statuses by key. Receipt total 140 comprised 83.75 approved and 56.25 pending. Payment total 60 was approved. The default December deposit export showed the 37 pending receipt with zero available. All dates added the 5 November opening deposit for 37 available. The opening detail had no receipt link. Both synthetic deposits had null business numbers in SQL and blank numbers in the files. The fixture did not exercise populated deposit numbers. An early opening date of year 0001 in the incomplete setup was excluded. Final all-dates view and download agreed with JV922. Row order was not part of the comparison.

### V59 · Statements and general ledger

Called actual account, customer and supplier reporting services in a guarded read transaction and rolled it back. Branch 1, same entries as V55, end date 15 December inclusive. Each cell gives beginning, debit, credit and closing in EGP. Negative means credit. The supplier ledger on the last day had no movement, so the opening credit carried forward.

| Start | Customer 1700 | Funding 1701 | Supplier 1705 |
| --- | --- | --- | --- |
| 5 November | 0 / 100 / 83.75 / 16.25 | 0 / 283.75 / 60 / 223.75 | 0 / 60 / 100 / −40 |
| 7 December | 100 / 0 / 83.75 / 16.25 | 200 / 83.75 / 60 / 223.75 | −100 / 60 / 0 / −40 |
| 15 December | 40 / 0 / 23.75 / 16.25 | 200 / 23.75 / 0 / 223.75 | −40 / 0 / 0 / −40 |

The customer and supplier Ledger results matched the general ledger for all three periods. Customer Outstanding included the November invoice with 40 due and unapplied credit 23.75 in all periods. Supplier Outstanding originally returned 40 for the full window and zero for both December windows. The bill predated the filter, even though its unpaid balance remained in the ledger. This affects the outstanding display and does not change posting.

### Verification and recovery

| Check | Evidence |
| --- | --- |
| Build | Development ERP bundle served locally. The three APIs used existing Debug binaries with local overrides. No production build, deployment or schema change. |
| Tests | 365/365 in 33 scoped Angular specs with Chrome Headless 159. Previous intermediate passes overlap this selection. Backend selection remains [cycle 05](#review-05). Separate temporary service runner for V59. |
| Lint | ESLint over 24 changed Angular source, template and test files returned 0. Updated the English and Arabic guides for both documents. |
| Documentation | Recipe generation check, book references and whitespace passed after restoring the allowed current-state status label. The reference check covered documentation only. |
| Isolation | ServerAPI, Security and SubscriptionAPI connected to QAErp, QAIdentity and QAPlans respectively. Copied data was committed for cross-session checks. Original baseline remained stopped. Error log count stayed at three. |
| Recovery | Stopped the four local services and verified the ports were clear. Disabled all six temporary accounts and roles, cleared their sign-in material and removed the six local login files. Verified zero enabled fixture logins. Both LocalDB instances stopped. Keep the copy separate from the clean baseline. |

Local log SHA-256 prefixes for this run are ng11 DBA46FD1EE09, roles 28F016FFBA2E, newreceipt CD400A16D25B, draft C0B4C69248C0, debitpost E65F75F1D2B7, printpost 1FEAD4239861, paypost F389AE48612E, alldep 8537CDB5E57B, match 3204823A029D and stmt-before FAF34667019B. These temporary logs are not an independent archive.

### Review handoff

[Worksheet](#review-05) rows 04, 05 and 07 now have authenticated local examples, and row 09 has local PDF pagination, export comparisons and matched party ledgers. The combined fixture links a synthetic opening deposit to JV922 and does not establish an independent deposit liability posting. Use the isolated deposit samples for that assertion. [FIN-V17](DEFECT_REGISTER.md#retest-06) needs a scope decision before accepting the supplier output. D06 priority remains deferred as requested. No G6 sign-off or wave-wide pass is claimed. Outstanding independent work includes reviewer reconciliation against source documents, target devices and workload and recovery checks on the acceptance build. No commit or push.

Suggested frontend commit for this cycle is `fix(vouchers): preserve editor context and approval state and gate currency reads`. Suggested documentation commit is `docs(audit): reconcile local approvals, exports and statement balances`.

Recheck commands from the respective repositories

- Angular development build · `ng serve --configuration development --host localhost --port 4200 --no-open --no-watch` under the isolated runtime overrides.
- Angular tests · `ng test --include <selected spec>` repeated for the 33 specs in the scoped config, with `--watch=false --browsers=ChromeHeadless --progress=false --source-map=false`.
- Lint · `node node_modules/eslint/bin/eslint.js <changed Angular TS and HTML paths>`. Include the two new cheque validator files.
- Documentation · `Generate-SigmaRecipes.ps1 -Check`, `Check-BookReferences.ps1` and `git -c core.whitespace=cr-at-eol diff --check` in each affected repository for the whitespace check.

<a id="cycle-07"></a>
## Z1-20261215-07 · Supplier cutoff and performance

| Concern | Canonical block and reference | Shared owner | Implementation boundary |
| --- | --- | --- | --- |
| Supplier cutoff | BE17 and UI07, customer open item example | [D21 and supplier contract](../SUPPLIERS_FRONTEND_BACKEND_CONTRACT_FREEZE.md) | Outstanding through the end date. Retain ledger period, current balance, currency and access rules. |
| Ledger opening | BE17, Master5 05/02, [currency ledger contract](../CURRENCY_LEDGER_SETTLEMENT_CONTRACT_FREEZE.md) | AccountReportsService.GetLedgerAsync, FinancialNumberPolicy | PF04 took 13–16 s for 90k prior movements and 10k October movements. The base request aggregated unused original-amount metadata. Keep the same filtered population, monetary precision and complete requested currency sections. Compare base and original modes, with and without a prior balance, before accepting. |
| Receipt export | BE09, [Receipt contract](../RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md), ReceiptService.Read | PF05 exceeded the provisional budget on 10,000 synthetic receipts without journals. Both JournalReadable and ValidJournal require a journal. Preserve every row and all eight flags, keep 100-row bounds and the same grants. Compare linked and unlinked rows and the full serialized payload. No change to command validation, UI, export format or filtering. |

### V60 · Supplier cutoff and ledger reconciliation

15 December 2026 · Codex · backend a177d6a8, frontend 88c9d3f1 plus working changes. LocalDB and Chrome only. The [owner decision](BUSINESS_RULES_DECISION_REGISTER.md#d21) supersedes the period-only behavior seen in [V59](#cycle-06).

Five of six new supplier checks failed before the change. In particular, the older bill disappeared or its running credit showed 100 instead of the 40 still open. SupplierService now matches eligible payable movements through the inclusive end of day. It loads the visible items with their original dates and amounts and accumulates each section's unpaid balances separately. Ledger movement and summary turnover keep both date filters. The current balance still uses the accounting date. No posting or allocation was rewritten.

| From → through in 2026 | Opening | Period debit | Period credit | Closing | Outstanding bill |
| --- | ---: | ---: | ---: | ---: | --- |
| 4 Nov only | 0 | 0 | 0 | 0 | None |
| 6 Dec only | −100 | 0 | 0 | −100 | 100 |
| 5 Nov → 15 Dec | 0 | 60 | 100 | −40 | 40 |
| 7 Dec → 15 Dec | −100 | 60 | 0 | −40 | 40 |
| 15 Dec only | −40 | 0 | 0 | −40 | 40 |

Five windows × customer and supplier in two modes plus three general ledgers gave 35 successful reads. Repeating all 35 with the ledger original-currency option enabled gave identical base movements and balances. Each ledger had one complete section after the source date and none on 4 November. Full-period customer 16.25, cash 223.75 and supplier −40 agree with V59. Automated edge cases also cover later settlements, closed items, separate advance invoices, invalid postings and incomplete currency evidence.

### V61 · Local browser and outputs

Three synthetic profiles used isolated ERP, identity and subscription databases. Chrome showed the 5 November SRC-BILL in the December 1–31 Outstanding report. Original credit 100, allocations 60, due 40 and running credit 40. Toggling Ledger showed the 7 December movement only. English and Arabic at 390 × 844 and 1366 × 800 had no document overflow. Both detail and type-summary Excel downloads in each language carried 40 due. Browser print capture produced one page per language with a simulated return from print. The second branch had zero rows and totals for the shared supplier. A profile lacking access reached the access screen. An initial connection attempt before startup was excluded. All three profiles were disabled afterwards.

### V62 · Lists, editor reads and posting

SQL Server service observations on isolated synthetic data. For PF01, filter October, sort amounts descending, take 25 and compare first and last pages. Three warmups excluded then 30 successful reads per cell. Four EF reads and 12,915–15,736 serialized bytes per response before the V64 optimization. Nearest-rank p50 / p95 in ms.

| Document | Volume | First | Last |
| --- | ---: | ---: | ---: |
| Receipt | 1,000 | 69 / 108 | 68 / 81 |
| Payment | 1,000 | 29 / 33 | 32 / 35 |
| Receipt | 10,000 | 71 / 102 | 80 / 108 |
| Payment | 10,000 | 120 / 156 | 118 / 143 |

PF02 used drafts of 1, 20 and 100 posting lines per document. Three detail reads per size returned the expected cardinality with seven EF reads per open. PF03 saved and approved the 20-line Receipt in 215 and 694 ms, Payment in 129 and 270 ms, respectively. Each had one decision, 21 journal lines and 20 per side. Both repeats were blocked by lifecycle validation. These single observations exclude UI rendering, party changes and network time.

### V63 · Ledger opening at volume

PF04 used 100,000 movements on account 1703 plus their balanced counterpart lines. The default report now aggregates the filtered opening by account. Original-currency evidence is grouped only on request. The same detail scope applies to both paths. Four EF reads in the base request. October opening 90,000 plus 10,000 debit, annual opening zero plus 100,000 debit. Both closed at 100,000 without credits on this account.

| October scope | Before in ms | After in ms |
| --- | --- | --- |
| Branch 1 selected | 16,020 / 14,769 / 13,412 | 5,525 / 4,054 / 4,015 |
| No explicit branch within the same authorization | 14,347 / 13,267 / 13,830 | 4,134 / 4,391 / 4,002 |

Annual reads after the change took 3,828–4,242 ms. Three observations per cell are insufficient for p95. The user had one authorized branch, so the second filter cannot establish company-wide performance.

### V64 · Receipt export and final list retest

PF05 read 100 ordered pages of 100 synthetic October receipts without journals. The first service observation took 16,370 ms. A further baseline recorded 400 EF reads in 49,560 ms while a build overlapped, so exclude that elapsed time from the comparison. ReceiptService now omits only unlinked IDs from the list's action lookups. Journal visibility and all seven other actions require a linked journal. Linked IDs still use the original policy, commands, branch controls and 100-row cap.

The new service run took 4,081 ms and 200 EF reads. All three runs contained 10,000 distinct IDs each. Every serialized field and page agreed after removing only the newly generated receipt ID. A mixed page retained all eight flags on four real fixture journals and exposed no actions on the other 96 receipts. The new mixed-page regression test includes an ambiguous journal that remains readable.

Repeating V62 on the new build, again 30 samples per cell after three warmups, returned the same sorted amounts, counts and response sizes. Receipt pages now took two EF reads for this fixture. Payment retained four. Warm p50 / p95 in ms.

| List | 1k first | 1k last | 10k first | 10k last |
| --- | ---: | ---: | ---: | ---: |
| Receipt | 12 / 16 | 11 / 14 | 30 / 41 | 34 / 45 |
| Payment | 32 / 43 | 26 / 39 | 105 / 159 | 112 / 134 |

Chrome replayed the 100 captured SQL-backed pages through ReceiptService.getAllList and ReceiptsComponent.exportExcel per language. Read-back verified each voucher number, ordered amount and Arabic party name. Both workbooks had 10,000 rows totaling 50,005,000. English 5,378,695 bytes in 877 ms, Arabic 5,458,798 bytes in 890 ms. These are separate client timings from replay, not end-to-end measurements. The export has a party column, no free-text description or subtotal in this list. A linked-journal workload and live transport still require separate measurements.

### V65 · Verified restore and competing writes

A copy-only SQL backup with checksum passed RESTORE VERIFYONLY. Restored to QAVoucherRace07 with separate files and checked the LocalDB instance, physical location, synthetic branch and baseline counts before writing. Each contender used a separate context and connection.

| Race | Accepted | Rejected | Committed state |
| --- | --- | --- | --- |
| Two edits of R261 from the same allocation revision, 10 versus 11 | 11 | 409 ReceiptDraftAllocationConflict | One draft allocation, still six posted journals and 60 posted against line 1938 |
| R30265 and R30266 each attempted to approve the final 40 | R30265 | 409 ReceiptReceivableChanged | One new decision, seven posted journals and exactly 100 allocated. R30266 remained pending. Zero unbalanced posted journals. |

All volume runs rolled back. The cycle 06 ERP copy still had four Receipts, one Payment, eight journals, 16 detail rows and two journal allocations. SQL identity counters can advance. The separate race copy retains the committed conflicts for review. Three test identities locked, no active test ERP profiles, no remaining external SQL sessions. Both dedicated LocalDB instances stopped. No hosted action, migration, deployment or commit.

### Reconciliation and handoff

| Area | Change and verification | Remaining check |
| --- | --- | --- |
| BE17, UI07 · Supplier statement | SupplierService, statement list, shared cards, both vocabularies and bilingual supplier guide. The statement API shape, Ledger drill-down, paging, aging, current balance and allocation writer are unchanged. See V60–V61. | Independent reconciliation against the supplier source documents on the acceptance build. |
| BE17 · Ledger | AccountReportsService and LedgerOpeningTests. Existing financial precision policy, access scope and original-currency sections retained. See V60 and V63. | Multiple authorized branches and target load. |
| BE09 · Receipt list | ReceiptService.Read and ReceiptBackendRemediationTests. No new operation, output field, permission, navigation, guide or cache. See V64. | Mixed posted and pending volume, live network and device timings. |
| Safety and acceptance | Local recovery and two conflicts in V65. The [28 variants](VOUCHER_QA_VARIANTS.md) retain their earlier local results. [Worksheet](#review-05) items now have added date, output and conflict evidence. | D06 priority remains deferred. D12 thresholds and [G6](QA_ACCEPTANCE_CRITERIA.md) independent acceptance remain open. Target-device checks, source and bank reconciliation and interruption recovery remain outside these samples. |

- Backend scoped build and test · dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -m:1 /p:UseSharedCompilation=false with FullyQualifiedName filters for SupplierStatementCutoffTests, PaymentSupplierAllocationTests, AccountingPartnerTests.Supplier_balance_report, BranchOperationRulesTests.Partner_report_reads_use_branch_effects, LedgerOpeningTests, PaymentListTests and ReceiptBackendRemediationTests. Final 39/39 passed, zero skipped. 44 existing warnings outside the touched files. The intermediate 30-test run retried locked files during a local harness run. No such warning on the final build.
- Client · Angular development server, ng test on 34 selected specs with ChromeHeadless and watch disabled, 366/366 passed. Separate 2/2 workbook replay checks. ESLint passed for the scoped paths. No full-suite or production-build claim.
- Local evidence fingerprints · SHA-256 prefixes for final.trx 6628359405AD, ng.log C70AD1054927, finalsql.log 845699526FA8, original.log 125F9F77248F, report.log 54B36D2E2855, doc.log 4CCF62F9760C, measured.log 45196C86A398, lists.log 0E47622F41B3, bulk.log 72FB2C5EC967, prior.log AF11D8228BFB, fast.log EBF44D1DC690, pf05.log 672C0C5BA562 and race.log 408E9B3A0794. Temporary local evidence only.
- Suggested backend commit · `fix(reports): carry open supplier items through cutoff and reduce ledger and receipt reads`
- Suggested frontend commit · `fix(suppliers): clarify outstanding scope and verify export rows`
- Suggested documentation commit · `docs(audit): record D21, statement reconciliation and performance evidence`

<a id="cycle-08"></a>
## Z1-20261215-08 · Recovery, branch access and cheque concurrency

15 December 2026 · Codex · LocalDB and localhost only. Started with backend a177d6a8 and Angular 88c9d3f1 plus working changes. During testing backend HEAD moved to 2424bed0 in a separate session. The receipt service, interface and regression test are included there. The working-copy checks below do not certify a clean build of the entire commit. The owner requested indicative timings, with the entire phase kept open until independent financial acceptance.

| Concern | Canonical owner and evidence | Frozen change and exclusions |
| --- | --- | --- |
| Receipt method eligibility | BE09 and UI08, [Receipt contract](../RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md), Payment editor, ReceiptService.ReceiptPaymentMethods | Probe 2 showed the second branch method to a branch 1 editor. Reuse PaymentMethodOptionVM and the verified branch scope. Preserve the read-only lookup grant, global methods, method categories, saved labels and cheque exclusion. Clear a choice invalidated by a branch switch. No changes to shared reference cache, settings, Payment endpoint, schema, posting or access assignments. |
| Interruption and conflicts | BE15, [recovery](PERFORMANCE_AND_RECOVERY.md#recovery), D17 and D19 | Exercise actual database transactions, one source per action, independent SQL read-back before retry, no general retry policy. |

### V66 · Supplier bank mapping and cheque conflicts

Restored the verified cycle 07 backup with checksum into QAVoucher08 with separate files. Checked the LocalDB instance, database name, paths, synthetic branches, 4 receipts, 1 payment, 8 journals and no existing cheques. Completed the asset hierarchy for bank account 1703 in the restored copy and seeded eight instruments per direction. The existing payment method and supplier group mappings were used. The test used independent connections and contexts with the same test actor in each pair. These were service calls, not two named human operators.

- Invalid bank classification rejected. Branch 2 received 404 for both branch 1 instruments. Branch 1 cleared outgoing 1 for supplier 281, debiting payable 1705 and crediting bank 1703 by 101 in JV 200934. No ordinary Payment was added. Incoming 35 created R30265, debited bank 1703 and credited receivables 1700 by 201 in JV 200935.
- Two clearances of outgoing 2 produced one journal for 102. One optimistic concurrency exception propagated to the existing conflict boundary. Outgoing 3 was cancelled while maturity competed. Cancellation won and no journal survived. An API 409 is mapped in middleware, not measured over HTTP in either race.
- Two collections of incoming 36 created only R30266 and one journal for 202. A second request saw a non-pending cheque. Two returns of incoming 35 yielded one bounce journal 200939 and one refusal. There were 13 journals in total, 11 posted and zero imbalances.
- Bulk clearance of outgoing 6 and 7 for 106 and 107 and incoming 38 and 39 for 204 and 205 succeeded once per pair. Replaying each batch failed the pending-state guard. See [T32 and T33](QA_EXECUTION_TRACKER.md#wave-one-recovery).

### V67 · Interruption and uncertain responses

A test-only EF interceptor exited its own console process after saving a posted journal while the database transaction was still active. SQL read-back used a new connection. The application and database services were not terminated.

| Operation | Durable state after interruption | Recovery |
| --- | --- | --- |
| Outgoing 4 · 104 | Pending with no journal, still 13 journals across the copy | Retried after read-back. One linked journal 200946, replay blocked. |
| Incoming 37 · 203 | Pending, no receipt, still 13 journals | One R30270 and journal 200947 on retry, replay blocked. |
| Approve R261 · 19.25 | Journal 929 unposted, receipt pending, no approval decision | One approval after recovery. The existing journal was posted once. Repeat blocked with 409. |
| Outgoing 5 · 105, reply lost after commit | Separate worker exited before returning its successful outcome. Read back the source and found posted JV0011, ID 200942 | No blind retry. A deliberate replay after reconciliation returned MatureRequiresPending. |

An earlier interruption attempt on the synthetic linked deposit R259 was rejected before the interceptor by ReceiptPostingSnapshotChanged. Its staged journal 925 has the receivables credit instead of a proven deposit liability mapping. It remained pending with zero decisions. This fixture limitation was documented in V59. The subsequent R261 control reached the actual interruption point.

### V68 · Cross-branch numbering and replay

T27 used a dedicated payment method for branch 2. The first setup carried the branch 1 subtype in that method's mapping. Branch 2 failed with ReceiptCreditAccountMissing and created no receipt. Branch 1 created R30267. Corrected only the synthetic branch 2 mapping and repeated with a fresh pair. Saved two concurrent general receipts on 15 December. Both used distinct business references, unique system numbers, the same tenant-wide journal sequence and separate branch snapshots.

| Branch | Receipt and amount | Journal | Save / approval / replay in ms | Other branch detail |
| --- | --- | --- | --- | --- |
| 1 | R30268 · 31 | JV0013 · 200944 | 13,444 / 5,753 / 3,337 | 404 |
| 2 | R30269 · 32 | JV0014 · 200945 | 14,675 / 3,370 / 3,157 | 404 |

Each approval logged one decision. Both repeats returned 409 ReceiptLifecycleBlocked. Times include cold service work and are individual observations. General creation does not prove idempotency of an arbitrary second create request.

### V69 · PF04 across two branches

Retested 100,000 account movements with 100,000 counter-lines, split equally between two permitted branches. The first attempt finished 11 cells and hit SQL timeout on the final annual read during concurrent browser and local server work. Rollback completed. Repeated without overlapping browser work using the same timeout and workload. All 12 reads returned the expected totals. The four EF reads per call exclude browser rendering.

| Scope | Opening + debit − credit = closing | Three repeat observations in ms |
| --- | --- | --- |
| October, branch 1 | 45,000 + 5,000 − 0 = 50,000 | 5,601 / 3,954 / 4,191 |
| October, both branches | 90,000 + 10,000 − 0 = 100,000 | 4,750 / 5,060 / 4,701 |
| Annual, branch 1 | 0 + 50,000 − 0 = 50,000 | 3,439 / 3,327 / 3,406 |
| Annual, both branches | 0 + 100,000 − 0 = 100,000 | 5,171 / 5,273 / 5,901 |

The timing variation remains a load risk. The owner chose indicative measurements only under D12. No target was approved and no performance pass is recorded.

### V70 · Offline recovery and receipt option eligibility

In the isolated Chrome profile an intercepted POST /Receipt failed before submission. The create form retained 38.18, the selected party and method, showed the connection error and re-enabled Save. The first automation attempt did not dismiss the blocking message and timed out. SQL had no matching receipt. The second attempt explicitly closed the message and retried once. Only one POST reached the API, producing pending R30273 and journal 200952.

The same browser run showed QA2 funding in branch 1 alongside Funding and Card QA, even though the receipt writer accepts a shared method or a method of the receipt branch. See [UI-V20](DEFECT_REGISTER.md#retest-08). The updated receipt lookup reuses the payment option projection, restricts branch-specific options to the verified read scope and retains the existing cheque exclusion. The receipt editor filters by the current branch and resets the selected method and dependent fields when its branch becomes incompatible. The saved label remains available for display. The lookup URL, settings options, Payment query eligibility, permission and reference-cache invalidation are unchanged. Deploy the matching server first. Updated both languages in receipts-topic.ts.

Retest · The normal development ports were now occupied by a separate session. The retest used a dedicated Angular port 4288 and API ports 7218, 7220 and 7242 with the local browser test routing only those origins. The branch 1 editor saw Card QA and Funding, with neither QA2 funding nor PDC QA. The second simulated disconnect kept the 38.19 amount with zero forwarded attempts. Dismissing the message and retrying once created exactly one pending R30274, branch 1, method 289, unposted JV0022. SQL verified the two distinct test values 38.18 and 38.19 occurred once each. Evidence prefix for probe3.log is 5CFCC64512E5. Test setup failures involving an invalid LocalDB instance name and occupied default ports were excluded. No hosted endpoint was used.

### V71 · Historical compatibility

Used the isolated cycle 06 ERP baseline in a rollback transaction. No changes to stored historical customer data or migration.

| Check | Observation |
| --- | --- |
| HX01 · funding changed | Changed only the fixture mapping from 1701 to 1703. R258 remained readable at 60 with the original debit on 1701. R261 approval returned ReceiptPostingSnapshotChanged, JV929 stayed unposted. Restoring the mapping allowed a single approval and decision. |
| HX03 · missing Payment purpose | Payment 60232 retained a null purpose and one actual detail. No posting lines, history or approval eligibility. Direct approval refused with PaymentPartyPurposeMismatch. |
| HX03 · GRN-only draft | Payment 60233 retained StockPurchaseSupplier and GRN 3, with zero detail and posting rows. Approval unavailable. Direct approval returned 409 PaymentDraftInvalid. |
| HX03 · ambiguous receipt journal | The scoped ReceiptBackendRemediationTests run again rejected ambiguous source ownership for approval. |
| HX04 · related regression | The selected inline decision tests cover disabled policies with retained levels, changed sources retaining prior decisions and non-repeatable direct approval. They do not establish every pending voucher policy variant. |

Both incomplete payment attempts retained eight existing journals and zero new decisions. The HX01 retry was rolled back.

### V72 · Verification and acceptance boundary

- Backend · Debug net10.0, dotnet test on SiGma.BranchAccess.Tests with --no-restore, -m:1 and /p:UseSharedCompilation=false. The selection covered AccountingPartnerTests, BankReceiptClearingTests, the branch effects report filter, DocumentApprovalInlineDecisionTests, LedgerOpeningTests, PayableChequeEditTests, PaymentListTests, PaymentMethodOptionsTests, PaymentSupplierAllocationTests, ReceiptBackendRemediationTests and SupplierStatementCutoffTests. 96 passed, zero skipped. 44 existing build warnings outside the change.
- Frontend · Chrome Headless 159, ng test --watch=false --browsers=ChromeHeadless, 34 selected specs. A temporary config path was not resolved by the builder. Using a workspace-local config exposed an incompatible generic test stub. Replaced it with typed spy return values. Final 367/367 passed, including shared, branch-specific and null branch choices, clearing stale card data and preserving the shared selection without another lookup. Chrome launcher logged delayed cleanup after success.
- ESLint · node node_modules/eslint/bin/eslint.js on the receipt component, template, context-read spec, payment method service and bilingual receipt guide. Exit 0.
- Isolation · Both temporary identity profiles locked, tokens cleared and ERP users inactive. LocalDB QAErp baseline again held 4 receipts, 1 payment, 8 journals, 16 detail rows and 2 allocations. The separate restored copy held 14 receipts, 1 payment, 25 journals including 22 posted, 50 detail rows and 2 allocations. Both browser sessions ended. The dedicated ports closed and the LocalDB instance stopped. Existing user processes on default ports were left untouched.
- Accounting read-back on the restored copy · The 6 matured supplier cheques debited 1705 and credited 1703 by 625. Five collections contributed 1,015 to bank debit. The 201 return reversed the bank leg and the customer leg. Net bank change +189. Zero unbalanced posted journals and no new ordinary Payment. Do not add the separate rolled-back workload or historical tests to these figures.
- Local SHA-256 prefixes · final.trx 1D4B39C5A1FB, ng3.log 37785A9A9A36, branches2.log 37C33DEE9148, raceout.log 440870257BB6, racein.log DC4CC87DABD7, stopout.log 32441F5C52AD, stopin.log F4DABFCEEADD, stop261.log 2FF7D029438F, lostout.log 86FA74DE4695, multi2.log CA928B124699, probe2.log 510137EB74CE and history.log 9EA60B8F5F49. The temporary files are local only.

### V73 · Reconciliation after recovery

[Finance reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) · 126 general ledger, 12 party ledger and 12 Outstanding reads matched the selected controls across six windows. Posted movement totaled 2,498 on each side and ending balances totaled 1,211 per side. The extra 14 December check distinguishes a 7 December posting from the 15 December allocation. Supplier bill 926 retained 40 after allocation, with 625 in separate unallocated cheque payments. The QA instance was stopped again after both read sessions rolled back.

**Open per owner direction.** [Finance worksheet](#review-05) and [acceptance record](QA_ACCEPTANCE_CRITERIA.md) remain open. Reconcile the real source documents and independent bank statement, confirm applicable target-device and role cases on the acceptance build and review the load variability. This cycle adds evidence for the selected cases. It does not approve all operations or change D06 priority. No deployment, migration, commit or push by the QA runner.

Suggested commits by repository

- Backend · The receipt method change is already in 2424bed0. No duplicate commit needed.
- Frontend · `fix(receipts): keep payment method selection compatible with the receipt branch`
- Documentation · `docs(audit): record cheque races, recovery, numbering and branch retests`

<a id="cycle-09"></a>
## Z1-20261215-09 · Mobile, desktop and ledger diagnostics

15 December 2026 · Codex · [Attempts V74–V78](QA_EXECUTION_TRACKER.md#wave-one-devices) · [Two S2 findings](DEFECT_REGISTER.md#retest-09) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

The phase remains open until independent financial acceptance. Two mobile layout failures also block the affected workflows under G5. D12 measurements remain indicative.

### V74 · Scope and evidence

- Chrome 159.0.8154.59 on Windows, headless, default zoom. Angular 88c9d3f1 with local changes, served from the existing development server through a local asset relay on 4288. The relay directed API requests to dedicated local services on 7218, 7220 and 7242. External targets and live reload sockets were blocked. Backend 2424bed0 at start. A separate session added four local settings files in d4bb5b07. The tested business binaries were built at 22:02 local time. No clean build or deployment in this cycle.
- Branch 1 synthetic editor and supplier report viewer, subscription 47001. The browser used the restored QAVoucher08 copy. Performance tests used QAErp on the same dedicated LocalDB instance. Verified catalogs, file locations and fixture counts before use. Setup retries for the relay, first subscription availability response, the inactive actor and the disabled report role were excluded. Only the two synthetic profiles and the existing report role were reactivated for these checks. The viewer has report access only.
- [226 recorded observations](evidence/Z1-20261215-09/observations.csv) include intermediate states, repeated actions and failures. Sequence is grouped by script. Each row records the actual URL fragment, direction, theme, CSS pixels and page overflow. For the light run the box is the sampled editor section or grid. For dark samples it is the data table. Blank boxes indicate no sampled table. A rendered DOM row can be clipped. A center hit checks the first row button at its measured position. The tag ending in exit captures a dialog during navigation, before route resolution. One 320 px deposit measurement caught loading. Its populated state was rechecked in the dark run.
- Light run · 320×640, 375×812, 430×932, 667×375, 768×1024 with mobile viewport and touch emulation. Desktop pointer at 1024×768, 1280×720, 1440×900 and 1920×1080. Each in English LTR and Arabic RTL. The eight surfaces were Receipt and Payment registers, approved R258 and P228, pending R30274, CustomerDeposit and both create forms. 144 size and surface observations plus eight exit dialogs.
- Dark run · Both languages at 320×640, 375×812, 667×375, 1280×720 and 1440×900 on the three registers, both approved vouchers and supplier Outstanding. 60 observations plus 12 collapse and scroll checks and two desktop sidebar toggles. No document-level horizontal overflow in the captured cases. Nested clipping is covered below.

### V75 · Create, view and discard

R258 and P228 retained the value 60, pending R30274 retained 38.19. Each Receipt editor lookup offered Funding and Card QA and excluded the other branch method. The Payment purpose menu opened with touch and mouse. Entered 35.17 on Receipt and QA09 in Payment reference. Resized and attempted navigation. All eight English and Arabic exit prompts kept Tab inside on the sampled step. Dismissing the prompt retained the input in all eight checks. Discarding the test draft then allowed navigation. No financial save was submitted.

[Arabic receipt input](evidence/Z1-20261215-09/rnew-rtl-light-375.png) · [Discard dialog](evidence/Z1-20261215-09/rnewexit-rtl-light-320.png). Magenta masks the test account. These checks do not certify full keyboard traversal, physical keyboards, native mobile browsers, OS text scaling or every container breakpoint.

### V76 · Row actions on short displays

Open Receipt, Payment or CustomerDeposit, wait for rows, rotate to landscape, collapse filters and scroll the first row action into view. The expected action menu could not be opened at 667×375 in either language. The dark samples contained 13 receipts, one payment and one deposit. The table box shrank to zero with expanded filters and 44 px after collapse. The pager consumed that space. [Portrait control](evidence/Z1-20261215-09/rregister-ar-375-dark.png) · [Landscape after scrolling](evidence/Z1-20261215-09/rregister-scroll-ar-667-dark.png).

Additional English touch run with filters collapsed, measuring the inner table viewport on all three routes.

| Size | Inner height | Unmodified first action | In-browser diagnostic |
| --- | ---: | --- | --- |
| 375×812 | 355 px | 3 menus opened | Control |
| 667×375 | 0 px | 3 taps failed | 175 px, all 3 opened |
| 844×390 | 28 px | 3 taps failed | 175 px, all 3 opened |
| 1280×720 | 286 px | 3 menus opened | Control |

### V77 · Supplier Outstanding

Select QA Supplier for December 2026 and request Outstanding. Four submissions across both languages and input profiles returned HTTP 200, one open bill, 40 outstanding and a debit balance of 585, consistent with [V73](PHASE_ONE_FINANCE_RECONCILIATION.md). [Small portrait](evidence/Z1-20261215-09/statement-ar-320-dark.png) · [Desktop](evidence/Z1-20261215-09/statement-ar-1440-dark.png).

Scrolling the first bill cell into view and checking its center in English showed the following results. Heights are for the inner viewport. The 375 px case had less room than the header alone.

| Size | Height | First cell reachable |
| --- | ---: | --- |
| 320×640 | 0 px | No |
| 375×812 | 23 px | No |
| 430×932 | 174 px | Yes |
| 667×375 | 0 px | No |
| 844×390 | 0 px | No |
| 768×1024 | 273 px | Yes |
| 1280×720 | 108 px | Yes |

The shared page and panel rules in src/styles.scss use full height, flex columns and hidden overflow. The supplier statement section can shrink to zero and hides overflow. Fixed content above the grid consumes its available space. To isolate that cause, enabled vertical scrolling on the panel and reserved a minimum height on just the table wrapper in the browser (220 px for lists, 225 px for report). All seven cell centers became reachable, and the six failed list taps succeeded. Removed the temporary styles. These diagnostic values are not proposed design limits. No application change. Retest both directions, sticky headers, paging, filters, output and focus after a shared layout correction.

### V78 · PF04 timeout investigation

The original SQL client error −2 occurred in GetLedgerAsync at AccountReportsService.cs line 2222 while initializing the reader for the ordered activity query. It was the last annual, two-branch read. The 30 s timeout applies to a SQL command. The temporary data preparation command had its own 180 s limit. The original trace did not capture the wait type. The instance log showed no matching storage or memory warning in that time window.

Replayed the same service request using 100,000 bank movements and 100,000 counter-lines in a rollback transaction. Four EF reads per call. Recorded command durations to reader readiness, total service time, plan and query statistics, and sampled the SQL session approximately every 300 ms. Monitor queries were separate. Each call checked line count, opening, debit, credit and last running balance.

| Period and authorized branches | Without browser run, ms | With Chrome workflow, ms |
| --- | --- | --- |
| October, branch 1 | 6,955 / 4,202 / 4,127 | 7,418 / 5,124 / 4,135 |
| October, both | 5,704 / 5,157 / 4,849 | 4,867 / 4,194 / 4,483 |
| Annual, branch 1 | 3,523 / 3,975 / 3,668 | 3,964 / 3,490 / 3,661 |
| Annual, both | 5,558 / 5,508 / 5,781 | 7,765 / 5,989 / 6,419 |

- All 24 calls matched the control totals with the original timeout. The annual two-branch reader became ready in 4,799 / 4,855 / 4,988 ms alone and 6,357 / 5,300 / 5,423 ms during overlap. The service returned all 100,000 lines. These times exclude network transfer to a browser and rendering.
- One cached plan estimated about 3,041 sorted rows, then served 100,000. It included repeated journal and detail scans and seeks. The annual query performed roughly 3.3–3.4 million logical reads. In the overlapping run SQL reported 5.1–6.5 s CPU per annual two-branch query with zero physical reads and zero spills for those executions. The plan hashes differed between runs. No blocking session appeared in 372 samples across the two runs. Annual two-branch samples mostly showed execution, with occasional client consumption waits. The samples cannot rule out a transient wait during the original failure.
- Additional diagnostic transaction · After one October query, alternated the unchanged annual request and a statement-only recompile on the fourth command. Baseline 4,970 / 7,589 / 4,371 ms, recompile 5,742 / 4,866 / 4,752 ms. All seven reads reconciled. Recompilation still required roughly 3.2 million logical reads. The results do not support a blanket hint or higher timeout.
- The repeatable cost lies in materializing the full ordered activity with substantial SQL work. Variable concurrent load is a plausible contributor. The exact trigger of the earlier 30 s timeout remains unconfirmed. On a recurrence capture the actual plan, blocking, memory grant waits and host pressure at the failure timestamp. Evaluate narrower reads or paging only with full opening, running balance, branch scope, filter, original currency and export parity. No timeout, query, index or server setting was changed in the product.

### Cleanup and review

The three load transactions rolled back. QAErp retained 8 journals, 16 lines and no load rows. QAVoucher08 retained 14 receipts, 1 payment, 25 journals and 50 lines. Both test logins were locked again, refresh tokens cleared, ERP users disabled and the temporary viewer role returned to inactive. Closed the relay and dedicated services and stopped the local QA instance. Existing development processes were left running. No hosted access, code edits, deployment or commit by QA.

Local log SHA-256 prefixes · matrix 74D88AAA92C5, night 0C6CDE4A6A5D, reports 4DDF54BDB84D, listdiag EC02EA156032, diag BBE63E5DCF66, solo 48C4FB00E2BF, over 46697542D230 and compare E5FF144AB85C.

Suggested documentation commit · `docs(audit): record mobile layout failures and ledger timeout diagnostics`

<a id="cycle-10"></a>
## Z1-20261215-10 · Responsive corrections and ledger performance

15 December 2026 · Implementation requested for UI-V21, UI-V22 and PF04. Keep the phase open until independent Finance review. D12 is indicative.

| Concern | Owner and reference | Contract for this change |
| --- | --- | --- |
| UI02 lists · Payment, Receipt and CustomerDeposit | UI1, UI4, UI6 · Workshop/Job list, FilterPanelComponent and app-data-table | Preserve the viewport, fixed title and pager. Bound filter content separately from the row viewport. Keep search, active values, actions and current permissions. Scope the short-screen behavior to the three lists. |
| UI07 supplier statement | UI1, UI20 · TrailBalance / AccountReportPage and Customers/StatementOfAccount | Separate the bounded filter and contact area from the tabbed table. Preserve the print flow, totals, exports and D21 cutoff. |
| BE17 Ledger | AccountReportsController.GetLedger, BranchOperationRules, BranchScopeRegistry and QueryReport | Keep verified tenant and branch ownership in SQL. Whole-document callers require full journal visibility. Report effects use the line branch with header fallback. Preserve dates, line ordering, currency evidence, amount precision and response shape. No timeout increase, schema changes or paging. |

The previous V78 runner omitted the report-effects scope established by PermissionAuthorizationFilter. Record both paths separately and recheck mixed-branch journals. No new financial rule or permission is requested.

[Attempts V79–V83](QA_EXECUTION_TRACKER.md#wave-one-layout) · [Retest status](DEFECT_REGISTER.md#retest-10) · [Arabic review sheet](PHASE_ONE_FINANCE_REVIEW_AR.md). Local working trees at Angular 88c9d3f1 and backend d4bb5b07 with edits. Results apply to these working copies only.

### V79 · Regression selection

- Targeted .NET 10 run passed **201/201**, none skipped. Selected BranchRelationalRead, LedgerOpening, BranchOperationRules, AccountHiddenJournalScope, AccountReportClosingBoundary, AccountingPartner, SupplierStatementCutoff, JournalVoucherSave, BankReceiptClearing and BranchProfitLoss tests. The build emitted warnings.
- The first pass exposed missing SQLite test columns for Agreement, CustomerDeposit and JournalVoucher, and a hidden-journal regression on the nonrelational provider. Updated the fixture and retained the explicit ownership predicate where SQL edge projections are unavailable. Relational reads reuse the filtered parent. Added checks for a missing, deleted or foreign parent, mixed branches, inherited branch, deleted detail, transactional scope and scope restoration. A same-day credit seeded before the debit verifies intermediate and final balances with and without original currency.
- The first ChromeHeadless run passed 63/65. Two wide-layout checks measured hidden fields on a short viewport. The tests now open the disclosure, assert expansion and retain the width assertions. The Receipt mock completes its list read. Final **65/65** across the four list specifications. ESLint exited 0 on 11 touched HTML and TypeScript files. English and Arabic guide steps updated.

### V80 · Payment, Receipt and CustomerDeposit

[262 browser observations](evidence/Z1-20261215-10/observations.csv) · [Control checks](evidence/Z1-20261215-10/controls.txt) · Chrome 159 on Windows, simulated touch and desktop, synthetic editor and viewer. Page width overflow was 0 in every recorded observation. Tables can scroll horizontally within their own region. External traffic and WebSockets were blocked. Development WebSocket errors and two realtime hub 404 responses were observed in the dark run. Realtime delivery was outside the verified scope.

- 152 light observations including eight exit dialogs across both directions at 320×640, 375×812, 430×932, 667×375, 768×1024, 1024×768, 1280×720, 1440×900 and 1920×1080. Receipt and Payment retained 35.17 and QA09 respectively on all eight returns. Tab stayed in the [dialog](evidence/Z1-20261215-10/rnewexit-rtl-light-320.png).
- 98 dark observations on the three lists and two saved documents, plus 12 supplier observations in V81. The three lists now opt into short-screen collapse and bounded scrolling. Measured inner table heights after collapse at 667×375 and 844×390 changed from 0 and 28 px to **83 and 70 px**. First action opened in 15/15 light touch checks and 12/12 dark landscape checks. [Receipt](evidence/Z1-20261215-10/rregister-scroll-ar-667-dark.png) · [Payment](evidence/Z1-20261215-10/pregister-scroll-en-844-dark.png) · [Deposit](evidence/Z1-20261215-10/deposits-scroll-ar-844-dark.png).
- At 667×375 each list in both languages allowed focus into the filters, Enter to open the action menu, Escape to dismiss the navigation drawer and return focus, and opening the page-size control with five options. No business action was submitted.

### V81 · Supplier Statement

The overview now scrolls separately. A shorter title on low-height screens preserves the tabs, first row and pager. Export labels have full-width buttons on narrow phones. Screen rules leave print flow intact.

- First visible cell passed center hit-testing at all seven diagnostic sizes including [667×375](evidence/Z1-20261215-10/control-667.png) and 844×390. Passed all 12 bilingual dark checks at 320, 375, 667, 844, 1280 and 1440 px. [Arabic phone](evidence/Z1-20261215-10/statement-ar-320-dark.png) · [English phone](evidence/Z1-20261215-10/statement-en-320-dark.png) · [Landscape](evidence/Z1-20261215-10/statement-ar-667-dark.png) · [Desktop](evidence/Z1-20261215-10/statement-en-1440-dark.png).
- In both languages at 320×640 and 1280×720 the December Outstanding response returned one bill for 40 and a ledger balance of 585. Switched to advance tax and back. The first mobile script tried to select Ledger inside a collapsed form. Repeated with the disclosure opened. Ledger returned seven lines. Reopened eight Excel downloads with SheetJS, checking row counts plus the bill reference for Outstanding. Eight print requests reached the browser print hook. Print media showed one or seven rows and visible overflow. The hook suppressed the native dialog. No physical print, PDF pagination or charges export claim.

### V82 · Ledger cost and timeout

GetLedgerAsync projects only needed base fields when original currency is off. It sorts the already materialized list in place by date, journal ID and detail ID before accumulating balances. SQL still filters tenant, branch, period, account, center and text. The report still loads all matching rows. Sorting now consumes application CPU. SQL joins can still need memory.

[Service measurements](evidence/Z1-20261215-10/ledger.csv) cover October and annual reads for one or both authorized branches. Each group has three calls with four EF commands per call. Same 100,000 movements and 100,000 counter-lines with rollback. All **48 final calls** matched line count, opening, debit, credit and ending balance. No command timeout increase, index, deployment or database configuration change.

| Annual both branches, 100,000 rows | Earlier service ms | Final service ms | Final median |
| --- | --- | --- | ---: |
| Report effects, isolated | 2778 / 2974 / 3159 | 901 / 772 / 722 | 772 |
| Report effects with Chrome | No matched baseline | 1045 / 816 / 931 | 931 |
| Whole document, isolated | 5558 / 5508 / 5781 | 2428 / 2287 / 2408 | 2408 |
| Whole document with Chrome | 7765 / 5989 / 6419 | 2421 / 2547 / 2594 | 2547 |

V78 measured whole-document visibility. The authorization filter selects report effects for the ledger endpoint. The two modes were invoked directly in the service runner. These are local service times, excluding HTTP serialization and rendering. Median improvement in isolated runs was 74% and 57% respectively. D12 remains indicative. Three samples do not establish a percentile.

An intermediate version still ordered activity in SQL. During concurrent browser work, command 12 waited on RESOURCE_SEMAPHORE for at least 29,732 ms with no blocking session. The final −2 stack was in RollbackAsync and could mask the first failure. Several early browser waits also expired. The database returned to 8 journals and 16 lines. The rerun separated request and rollback logging. All 192 final EF commands retained 30 s. All four batches rolled back and none sampled that wait. Available memory differed across runs. Memory grant pressure is a demonstrated risk, not a proven explanation for the original V78 incident. Repeat under comparable memory pressure on the acceptance build.

### V83 · Reconciliation and isolation

All 126 general ledger, 12 party ledger and 12 Outstanding reads matched the [six V73 windows](PHASE_ONE_FINANCE_RECONCILIATION.md) in order. The two logs and twelve serialized statement snapshots matched their respective earlier copies byte for byte. Both read transactions rolled back. Movement 2,498 per side, closing totals 1,211 per side and bank net 189. The earlier 28 local variants and nine pilot reviews retain their own scope.

After the runs, the two synthetic accounts were disabled and locked, refresh tokens cleared, and the temporary viewer role disabled. QAVoucher08 retained 14 receipts, 1 payment, 25 journals and 50 lines. QAErp retained 8 journals and 16 lines. No other user sessions remained. Stopped the relay, dedicated services and isolated LocalDB instance. No hosted traffic, deployment, migration or commits.

Local SHA-256 prefixes · backend3.trx 727A531A902E, angular.log EADC22593713, finalmatrix 468EBC9D79D3, night D54EFC91D08F, finalreports BA34B722F55C, keys F4E533A217D1, Tie 9E1F9252447B, Mid 643651FE34B7, solo 075EC5129321, simultaneous 6BE79B10E64C, complete 3BF13B28BA4A, stress 133B4C6E2D5F, interrupted over 835A71A19B11.

**Phase one stays open.** Physical device, role and historical controls on the acceptance build, performance variability and [independent Finance review](PHASE_ONE_FINANCE_REVIEW_AR.md) remain pending. No parent journey or sign-off was promoted.

Suggested commits by repository · Angular `fix(vouchers): preserve mobile row access and supplier report controls` · Backend `perf(ledger): simplify scoped reads and sort materialized activity` · Book `docs(audit): record voucher retests and independent finance checklist`
<a id="cycle-11"></a>
## Z1-20261215-11 · Ledger stress, original currency and regression coverage

15 December 2026 · Same local Angular 88c9d3f1 and backend d4bb5b07 working copies as [Cycle 10](#cycle-10). No product or repository test edits in this cycle. Scope selected before the run from the prior voucher test records. Acceptance remains open. [Attempts](QA_EXECUTION_TRACKER.md#wave-one-regression) · [Arabic review sheet](PHASE_ONE_FINANCE_REVIEW_AR.md).

### V84 · PF04 with limited SQL memory grants

[32 measurements](evidence/Z1-20261215-11/grants.csv) · Direct service calls, 100,000 base-currency movements plus balancing lines in the isolated QAErp transaction. Crossed October and full year, one or both branches, report effects or whole-document scope and original amounts off or on. Repeated each combination with a test-only query hint limiting the requested workspace grant to 1 percent on the two journal reads. The service timeout stayed 30 seconds throughout all 128 commands. The test changed no instance settings. It constrains individual queries and does not reproduce host-wide contention.

All 32 calls reconciled. The runner checked 1,320,000 returned line occurrences for order by date, journal and detail, distinct detail IDs, debit, credit and each running balance. It compared detail order to the first pass per scope, branch and window. The currency section reproduced the base amounts whenever requested. No command timed out. Each cell below is a single observation in milliseconds, including first use.

| Both branches, October | Default grant | Limited grant | Limited opening reader ready |
| --- | ---: | ---: | ---: |
| Report effects, base | 606 | 683 | 414 |
| Report effects, original amounts enabled | 2462 | 9144 | 8802 |
| Whole document, original amounts enabled | 8136 | 15059 | 14081 |

Six of 32 service times exceeded the indicative five seconds. All six involved original amounts for October and 90,000 earlier entries across both branches before filtering. Rechecking historical currency evidence for the opening balance dominated the slowest sample. Annual two-branch report calls with original amounts took 1,208 and 1,151 ms. Keep PERF-V18 under observation. Neither host pressure nor the precise origin of the first timeout is settled.

### V85 · Independent foreign-currency controls

[Eight checks](evidence/Z1-20261215-11/currency.txt) · Synthetic QFX at 2 EGP per unit, four balanced journals, both branches and two same-day movements. Opening 25.25 QFX / 50.50 EGP. October closes at 28 / 56 for branch 1 and 35 / 70 for both. Matched detail IDs, debit, credit and running balances. Then broke the opening rate record's source reference inside the test transaction. Each original-currency request correctly omitted the affected section and warned of incomplete evidence. Base-only reads still returned the same totals without that warning.

The load and currency transactions rolled back separately. Verified 8 journals, 16 details, no remaining test journals, synthetic currencies or rate records, both browser users locked, no other user session. Stopped the dedicated LocalDB. Test inserts can advance identity counters.

### V86 · Regression selection and exceptions


Chrome Headless 159 passed **367/367** across the 34 saved Cycle 08 voucher, banking, shared and supplier specs on the current working copy. This includes the four lists from Cycle 10.

The .NET run selected the 55 classes containing the earlier cases in Cycle 05 finalall and postcenter, Cycle 07 after, Cycle 08 final and Cycle 10 backend3. It used the current Debug assemblies with no rebuild. The resulting TRX contained **513 passed, 17 failed, 0 skipped of 530**. Joined each case by fully qualified method and parameterized test name. All **485 distinct earlier cases** were present and passed. The 45 additional cases had 28 passes and 17 failures. See the [method counts](evidence/Z1-20261215-11/backend.csv). These sets overlap earlier runs and must not be added to them.

- Three DriverTimeSheet, six NRM and seven CollectionMovement samples in PermissionPrerequisiteTests expect one catalogue option for the entity. DocumentApprovalCatalog also publishes approval grants. An external diagnostic selected the requested action by key. The 16 original request variants then matched their expected decisions. That diagnostic does not change the repository result.
- The global dependency test found Bill.View → Bill.Allocate → Bill.View when merging conditional and required edges. Across 2,361 assignable grants, the mandatory-only graph was acyclic. The return edge from View applies to the paymentAllocation filter. [Direct filter checks](evidence/Z1-20261215-11/catalog.txt) with Bill.View permitted two ordinary lists, denied the capacity request without Bill.Allocate with 403, and allowed it with both grants. No permission was granted or relaxed in the application. [Separate findings](DEFECT_REGISTER.md#retest-11).
- Local SHA-256 prefixes · regression.trx 6E4E19B29C49, angular.log D8E8ACC00559, load.log 161F8F84B075 and fx.log B13E71A4AA45.


### V87 · Payment and Receipt pilot coverage review

Each row links a local sample to the [original pilot](QA_EXECUTION_TRACKER.md#pilot). Results from earlier builds remain dated evidence. They do not grant release approval on another build.

| Pilot | Local evidence | Still to confirm for acceptance |
| --- | --- | --- |
| 01 | [P12 draft and posting](#posting), [P228 direct read](#cycle-06) | Same draft from UI creation through reload, number and branch on the designated build |
| 02 | [Method matrix](#methods), [supplier settlement](#posting), [branch controls](#controls) | Funding account and signed bill by method |
| 03 | [P9 recovery](#controls) returned one posting after restoration. [Center checks](#centers-05) | D06 priority explicitly deferred. Disabled centers remain blocked |
| 04 | [Payment grants](#variants-05) and [six authenticated profiles](#cycle-06) | Actual acceptance role and historical labels |
| 05 | [Receipt redirect](#route-layout), [R258 and R261](#cycle-06), [R14 stale edit](#controls) | Role-specific redirect and saved values on the designated build |
| 06 | [Invoice allocation](#posting), [receipt grants](#variants-05), [R258 reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) | Signed customer invoice, receipt and grant mapping |
| 07 | [R248, opening-only and branch denial](#variants-05), [deposit viewer](#cycle-06) | Target tenant linked editor and unlinked opening |
| 08 | [Settlement and release](#bank-match), [reversal history](#history-04), [protected sources](#cycle-05) | Owner review of original period and each protected source |
| 09 | [Register](#register-output), [trial balance](#trial-output), [six windows](PHASE_ONE_FINANCE_RECONCILIATION.md), [supplier output](#cycle-10) | Independent bank and source reconciliation, target device and final output |

No connected Android or iPhone device was detected on the Windows test host. Chrome touch emulation remains separate from native keyboard and physical-device acceptance. The [independent decision](PHASE_ONE_FINANCE_REVIEW_AR.md) is unsigned. No parent status or coverage percentage changed.

<a id="cycle-12"></a>
## Z1-20261215-12 · Permission catalogue retest and data ownership

15 December 2026 · [Attempts V88–V90](QA_EXECUTION_TRACKER.md#wave-one-catalogue) · [Findings](DEFECT_REGISTER.md#retest-12) · [Financial review](PHASE_ONE_FINANCE_REVIEW_AR.md). Backend d4bb5b07 with local edits. Only automated tests and audit records changed this round. No production grants, API endpoints, financial logic or database schema changed.

### V88 · Supplier bill selection and published grants

[Case-by-case retest](evidence/Z1-20261215-12/retest.csv) · [In-memory controller-filter checks](evidence/Z1-20261215-12/bill-filter.txt)

- Rebuilt SiGma.BranchAccess.Tests against the existing Debug net10.0 project references. The PermissionPrerequisiteTests class passed 56/56 with zero skips. Matched the 50 earlier cases by their complete parameterized names, including all 17 failures in [V86](#cycle-11). Six new tests cover four supplier bill list combinations and two allocation command prerequisites. This was a focused rerun. The broader V86 result remains recorded as 513/530 for that attempt.
- The driver, NRM and collection tests now require exactly one assignable option matching the specific action. They no longer assume the absence of separate document approval options. Their functional denial and success assertions are unchanged.
- The graph test checks every target for assignability and rejects self-dependencies. It verifies the exact Bill.View conditional capacity requirement and the mandatory Bill.Allocate → Bill.View prerequisite. The traversal excludes only the validated request-only billPaymentCapacity edge on Bill.View. Every mandatory edge and other conditional edge remains in cycle detection. Ordinary reads cannot depend on allocation.
- An additional isolated InMemory probe sent supplier, branch and currency filters from the payment workflow across 16 combinations of lookup grants, allocation and capacity flag. Three lists reached the action delegate. Thirteen were refused with the prerequisite response. Both lookup grants were required. The capacity flag also required Bill.Allocate. Of two allocation attempts with Bill.Allocate, only the one with Bill.View reached the delegate. These are filter checks, with no live bill change or posting.

### V89 · Reset access and ordering tests

The original DatabaseResetAccessTests selection passed 4/13. Nine discovery tests assumed the catalogue would be empty when a single reset endpoint was registered. Document approval and capability options are synthesized independently. The revised tests require the endpoint to exist, explicitly reject a DatabaseReset entity, and compare all option keys and assignability to a baseline with no MVC endpoints. No controller changes. All 13 passed on rerun, including the TenantAdmin policy and ordering checks. No reset was executed.

Local SHA-256 prefixes · catalog.trx 6007DB500FCC, metadata.trx CCA0379EE98A and metadata2.trx 1E33F19EDB9B. The [retest file](evidence/Z1-20261215-12/retest.csv) joins both original runs to their new results. These two test selections do not represent the entire system.

### V90 · Voucher storage and acceptance boundary

[Offline model preview](DATA_RESET_COVERAGE.md#voucher-ownership-12) · [52 selected physical tables](evidence/Z1-20261215-12/ownership.csv). The EF SQL Server model was built without opening a connection. A connection state guard remained in place and final state was Closed. The scope preview identifies candidates. It grants no authority to purge, does not prove physical effects and cannot establish that tenant records are safe to delete. No customer or staging data was read. The hypothetical change detection and independent two-tenant scenarios remain separate.

**Phase one remains open.** The documented S2 checks passed locally. Native device and keyboard verification, role and historical examples on the acceptance build, data-owner decisions on the selected stores and the [independent financial decision](PHASE_ONE_FINANCE_REVIEW_AR.md) remain outstanding. PF04 is indicative and D06 priority remains deferred. No sign-off or deployment.

Suggested commits · Backend `test(permissions): verify scoped prerequisites and reset catalogue invariants` · Book `docs(audit): reconcile permission retests and voucher data ownership`

## Historical data follow-up · 16 December 2026

[Hosted corrections](DATA_CORRECTION_REGISTER.md#batch-05) reconciled three cheque collections, their receipts and journals. [Mixed-branch entries](DATA_CORRECTION_REGISTER.md#mixed) were retained. [Outstanding cases](DATA_CORRECTION_REGISTER.md#pending) include the early bounced cheque and incomplete older vouchers. These data checks do not replace the [independent review](PHASE_ONE_FINANCE_REVIEW_AR.md).
