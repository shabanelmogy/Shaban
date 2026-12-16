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
