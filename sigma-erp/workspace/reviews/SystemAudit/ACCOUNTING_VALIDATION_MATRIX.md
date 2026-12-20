# Accounting validation by document and transition

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-15 · phase one voucher pilot in progress |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

Use the [owner decisions](../JOURNAL_ENTRIES_DECISION_SHEET.md) dated October 1 and the superseding October 20 Void clarification. Read the [voucher contracts](../PAYMENTS_AND_RECEIPTS_CURRENT_STATE.md), [JV state](../JVS_CURRENT_STATE.md), [invoice approval](../UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md#current-invoice-approval) and [advance review](../ADVANCE_TAX_INVOICE_FEATURE_REVIEW.md). Older proposals remain historical. Values below are synthetic examples in a single base currency unless stated. A rate used for arithmetic does not establish tax policy.

Use [FX03–FX06](EXECUTION_READINESS.md#fixtures) and the [voucher variants](VOUCHER_QA_VARIANTS.md) for ordinary and source-owned subtypes. Compare [LC24](DOCUMENT_LIFECYCLE_MATRIX.md#lc24) and [LC25](DOCUMENT_LIFECYCLE_MATRIX.md#lc25) independently. The [numeric controls](VOUCHER_QA_VARIANTS.md#vq26) include rate direction, tax and rounding.

[Phase one results](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#posting) · A01–A03 and A14–A15 have partial local evidence. Compare [split allocation](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation), [lifecycle](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#lifecycle) and [ledger totals](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#reports). Finance review remains open.

[Cycle 02](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02) adds [refunds](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#funding-check), [bank settlement](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-check) and [income reconciliation](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#finance-check). The expected A07 entry below remains disputed under [D17](BUSINESS_RULES_DECISION_REGISTER.md#d17). [D18](BUSINESS_RULES_DECISION_REGISTER.md#d18) tracks the receipt lock after card reversal.

[Cycle 04](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) · A07–A08 have [early-date exceptions](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates) pending D19. A09–A10 have [six local bank matches](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-match). A09 needs a separate decision on receipt and settlement tax under D20. [A14](#a14) retains the source cancellation question after card reversal.

[Cycle 05](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) supersedes the open cheque and card observations for the tested samples. D17–D20 are recorded in the [decision register](BUSINESS_RULES_DECISION_REGISTER.md#d17). [A05–A06 corrections, rounding and release](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) and [A11 center checks](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#centers-05) are ready for independent review. A14 release follows the owning operation.

[Cycle 06 · V55 and V59](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) reconciles three posted vouchers, six balanced posted journals and both party ledgers through 15 December. The combined fixture has 543.75 per side in posted turnover and 340 per side in closing balances. [D21](BUSINESS_RULES_DECISION_REGISTER.md#d21) tracks the difference between a period-only supplier outstanding list and the credit carried forward.

[Cycle 07 · V60–V61](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) confirms D21. The 5 November bill of 100 survives in December Outstanding at 40 after the 7 December payment of 60. On 15 December alone, opening and closing are both −40, movement is zero and 40 remains due. Do not add the opening a second time to the open-item list. V65 checks a different customer invoice on a restored copy.

[V73 reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) · Review the signed account movements, returns and allocations against source documents. The restored sample balanced across 22 posted journals.

[Cycle 08 · V66–V69](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) · A07, A08, A11 and A15 now include supplier 281 and bank 1703, customer 280, a returned receipt, four conflicting actions, pre-commit interruption and cross-branch numbering. The 100k ledger test is a separate rolled-back workload. Never add its figures to the voucher journals.

## Document checks

| ID | Document and test | Setup and action | Expected evidence |
| --- | --- | --- | --- |
| <a id="a01"></a>A01 | Payment · [T29](END_TO_END_TEST_SCENARIOS.md#t29) | Pay 60 against an open supplier bill of 100. Repeat separately for cash, bank and transfer. | Supplier payable decreases 60, funding decreases 60, outstanding 40. Capture account IDs and branch. Missing funding link must leave balances unchanged. |
| <a id="a02"></a>A02 | Receipt · [T15](END_TO_END_TEST_SCENARIOS.md#t15) | Collect 60 against a customer invoice of 100 in each supported method. | Dr funding and Cr customer 60. Outstanding 40. Compare register and ledger. Require both Receipt.View and Receipt.Receivables for allocation reads. Test each missing grant separately. |
| <a id="a03"></a>A03 | Advance and general receipts · [T17](END_TO_END_TEST_SCENARIOS.md#t17) | Take an unapplied advance of 100. Separately create eligible general lines of credit 110 and debit 10. | Advance remains a customer credit of 100 before application. General net is 100 using selected line accounts. Check each line has only one side. Trace the tax document separately. |
| <a id="a04"></a>A04 | Refundable deposit · [T16](END_TO_END_TEST_SCENARIOS.md#t16) | Receive 100, reopen through each allowed editor, then follow the linked receipt. | Keep Customer Deposits Payable on edit. No offset against invoice debt or second independent deposit approval. Deny a branch mismatch. |
| <a id="a05"></a>A05 | Credit note · [T30](END_TO_END_TEST_SCENARIOS.md#t30) | For a fixture with net 100 and tax 5, credit exactly 40% of a single eligible line. | For the proportional receivable case, debit revenue 40 and output tax 2, credit customer 42. Remaining gross 63. Reject over-allocation. Repeat separately for zero and exempt. |
| <a id="a06"></a>A06 | Debit note · [T31](END_TO_END_TEST_SCENARIOS.md#t31) | Use separate customer, supplier and supplier-bill allocation cases from F4. For a bill with net 100 and input tax 5, allocate 40%. | For that bill debit supplier 42, credit the applicable expense or returns 40 and input tax 2. Remaining payable 63. Check on-account notes independently and block an unresolved subtype. |
| <a id="a07"></a>A07 | Incoming cheque · [T32](END_TO_END_TEST_SCENARIOS.md#t32) | Receipt 100, mature to bank or return before or after maturity in independent runs. | At receipt Dr cheque in hand, Cr customer. Maturity Dr bank, Cr cheque in hand. Return restores customer debt against the correct holding account. No duplicate presentation. |
| <a id="a08"></a>A08 | Outgoing cheque · [T33](END_TO_END_TEST_SCENARIOS.md#t33) | Issue one payment of 100. Compare outstanding, cleared and cancelled instruments. | Name the account at each permitted transition from the payment contract. Bank and clearing reconcile to one 100 settlement, with no second debit of payable. Block unknown transitions. |
| <a id="a09"></a>A09 | Card settlement · [T34](END_TO_END_TEST_SCENARIOS.md#t34) | Select 60 and 40 in one branch with an approved total fee of 3 and no other deductions. | Gross 100, fee 3 and bank net 97. Match the clearing account, fee basis and statement. No second batch for a settled receipt. |
| <a id="a10"></a>A10 | Cash deposit · [T35](END_TO_END_TEST_SCENARIOS.md#t35) | Deposit 80 out of a cash balance of 100 into a zero balance bank account. | Cash 20, bank 80. No change to revenue or customer debt. Reject ineligible branch and duplicate source. |
| <a id="a11"></a>A11 | Journal voucher · [T36](END_TO_END_TEST_SCENARIOS.md#t36) | Use two lines of 100 each on opposite sides, then change one to 99.99. Include valid and missing required centers. | Apply approved precision. The balanced pair posts once. No partial journal on invalid imbalance or mandatory-center failure. Compare held deposits and bill reservations with available capacity. |
| <a id="a12"></a>A12 | Salary voucher · [T37](END_TO_END_TEST_SCENARIOS.md#t37) | Approve a payroll payable of 100, pay 60 where allowed and then the remainder. | Match payable 40 then zero. If partial pay is disallowed, reject it and pay 100 once. Freeze the permitted path first. Match payroll-owned cancellation to register and staff balance. |
| <a id="a13"></a>A13 | Lost allocation reply · [T38](END_TO_END_TEST_SCENARIOS.md#t38) | Advance and target each have 100 available. Commit 20, lose the response and repeat that same operation. | One bridge and 80 remaining on each side. A distinct authorized second 20 leaves 60. Compare journal IDs. Record a duplicate as a critical defect and retain both attempts. |
| <a id="a14"></a>A14 | Financial Void · [T25](END_TO_END_TEST_SCENARIOS.md#t25) | Run for every applicable posted type. Compare open period, closed original period and active settlement. | Where allowed, retain number, source and original journal with atomic cancellation flags and audit. No new reversing journal. Effective reports exclude the cancelled effect. Blocked actions change nothing. |
| <a id="a15"></a>A15 | Period and output · [T25](END_TO_END_TEST_SCENARIOS.md#t25) | Start from known balances. Collect, allocate, cancel where allowed and close a test period. Test both endpoints. | Reconcile opening plus signed movements to closing, equal base debit and credit, and the relevant income lines. Match filters, pagination totals, print and export. Deny closed-period mutations. |
| <a id="a16"></a>A16 | Foreign currency · [T05](END_TO_END_TEST_SCENARIOS.md#t05) | Use the primary currency, a permitted alternative with a dated rate and a disallowed alternative. | Record rate direction, effective date, scale and rounding point. Compare document and base totals and residuals to approved precision. Retain historical amounts after rate change. Apply each document’s own eligibility. |

### A16 · Settlement reconciliation

[Phase 3.7](PHASE_THREE_SEVEN_CURRENCY.md) extends A16. For each consumed slice, compare the signed realized result with the additional impact plus the prior unrealized amounts reclassified on both sides. Reconcile quantities, base carrying amounts, gain and loss accounts, branch, partner and journal lineage. A preview must leave journals, allocations and balances unchanged. [FX01–FX10](QA_EXECUTION_TRACKER.md#currency-settlement) separate calculation evidence from posting and reversal.

<a id="operations-accounting-35"></a>
## Operating cycles · 20 December 2026

[Z4-35](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) used isolated fixtures. T42 produced a prepared, unposted journal. Account 501 had a 105 customer debit, 502 a 100 revenue credit and 503 a 5 VAT credit. The test supplies account mappings. T43 generated a 3412.50 transport draft without a posted charge. T44 persisted 500 and 250 of hourly equipment billing, excluding two unapproved hours. T45 used a separate chart and posted exactly one January depreciation journal for 100, debiting expense 503 and crediting accumulated depreciation 502. Carrying amount fell from 1200 to 1100. Reconcile the reports and obtain independent financial review before acceptance.

<a id="stock-costing"></a>

## Stock quantity and value · Phase 4.2.1

[D26 report valuation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-50) supersedes the earlier opening-only observations below. Reconcile the sum of authorized branch carrying values to the company report at the same cutoff. Match original-cost returns and both transfer legs. The change creates no ledger entries. Reconcile unbilled receipts, tax treatment and workshop consumption separately before financial sign-off.

[Local comparison, 19 December](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#valuation) reproduced the opening-only unit cost. [Branch values](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#transfer-valuation) lost 75 in aggregate on transfer and recovered on reversal. [Net workshop usage](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-cycle) was one unit at a job price of 150 versus a receipt price of 125. No separate journal appeared for operational movements. The later [Z4-18 workshop posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#job-posting) reconciled the two three-line journals and the revenue cost centre. Stock remained debited by 250 with zero units. The 50 spread between 300 and 250 is not an accepted profit figure. D26 and stock ledger reconciliation remain open.

[Z4-19 month and year close](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) kept stock at a 250 debit in both the ledger and trial balance with zero units. November turnover was 632.50 on each side before the annual entry and 932.50 afterwards. The year closed 300 into retained earnings at branch 10 and centre 701. The observed result exceeds the two-part spread by 250. [Cost timing comparison](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#job-cost-timing) awaits D26.

[Z4-20 return dates](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-dates) verified daily issue coverage for a job, branch and item, including an intervening deficit hidden by a later issue. This does not establish a unique source line or its cost. Return valuation and any financial reversal still require D26.

[Z4-21 return report](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-source) displayed 420 for two units at a job rate of 210. The inferred issue supplied only one unit. With assumed original costs of 100 and 160, the [feasible return amounts](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source) were 260 or 320. Neither amount was posted. Require explicit source-line quantities before assigning a financial value.

[Z4-13 supplier cycle](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) verified the receipt quantity, linked bill, stock and input-tax accounts, supplier control, closed-month rejection and two credit journals. The first posting debited stock by 65 with zero value on the stock report. The split credits recovered exactly 23.21 net and 3.75 tax. A supplier exemption does not establish treatment for nonrecoverable VAT. Keep the control-account reconciliation and independent review open.

[Z4-14 independent model](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#bridge) split a late bill increase of 100 into 70 in stock and 30 consumed. In separate last-unit cases the physical return at average cost cleared quantity and value while the supplier credit differed by +50 or −50 from the amount removed. Review the sign, account, open-period treatment and any outstanding receipt or credit at cut-off. No journal was generated and no trial balance was read in this run.

[Z4-25 opening cutoff](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) held a six-unit day at 600 after a later-dated opening changed the next day’s cost to 200 per unit. The two-branch closing value was 600 on day one and 1,800 on day two. These separate samples verify the date boundary under the existing opening basis. D26 and ledger reconciliation remain open.

[Z4-27 stock opening replacement](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) matched branch 10 opening stock to ledger 505 and trial balances for stock and equity 511. Five units at 100 gave +500 and −500. An allowed replacement to four gave +400 and −400. The ledger checks cover January, before the December operational issue. They do not establish recognition of the issue cost under D26.

[Z4-28 stock openings by branch](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) recreated three units worth 300 in branch 11. January 2026 ledger 505 and trial balance 505 were +300, trial balance 511 was −300, and branch 10 quantity was zero. In a separate two-branch case the approved issue of four in branch 10 blocked reducing its opening from five to three even though branch 11 held three more. Reducing to four left zero available in branch 10 and retained the value of 450 in branch 11.

[Z4-29 opening history](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) reproduced a negative day-end before the fix. Rejected changes kept the original opening debit of 500. A safe reduction to four left zero on 5 December and six after the receipt. A separate [D26 calculation](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#reversal-sensitivity) produced the same final 12 units but 1550 vs 1600 in stock and 450 vs 400 in consumption. These are proposed alternatives in an isolated calculation. No journal for the difference was posted or authorized.

[Z4-30 intraday effects](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) blocked deletion after a 09:00 issue reversed at noon. Opening journal 71, ledger 505 and trial balances 505/511 remained +500 and −500 for the stock and equity sides. A separate dated GRN cancellation kept the prior day at 7 and reduced current quantity to 2. The tests concern quantities and opening journal integrity. No new operational posting or costing decision was introduced.

[Z4-31 hosted reconciliation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-intraday) matched all six live item totals. [Receipts 6 and 7](DATA_CORRECTION_REGISTER.md#sc12-dec20) have combined quantity 10, line net 1000 and tax 50. A duplicate is unproven. Neither receipt has a direct bill line. The comparison does not establish stock cost, currency equivalence, tax recovery or a link to bill 7. No accounting adjustment was made.

[Z4-32 isolated cycle](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-demo-rehearsal) posted three balanced supplier journals with inventory debits of 1000, 1500 and 825. No extra quantity from billing or extra journal from workshop issue, transfer or return. The report valued 21 units at zero without an opening. [Independent D26 comparison](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#demo-return-cost) reconciled inventory plus consumption as 2825 + 500 or 2835 + 490. Neither comparison authorizes a journal or closes valuation.

[Z4-33 hosted catalogue](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-demo-catalog) changed 14 unused item cards including illustrative prices. The protected scope excluded referenced lines, openings, quantities and journals. Six active-item totals and 20 movement rows matched the baseline. Master prices are excluded from the D26 cost comparison.

Extend [A15](#a15) for [SC06–SC12](PHASE_FOUR_STOCK_COSTING_PLAN.md#average). Apply [A14](#a14) and [A16](#a16) where a financial void or supported currency is involved.

1. Rebuild quantity and value per item and approved costing scope from opening, receipts, supplier returns, issues, job returns and net transfers. Reconcile in base units. Show quantity, unit cost, extended value and rounding difference after every movement. Compare report values against an independent calculation and disclose the opening-cost or job-price basis.
2. Identify the posting owner for each document. Match the supplier invoice and credit to stock, tax, payables and their effective journals. Separate operational quantities from financial recognition. Explain timing differences, pending receipts and any account with no posting. Do not create a second posting for a movement already recognized elsewhere.
3. Tie net parts usage to the work order, vehicle, expense or work in progress where applicable, cost centre and profitability. Reconcile the approved closing valuation to the inventory control account and trial balance at the same cut-off. Preserve [independent line branches](#mixed-branches). Record each unexplained difference and require finance disposition before sign-off.

## Repeat for every applicable type

| Operation | Acceptance and evidence |
| --- | --- |
| Create, copy, edit, view | Separate runs. Compare source ID, dates, branch, account, taxpayer, totals and line keys after reload. A copy has its own identity. Reject stale edits. Draft edits never create an unintended posting. |
| Approve and post | Run direct and final approval only where supported. Compare a disabled level, in-flight policy change, refusal and retry. Record approval, posting and settlement independently. One effective journal per posting owner. |
| Allocate and release | Try 0, partial, exact remaining, one minor unit over, wrong party and concurrent claims. Compare available balance and reservations before and after each request. Reject invalid claims atomically. |
| Cancel, delete, correct | Separate unposted draft deletion, Void, partial note correction and settlement release. Follow [A14](ACCOUNTING_VALIDATION_MATRIX.md#a14) for posted documents. Check original period and scope again on the server. |
| Report and reconcile | Reopen after refresh. Tie each affected account and document ID to the subledger, ledger, trial balance and applicable output. Show an explicit reason for each unavailable operation. |

Record one [run](QA_EXECUTION_TRACKER.md#attempts) per case, subtype, operation and variant. Capture before/after balances, debit and credit by account, signed variance, precision, source, journal and settlement IDs, and reviewer. No unexplained difference is acceptable. An unresolved accounting decision blocks that case. Finance confirms the expected entry independently of the application output.

<a id="mixed-branches"></a>
## Independent line branches · 16 December 2026

[Decision D22](BUSINESS_RULES_DECISION_REGISTER.md#d22) · [Trial observation](DATA_CORRECTION_REGISTER.md#mixed) · [Five relational tests](evidence/Z2-20261216-05/branches.csv)

Verify the authorized line branch separately from the invoice and journal headers. Save and reopen a mixed journal. Preserve the line branch through edit and print. Require balance across the complete entry. Check a restricted report by permitted lines and the whole-document read under each role. A missing line branch may follow the applicable header fallback. Preserve explicit values. Keep source-specific allocation restrictions. The local tests exercised read scope. Interactive edit, output and role acceptance remain open.
