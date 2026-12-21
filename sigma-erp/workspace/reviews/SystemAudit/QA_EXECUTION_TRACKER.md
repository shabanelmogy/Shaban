# QA execution tracker

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-16 · phase two cycle 08, external and phase one acceptance open |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Test runs](QA_EXECUTION_TRACKER.md) · [Defects](DEFECT_REGISTER.md) · [Accounting](ACCOUNTING_VALIDATION_MATRIX.md) · [Integration](INTEGRATION_TEST_MATRIX.md) · [Responsive UI](RESPONSIVE_UI_QA_MATRIX.md) · [Regression](REGRESSION_TEST_MATRIX.md) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md) · [Data Reset](DATA_RESET_COVERAGE.md)

Start with [G0–G3](QA_ACCEPTANCE_CRITERIA.md). This register links the [business journeys](END_TO_END_TEST_SCENARIOS.md) and the three specialist matrices. Rows are test definitions. A journey and its component checks may share evidence. Count the underlying variant once. Regression packs select cases and have no independent pass count.

## First run

1. Complete the [single start checklist](EXECUTION_READINESS.md#start) for the applicable sites and record [cycle scope](#scope). Check [ENV-01](EXECUTION_READINESS.md#env01) separately for automated test availability.
2. Trace [T29](END_TO_END_TEST_SCENARIOS.md#t29) for Payment and [T15](END_TO_END_TEST_SCENARIOS.md#t15) for Receipt separately. Exercise [T16](END_TO_END_TEST_SCENARIOS.md#t16), [T17](END_TO_END_TEST_SCENARIOS.md#t17) and [T38](END_TO_END_TEST_SCENARIOS.md#t38) for linked deposits and advances, then reconcile [A14](ACCOUNTING_VALIDATION_MATRIX.md#a14)–[A16](ACCOUNTING_VALIDATION_MATRIX.md#a16). Select [R02](REGRESSION_TEST_MATRIX.md#r02) and any other affected packs.
3. Split each row into applicable variants before execution. Keep the latest summary and evidence links here. Record every attempt below. Replace proposed roles with named reviewers for actual runs.

<a id="pilot"></a>
## Pilot worksheet · Payment and Receipt

Use [Payment routes](ROUTE_AND_MENU_INVENTORY.md#area-payment) and [Receipt routes](ROUTE_AND_MENU_INVENTORY.md#area-receipt). Start with independent fixtures in the same base currency and an open period. Use branch A for the permitted operator and branch B for the restricted case. Prepare one supplier bill and one customer invoice with 100 open on each, a funding balance of 200, and a second period already closed. Restore the initial fixture between independent runs. No real payments, notifications or bank calls.

| Variant | Case and operation | Steps | Observable result and evidence |
| --- | --- | --- | --- |
| <a id="pilot-01"></a>PILOT-01 | [T29](END_TO_END_TEST_SCENARIOS.md#t29) · List, create, view | From /Payment filter by branch, create a draft for 60, reload it, then open details and view by ID. | Same number, source, amount and branch. No posted effect at draft stage. Record list total, document ID and read response. |
| <a id="pilot-02"></a>PILOT-02 | [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) · Approval and posting | Run cash, bank and transfer separately. Apply the approved 60 against the supplier bill. Reopen the ledger. | Funding 140, payable 40 and one balanced posting in the permitted branch. Check the selected account for each method. |
| <a id="pilot-03"></a>PILOT-03 | [T19](END_TO_END_TEST_SCENARIOS.md#t19) · Edit and recovery | Remove a required account mapping in the fixture, then exercise the blocked action. Restore it and retry. Test center precedence separately. | No partial journal or duplicate allocation. A successful retry leaves one posting. Block the disputed center variant until [D06](BUSINESS_RULES_DECISION_REGISTER.md#d06) is settled. |
| <a id="pilot-04"></a>PILOT-04 | [D16](BUSINESS_RULES_DECISION_REGISTER.md#d16) · Saved actions | Compare an authorized operator, one without Payment.View and one restricted to the other branch. | Compare list, direct view, command result and effective scope. Restricted actions reveal no out-of-scope data and make no changes. |
| <a id="pilot-05"></a>PILOT-05 | [T15](END_TO_END_TEST_SCENARIOS.md#t15) · Create, edit, recover | Open /Receipt/create, save the eligible receipt, check its editable draft and follow /Receipt/details/:id. | The legacy link arrives at /Receipt/view/:id with the correct receipt. Reopening with a stale edit must not overwrite a later accepted change. |
| <a id="pilot-06"></a>PILOT-06 | [A02](ACCOUNTING_VALIDATION_MATRIX.md#a02) · Collect and allocate | Receive 60 against the customer invoice in a fresh fixture. Check each permitted method and then remove each allocation grant independently in the role fixture. | Funding 260 for the cash fixture, outstanding 40, one posting. A denied allocation read returns no protected rows. |
| <a id="pilot-07"></a>PILOT-07 | [A04](ACCOUNTING_VALIDATION_MATRIX.md#a04) · Deposit | Start with a linked deposit, then an unlinked one. Reopen from the allowed editor and compare a disallowed branch. | The correct linked receipt owns approval. No extra approval, wrong-branch effect or change to the deposit liability account. |
| <a id="pilot-08"></a>PILOT-08 | [A14](ACCOUNTING_VALIDATION_MATRIX.md#a14) · Void | Repeat for both documents with an open settlement, after permitted release and with a closed original period. | Block the protected variants. For a permitted Void, retain the original number and cancelled journal, exclude the effect once and verify audit history. |
| <a id="pilot-09"></a>PILOT-09 | [A15](ACCOUNTING_VALIDATION_MATRIX.md#a15) · Reconcile | Match the register, party statement, ledger and exports for each prior result. Repeat with a period filter spanning two months. | Same endpoints and included records across outputs. Explain every signed movement and confirm both date values remain visible. |

Use [voucher variants](VOUCHER_QA_VARIANTS.md) for the subtype, legacy and lifecycle controls. The [ID crosswalk](VOUCHER_QA_VARIANTS.md#history-map) distinguishes former worksheet labels from the dated review findings. [Current results](#voucher-runs) distinguish the tested methods, roles and states. Record the first failure even if a retry later succeeds. The worksheet reuses existing definitions and adds no standalone pass count.

## Case index

[Phase one](#voucher-runs) started in the isolated SQL fixture. Open denotes partial evidence pending the remaining variants and review.

[Cycle 04](#close-runs) closes phase zero for trial use. Pass applies to the recorded environment and scenario. Deferred marks a Production decision outside the trial scope and preserves the failed attempt. The 81 core definitions below precede the [200 root variants](#variants).

| Case | Scope | Related checks | Proposed lead | Status | Run IDs |
| --- | --- | --- | --- | --- | --- |
| <a id="qt01"></a>[T01](END_TO_END_TEST_SCENARIOS.md#t01) | Periodic due date | [X01](CROSS_SCREEN_IMPACT_REGISTER.md#x01) · [D01](BUSINESS_RULES_DECISION_REGISTER.md#d01) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Billing | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qt02"></a>[T02](END_TO_END_TEST_SCENARIOS.md#t02) | Credit exposure boundary | [X02](CROSS_SCREEN_IMPACT_REGISTER.md#x02) · [D01](BUSINESS_RULES_DECISION_REGISTER.md#d01) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Receivables | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) |
| <a id="qt03"></a>[T03](END_TO_END_TEST_SCENARIOS.md#t03) | Beneficiary tax split | [X03](CROSS_SCREEN_IMPACT_REGISTER.md#x03) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Finance | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-07](#wave-two-07) |
| <a id="qt04"></a>[T04](END_TO_END_TEST_SCENARIOS.md#t04) | February and lease schedule | [X04](CROSS_SCREEN_IMPACT_REGISTER.md#x04) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Leasing | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) |
| <a id="qt05"></a>[T05](END_TO_END_TEST_SCENARIOS.md#t05) | Document currency eligibility | [X05](CROSS_SCREEN_IMPACT_REGISTER.md#x05) · [D02](BUSINESS_RULES_DECISION_REGISTER.md#d02) · [A16](ACCOUNTING_VALIDATION_MATRIX.md#a16) | Finance | Open | [V22](#wave-one-follow-up) · [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) |
| <a id="qt06"></a>[T06](END_TO_END_TEST_SCENARIOS.md#t06) | Automatic and manual discount | [X06](CROSS_SCREEN_IMPACT_REGISTER.md#x06) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Billing | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-07](#wave-two-07) |
| <a id="qt07"></a>[T07](END_TO_END_TEST_SCENARIOS.md#t07) | Fine and toll event replay | [X07](CROSS_SCREEN_IMPACT_REGISTER.md#x07) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Fleet | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-07](#wave-two-07) |
| <a id="qt08"></a>[T08](END_TO_END_TEST_SCENARIOS.md#t08) | Simulated email delivery | [X08](CROSS_SCREEN_IMPACT_REGISTER.md#x08) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) |
| <a id="qt09"></a>[T09](END_TO_END_TEST_SCENARIOS.md#t09) | Branch and project grouping | [X09](CROSS_SCREEN_IMPACT_REGISTER.md#x09) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Billing | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) |
| <a id="qt10"></a>[T10](END_TO_END_TEST_SCENARIOS.md#t10) | Charge grouping and print | [X10](CROSS_SCREEN_IMPACT_REGISTER.md#x10) · [D03](BUSINESS_RULES_DECISION_REGISTER.md#d03) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Billing | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · [Z2-07](#wave-two-07) |
| <a id="qt11"></a>[T11](END_TO_END_TEST_SCENARIOS.md#t11) | Tariff and block timing | [X11](CROSS_SCREEN_IMPACT_REGISTER.md#x11) · [D04](BUSINESS_RULES_DECISION_REGISTER.md#d04) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Open | [Z3-01](#wave-three-01) · [Z3-02](#wave-three-02) · [Z3-03](#wave-three-03) · [Z3-04](#wave-three-04) · [Z3-05](#wave-three-05) · [Z3-06](#wave-three-06) |
| <a id="qt12"></a>[T12](END_TO_END_TEST_SCENARIOS.md#t12) | Agreement attachments | [X12](CROSS_SCREEN_IMPACT_REGISTER.md#x12) · [D05](BUSINESS_RULES_DECISION_REGISTER.md#d05) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Open | [Z3-01](#wave-three-01) · [Z3-02](#wave-three-02) · [Z3-03](#wave-three-03) · [Z3-04](#wave-three-04) · [Z3-05](#wave-three-05) · [Z3-06](#wave-three-06) |
| <a id="qt13"></a>[T13](END_TO_END_TEST_SCENARIOS.md#t13) | Approval and posting failure | [X13](CROSS_SCREEN_IMPACT_REGISTER.md#x13) · [D11](BUSINESS_RULES_DECISION_REGISTER.md#d11) · [R03](REGRESSION_TEST_MATRIX.md#r03) | Finance | Open | [V19](#wave-one-follow-up) · [V41](#wave-one-banking) |
| <a id="qt14"></a>[T14](END_TO_END_TEST_SCENARIOS.md#t14) | Two HR settings editors | [X14](CROSS_SCREEN_IMPACT_REGISTER.md#x14) · [D07](BUSINESS_RULES_DECISION_REGISTER.md#d07) · [R08](REGRESSION_TEST_MATRIX.md#r08) | Payroll | Partial | [Z5-02 · حفظ محلي ناجح وفحص HTTP متبقٍ](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-02) |
| <a id="qt15"></a>[T15](END_TO_END_TEST_SCENARIOS.md#t15) | Receipt funding and branch | [X15](CROSS_SCREEN_IMPACT_REGISTER.md#x15) · [A02](ACCOUNTING_VALIDATION_MATRIX.md#a02) · [R02](REGRESSION_TEST_MATRIX.md#r02) · [D16](BUSINESS_RULES_DECISION_REGISTER.md#d16) | Treasury | Open | [V02–V05, V07](#voucher-runs) · [V16–V18](#wave-one-follow-up) · [V23–V26, V29](#wave-one-output) · [V33, V36, V38, V41](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 06](#wave-one-live) · [Cycle 08](#wave-one-recovery) |
| <a id="qt16"></a>[T16](END_TO_END_TEST_SCENARIOS.md#t16) | Deposit and receipt link | [X16](CROSS_SCREEN_IMPACT_REGISTER.md#x16) · [A04](ACCOUNTING_VALIDATION_MATRIX.md#a04) · [R04](REGRESSION_TEST_MATRIX.md#r04) · [D14](BUSINESS_RULES_DECISION_REGISTER.md#d14) | Treasury | Open | [V01](#voucher-runs) · [V16](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Cycle 06](#wave-one-live) |
| <a id="qt17"></a>[T17](END_TO_END_TEST_SCENARIOS.md#t17) | Advance collection and allocation | [X17](CROSS_SCREEN_IMPACT_REGISTER.md#x17) · [A03](ACCOUNTING_VALIDATION_MATRIX.md#a03) · [A13](ACCOUNTING_VALIDATION_MATRIX.md#a13) · [D14](BUSINESS_RULES_DECISION_REGISTER.md#d14) | Finance | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-06](#wave-two-06) · [Z2-07](#wave-two-07) |
| <a id="qt18"></a>[T18](END_TO_END_TEST_SCENARIOS.md#t18) | Payroll accrual and payment | [X18](CROSS_SCREEN_IMPACT_REGISTER.md#x18) · [A12](ACCOUNTING_VALIDATION_MATRIX.md#a12) · [R08](REGRESSION_TEST_MATRIX.md#r08) | Payroll | Partial | [Z5-03 · صرف وتزامن وإلغاء محلي](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-03) |
| <a id="qt19"></a>[T19](END_TO_END_TEST_SCENARIOS.md#t19) | Cost center precedence | [X19](CROSS_SCREEN_IMPACT_REGISTER.md#x19) · [D06](BUSINESS_RULES_DECISION_REGISTER.md#d06) · [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Open | [V51](#wave-one-fixes) |
| <a id="qt20"></a>[T20](END_TO_END_TEST_SCENARIOS.md#t20) | Settings isolation and draft | [D08](BUSINESS_RULES_DECISION_REGISTER.md#d08) · [D10](BUSINESS_RULES_DECISION_REGISTER.md#d10) · [R09](REGRESSION_TEST_MATRIX.md#r09) | Administration | Pass (local) | [H07](#hosted-runs) |
| <a id="qt21"></a>[T21](END_TO_END_TEST_SCENARIOS.md#t21) | Purchasing through settlement | [R06](REGRESSION_TEST_MATRIX.md#r06) | Procurement | Open | [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · [Z2-07](#wave-two-07) |
| <a id="qt22"></a>[T22](END_TO_END_TEST_SCENARIOS.md#t22) | Rental through collection | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Open | [Z3-01](#wave-three-01) · [Z3-02](#wave-three-02) · [Z3-03](#wave-three-03) · [Z3-04](#wave-three-04) · [Z3-06](#wave-three-06) |
| <a id="qt23"></a>[T23](END_TO_END_TEST_SCENARIOS.md#t23) | Unclassified store detection | [D09](BUSINESS_RULES_DECISION_REGISTER.md#d09) · [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Partial | [ZG-01](#zg-01) |
| <a id="qt24"></a>[T24](END_TO_END_TEST_SCENARIOS.md#t24) | Tenant and protected record preview | [D09](BUSINESS_RULES_DECISION_REGISTER.md#d09) · [D11](BUSINESS_RULES_DECISION_REGISTER.md#d11) · [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Partial | [ZG-01](#zg-01) |
| <a id="qt25"></a>[T25](END_TO_END_TEST_SCENARIOS.md#t25) | Period and report reconciliation | [A14](ACCOUNTING_VALIDATION_MATRIX.md#a14) · [A15](ACCOUNTING_VALIDATION_MATRIX.md#a15) · [D12](BUSINESS_RULES_DECISION_REGISTER.md#d12) · [D13](BUSINESS_RULES_DECISION_REGISTER.md#d13) | Finance | Open | [V08](#voucher-runs) · [V18](#wave-one-follow-up) · [V28–V29](#wave-one-output) · [Cycle 08](#wave-one-recovery)  · [Z6-05](#z6-reports) |
| <a id="qt26"></a>[T26](END_TO_END_TEST_SCENARIOS.md#t26) | Entitlement and outage | [I05](INTEGRATION_TEST_MATRIX.md#i05) · [R01](REGRESSION_TEST_MATRIX.md#r01) | Platform | Pass (local) | [R08, R10](#runtime-runs) |
| <a id="qt27"></a>[T27](END_TO_END_TEST_SCENARIOS.md#t27) | Concurrent writes and replay | [D12](BUSINESS_RULES_DECISION_REGISTER.md#d12) · [R12](REGRESSION_TEST_MATRIX.md#r12) | QA lead | Open | [V68](#wave-one-recovery) · [Z4 SQL](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#quantity) |
| <a id="qt28"></a>[T28](END_TO_END_TEST_SCENARIOS.md#t28) | Responsive and bilingual workflow | [R10](REGRESSION_TEST_MATRIX.md#r10) | UI QA | Open | [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout)  · [Z6-05](#z6-reports) |
| <a id="qt29"></a>[T29](END_TO_END_TEST_SCENARIOS.md#t29) | Payment method and source → disbursement → ledger | [X20](CROSS_SCREEN_IMPACT_REGISTER.md#x20) · [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) · [D16](BUSINESS_RULES_DECISION_REGISTER.md#d16) | Treasury | Open | [V01–V07, V09](#voucher-runs) · [V10, V14, V16–V17](#wave-one-follow-up) · [V23–V25, V29](#wave-one-output) · [V37–V41](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 06](#wave-one-live) · [Cycle 08](#wave-one-recovery) |
| <a id="qt30"></a>[T30](END_TO_END_TEST_SCENARIOS.md#t30) | Invoice → allocated credit note → receivable | [X21](CROSS_SCREEN_IMPACT_REGISTER.md#x21) · [A05](ACCOUNTING_VALIDATION_MATRIX.md#a05) | Receivables | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qt31"></a>[T31](END_TO_END_TEST_SCENARIOS.md#t31) | Source document → debit note → counterparty | [X22](CROSS_SCREEN_IMPACT_REGISTER.md#x22) · [A06](ACCOUNTING_VALIDATION_MATRIX.md#a06) | Finance | Open | [V11, V13](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qt32"></a>[T32](END_TO_END_TEST_SCENARIOS.md#t32) | Cheque receipt → maturity or return → bank | [X23](CROSS_SCREEN_IMPACT_REGISTER.md#x23) · [A07](ACCOUNTING_VALIDATION_MATRIX.md#a07) | Treasury | Open | [V15](#wave-one-follow-up) · [V30, V32–V33](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qt33"></a>[T33](END_TO_END_TEST_SCENARIOS.md#t33) | Cheque payment → clearance or cancellation → bank | [X24](CROSS_SCREEN_IMPACT_REGISTER.md#x24) · [A08](ACCOUNTING_VALIDATION_MATRIX.md#a08) | Treasury | Open | [V15](#wave-one-follow-up) · [V31–V32](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qt34"></a>[T34](END_TO_END_TEST_SCENARIOS.md#t34) | Eligible card receipts → settlement batch → bank | [X25](CROSS_SCREEN_IMPACT_REGISTER.md#x25) · [A09](ACCOUNTING_VALIDATION_MATRIX.md#a09) | Treasury | Open | [V17](#wave-one-follow-up) · [V34–V36](#wave-one-banking) · [Cycle 05](#wave-one-fixes) |
| <a id="qt35"></a>[T35](END_TO_END_TEST_SCENARIOS.md#t35) | Cash receipts → deposit → reconciliation | [X26](CROSS_SCREEN_IMPACT_REGISTER.md#x26) · [A10](ACCOUNTING_VALIDATION_MATRIX.md#a10) | Treasury | Open | [V17](#wave-one-follow-up) · [V35](#wave-one-banking) |
| <a id="qt36"></a>[T36](END_TO_END_TEST_SCENARIOS.md#t36) | Journal lines → approval → effective ledger | [X27](CROSS_SCREEN_IMPACT_REGISTER.md#x27) · [A11](ACCOUNTING_VALIDATION_MATRIX.md#a11) · [D13](BUSINESS_RULES_DECISION_REGISTER.md#d13) | General ledger | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qt37"></a>[T37](END_TO_END_TEST_SCENARIOS.md#t37) | Approved payroll → salary voucher → staff ledger | [X28](CROSS_SCREEN_IMPACT_REGISTER.md#x28) · [A12](ACCOUNTING_VALIDATION_MATRIX.md#a12) | Payroll | Partial | [V11–V12, V19](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Z5-04 · القسائم وقيود نوفمبر](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) |
| <a id="qt38"></a>[T38](END_TO_END_TEST_SCENARIOS.md#t38) | Advance allocation → bridge → remaining credit | [X29](CROSS_SCREEN_IMPACT_REGISTER.md#x29) · [A13](ACCOUNTING_VALIDATION_MATRIX.md#a13) · [D15](BUSINESS_RULES_DECISION_REGISTER.md#d15) | Receivables | Open | [V19](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Z2-01](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cases) · [Z2-03](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Z2-06](#wave-two-06) · [Z2-07](#wave-two-07) |
| <a id="qt39"></a>[T39](END_TO_END_TEST_SCENARIOS.md#t39) | Workshop job → work order → stock usage | [X30](CROSS_SCREEN_IMPACT_REGISTER.md#x30) · [R06](REGRESSION_TEST_MATRIX.md#r06) | Workshop | Pass · hosted quantity, reversal, job price and report valuation passed; stock ledger valuation remains separate | [V21](#wave-one-follow-up) · [V40](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Z4 order, job and net usage](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-cycle) · [Z4-37 local continuation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) · [Z4-40 hosted retest](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-40) |
| <a id="qt40"></a>[T40](END_TO_END_TEST_SCENARIOS.md#t40) | Store transfer → destination balance | [X31](CROSS_SCREEN_IMPACT_REGISTER.md#x31) · [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Pass · hosted save, approval and reversal | [Z4 transfer](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#quantity) · [Z4-37 local continuation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) · [Z4-40 hosted retest](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-40) |
| <a id="qt41"></a>[T41](END_TO_END_TEST_SCENARIOS.md#t41) | Lease quote → accepted terms → billing | [X32](CROSS_SCREEN_IMPACT_REGISTER.md#x32) · [R05](REGRESSION_TEST_MATRIX.md#r05) | Leasing | Open | [Z3-01](#wave-three-01) · [Z3-02](#wave-three-02) · [Z3-03](#wave-three-03) · [Z3-04](#wave-three-04) · [Z3-05](#wave-three-05) · [Z3-06](#wave-three-06) · [Z3-07](#wave-three-07) |
| <a id="qt42"></a>[T42](END_TO_END_TEST_SCENARIOS.md#t42) | Booked trip → completed service → billing | [X33](CROSS_SCREEN_IMPACT_REGISTER.md#x33) · [R07](REGRESSION_TEST_MATRIX.md#r07) | Limousine | Open | [Z4-35](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) · [Z4-36](#route-run-36) · [Z4-46](#posting-46) |
| <a id="qt43"></a>[T43](END_TO_END_TEST_SCENARIOS.md#t43) | Transport agreement → trip sheet → invoice | [X34](CROSS_SCREEN_IMPACT_REGISTER.md#x34) · [R07](REGRESSION_TEST_MATRIX.md#r07) | Transport | Open | [Z4-35](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) · [Z4-46](#posting-46) |
| <a id="qt44"></a>[T44](END_TO_END_TEST_SCENARIOS.md#t44) | Equipment order → approved time → invoice | [X35](CROSS_SCREEN_IMPACT_REGISTER.md#x35) · [R07](REGRESSION_TEST_MATRIX.md#r07) | Equipment | Open | [Z4-35](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) · [Z4-46](#posting-46) |
| <a id="qt45"></a>[T45](END_TO_END_TEST_SCENARIOS.md#t45) | Asset → depreciation → ledger | [X36](CROSS_SCREEN_IMPACT_REGISTER.md#x36) · [R08](REGRESSION_TEST_MATRIX.md#r08) | Fixed assets | Hosted sample passed · acceptance open | [Z4-48](#hosted-48) · [Z4-35](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) · [Z4-46](#posting-46) |
| <a id="qa01"></a>[A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) | Payment | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V03–V07](#voucher-runs) · [V14, V16](#wave-one-follow-up) · [V37–V41](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qa02"></a>[A02](ACCOUNTING_VALIDATION_MATRIX.md#a02) | Receipt | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [D16](BUSINESS_RULES_DECISION_REGISTER.md#d16) | Finance | Open | [V03–V05](#voucher-runs) · [V16](#wave-one-follow-up) · [V33, V36](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qa03"></a>[A03](ACCOUNTING_VALIDATION_MATRIX.md#a03) | Advance and general receipts | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [D14](BUSINESS_RULES_DECISION_REGISTER.md#d14) | Finance | Open | [V07](#voucher-runs) · [V38](#wave-one-banking) · [Cycle 05](#wave-one-fixes) |
| <a id="qa04"></a>[A04](ACCOUNTING_VALIDATION_MATRIX.md#a04) | Refundable deposit | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [D14](BUSINESS_RULES_DECISION_REGISTER.md#d14) | Finance | Open | [V16](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qa05"></a>[A05](ACCOUNTING_VALIDATION_MATRIX.md#a05) | Credit note | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qa06"></a>[A06](ACCOUNTING_VALIDATION_MATRIX.md#a06) | Debit note | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qa07"></a>[A07](ACCOUNTING_VALIDATION_MATRIX.md#a07) | Incoming cheque | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V15](#wave-one-follow-up) · [V30, V32–V33](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qa08"></a>[A08](ACCOUNTING_VALIDATION_MATRIX.md#a08) | Outgoing cheque | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V15](#wave-one-follow-up) · [V31–V32](#wave-one-banking) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qa09"></a>[A09](ACCOUNTING_VALIDATION_MATRIX.md#a09) | Card settlement | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V17](#wave-one-follow-up) · [V34–V36](#wave-one-banking) · [Cycle 05](#wave-one-fixes) |
| <a id="qa10"></a>[A10](ACCOUNTING_VALIDATION_MATRIX.md#a10) | Cash deposit | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V17](#wave-one-follow-up) · [V35](#wave-one-banking) |
| <a id="qa11"></a>[A11](ACCOUNTING_VALIDATION_MATRIX.md#a11) | Journal voucher | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V11](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery) |
| <a id="qa12"></a>[A12](ACCOUNTING_VALIDATION_MATRIX.md#a12) | Salary voucher | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V19](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qa13"></a>[A13](ACCOUNTING_VALIDATION_MATRIX.md#a13) | Lost allocation reply | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [D15](BUSINESS_RULES_DECISION_REGISTER.md#d15) | Finance | Open | [V19](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qa14"></a>[A14](ACCOUNTING_VALIDATION_MATRIX.md#a14) | Financial Void | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) · [D13](BUSINESS_RULES_DECISION_REGISTER.md#d13) | Finance | Open | [V07–V08](#voucher-runs) · [V17](#wave-one-follow-up) · [V34–V35, V41](#wave-one-banking) · [Cycle 05](#wave-one-fixes) |
| <a id="qa15"></a>[A15](ACCOUNTING_VALIDATION_MATRIX.md#a15) | Period and output | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V08](#voucher-runs) · [V18](#wave-one-follow-up) · [V28](#wave-one-output) · [Cycle 05](#wave-one-fixes) · [Cycle 08](#wave-one-recovery)  · [Z6-05](#z6-reports) |
| <a id="qa16"></a>[A16](ACCOUNTING_VALIDATION_MATRIX.md#a16) | Foreign currency | [Matrix](ACCOUNTING_VALIDATION_MATRIX.md) | Finance | Open | [V22](#wave-one-follow-up) · [Cycle 05](#wave-one-fixes) |
| <a id="qi01"></a>[I01](INTEGRATION_TEST_MATRIX.md#i01) | Build and origin check | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [H01](#hosted-runs) |
| <a id="qi02"></a>[I02](INTEGRATION_TEST_MATRIX.md#i02) | Portal login | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [H02](#hosted-runs) |
| <a id="qi03"></a>[I03](INTEGRATION_TEST_MATRIX.md#i03) | Portal data | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [H03](#hosted-runs) |
| <a id="qi04"></a>[I04](INTEGRATION_TEST_MATRIX.md#i04) | Identity dependency unavailable | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (local) | [H08](#hosted-runs) |
| <a id="qi05"></a>[I05](INTEGRATION_TEST_MATRIX.md#i05) | Entitlement unavailable | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (local) | [R08](#runtime-runs) |
| <a id="qi06"></a>[I06](INTEGRATION_TEST_MATRIX.md#i06) | Registration to ERP | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Not Run | — |
| <a id="qi07"></a>[I07](INTEGRATION_TEST_MATRIX.md#i07) | Company isolation | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (local) | [R10, H10, C01–C02](#close-runs) |
| <a id="qi08"></a>[I08](INTEGRATION_TEST_MATRIX.md#i08) | ERP session | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [ZG-03 · real idle](FINAL_ACCEPTANCE_REVIEW.md#zg03-real-idle)
| <a id="qi09"></a>[I09](INTEGRATION_TEST_MATRIX.md#i09) | Browser and service routing | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [R04, H02–H05, C03](#close-runs) |
| <a id="qi10"></a>[I10](INTEGRATION_TEST_MATRIX.md#i10) | Upgrade and cache | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Pass (trial) | [ZG-03 · warm and clean](FINAL_ACCEPTANCE_REVIEW.md#zg03-hosted) |
| <a id="qi11"></a>[I11](INTEGRATION_TEST_MATRIX.md#i11) | Recovery and retries | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Not Run | — |
| <a id="qi12"></a>[I12](INTEGRATION_TEST_MATRIX.md#i12) | Profile isolation | [Matrix](INTEGRATION_TEST_MATRIX.md) | Platform QA | Deferred | [H06, C05](#close-runs) |
| <a id="qu01"></a>[U01](RESPONSIVE_UI_QA_MATRIX.md#u01) | Register and paging | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [V17](#wave-one-follow-up) · [V23–V25, V27](#wave-one-output) · [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qu02"></a>[U02](RESPONSIVE_UI_QA_MATRIX.md#u02) | Filter panel | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qu03"></a>[U03](RESPONSIVE_UI_QA_MATRIX.md#u03) | Financial editor | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [V13](#wave-one-follow-up) · [V27](#wave-one-output) · [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qu04"></a>[U04](RESPONSIVE_UI_QA_MATRIX.md#u04) | Line editor | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qu05"></a>[U05](RESPONSIVE_UI_QA_MATRIX.md#u05) | Dialog and overlay | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout) |
| <a id="qu06"></a>[U06](RESPONSIVE_UI_QA_MATRIX.md#u06) | Reports and output | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Open | [V28](#wave-one-output) · [Cycle 05](#wave-one-fixes) · [Cycle 09](#wave-one-devices) · [Cycle 10](#wave-one-layout) · [Z2-04](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) |
| <a id="qu07"></a>[U07](RESPONSIVE_UI_QA_MATRIX.md#u07) | Portal and ERP entry | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Not Run | — |
| <a id="qu08"></a>[U08](RESPONSIVE_UI_QA_MATRIX.md#u08) | Accessible interaction | [Matrix](RESPONSIVE_UI_QA_MATRIX.md) | UI QA | Not Run | — |

<a id="variants"></a>

## Root variants

These 200 focused checks extend the 81 core definitions. Each K links to a proposed action and acceptance check. X lists the comparison endpoints. Select the relevant [regression packs](REGRESSION_TEST_MATRIX.md#variants) and record role, state, branch and mode separately in the [attempt log](#attempts). Lead roles are proposals. Count a shared execution once across all references.

Use separate results for an available preview, a simulated operation and the intended business outcome. A source limitation is a planning constraint. All variants start Not Run. At execution, record unavailable required operations as Blocked with the reason and owner.

### Access and finance · K001–K043

| Variant | Action and expected result | Impact | Packs | Proposed lead | Status | Attempts |
| --- | --- | --- | --- | --- | --- | --- |
| <a id="k001"></a>K001 | [/access](IMPACT_ACCESS_AND_FINANCE.md#detail-001) | [X37](CROSS_SCREEN_IMPACT_REGISTER.md#x37) | [R01](REGRESSION_TEST_MATRIX.md#r01) [R09](REGRESSION_TEST_MATRIX.md#r09) | Platform | Not Run | — |
| <a id="k002"></a>K002 | [/auth](IMPACT_ACCESS_AND_FINANCE.md#detail-002) | [X38](CROSS_SCREEN_IMPACT_REGISTER.md#x38) | [R01](REGRESSION_TEST_MATRIX.md#r01) [R11](REGRESSION_TEST_MATRIX.md#r11) | Platform | Not Run | — |
| <a id="k003"></a>K003 | [/error](IMPACT_ACCESS_AND_FINANCE.md#detail-003) | [X39](CROSS_SCREEN_IMPACT_REGISTER.md#x39) | [R01](REGRESSION_TEST_MATRIX.md#r01) [R10](REGRESSION_TEST_MATRIX.md#r10) | Platform | Not Run | — |
| <a id="k004"></a>K004 | [/MonthlyPosting](IMPACT_ACCESS_AND_FINANCE.md#detail-004) | [X40](CROSS_SCREEN_IMPACT_REGISTER.md#x40) | [R03](REGRESSION_TEST_MATRIX.md#r03) | Finance and procurement | Not Run | — |
| <a id="k005"></a>K005 | [/Accruals](IMPACT_ACCESS_AND_FINANCE.md#detail-005) | [X41](CROSS_SCREEN_IMPACT_REGISTER.md#x41) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance and procurement | Not Run | — |
| <a id="k006"></a>K006 | [/Amortization](IMPACT_ACCESS_AND_FINANCE.md#detail-006) | [X42](CROSS_SCREEN_IMPACT_REGISTER.md#x42) | [R03](REGRESSION_TEST_MATRIX.md#r03) | Finance and procurement | Not Run | — |
| <a id="k007"></a>K007 | [/Provision](IMPACT_ACCESS_AND_FINANCE.md#detail-007) | [X43](CROSS_SCREEN_IMPACT_REGISTER.md#x43) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R06](REGRESSION_TEST_MATRIX.md#r06) | Finance and procurement | Not Run | — |
| <a id="k008"></a>K008 | [/GoodsReceivedNote](IMPACT_ACCESS_AND_FINANCE.md#detail-008) | [X44](CROSS_SCREEN_IMPACT_REGISTER.md#x44) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Finance and procurement | Not Run | — |
| <a id="k009"></a>K009 | [/InvoiceBase](IMPACT_ACCESS_AND_FINANCE.md#detail-009) | [X45](CROSS_SCREEN_IMPACT_REGISTER.md#x45) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance and procurement | Not Run | — |
| <a id="k010"></a>K010 | [/MiscInvoiceItem](IMPACT_ACCESS_AND_FINANCE.md#detail-010) | [X46](CROSS_SCREEN_IMPACT_REGISTER.md#x46) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R10](REGRESSION_TEST_MATRIX.md#r10) | Finance | Open | [ZR-01](#zr-01) |
| <a id="k011"></a>K011 | [/PaymentDetail](IMPACT_ACCESS_AND_FINANCE.md#detail-011) | [X47](CROSS_SCREEN_IMPACT_REGISTER.md#x47) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R10](REGRESSION_TEST_MATRIX.md#r10) | Treasury | Open | [ZR-01](#zr-01) |
| <a id="k012"></a>K012 | [/PurchaseOrder](IMPACT_ACCESS_AND_FINANCE.md#detail-012) | [X48](CROSS_SCREEN_IMPACT_REGISTER.md#x48) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k013"></a>K013 | [/PurchaseRequest](IMPACT_ACCESS_AND_FINANCE.md#detail-013) | [X49](CROSS_SCREEN_IMPACT_REGISTER.md#x49) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k014"></a>K014 | [/PurchaseRequestDetail](IMPACT_ACCESS_AND_FINANCE.md#detail-014) | [X50](CROSS_SCREEN_IMPACT_REGISTER.md#x50) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k015"></a>K015 | [/PurchaseReturn](IMPACT_ACCESS_AND_FINANCE.md#detail-015) | [X51](CROSS_SCREEN_IMPACT_REGISTER.md#x51) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R03](REGRESSION_TEST_MATRIX.md#r03) | Inventory | Not Run | — |
| <a id="k016"></a>K016 | [/PurchaseReturnDetail](IMPACT_ACCESS_AND_FINANCE.md#detail-016) | [X52](CROSS_SCREEN_IMPACT_REGISTER.md#x52) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k017"></a>K017 | [/TrafficFine](IMPACT_ACCESS_AND_FINANCE.md#detail-017) | [X53](CROSS_SCREEN_IMPACT_REGISTER.md#x53) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R07](REGRESSION_TEST_MATRIX.md#r07) | Rental | Not Run | — |
| <a id="k018"></a>K018 | [/UserGuide](IMPACT_ACCESS_AND_FINANCE.md#detail-018) | [X54](CROSS_SCREEN_IMPACT_REGISTER.md#x54) | [R10](REGRESSION_TEST_MATRIX.md#r10) | UI QA | Not Run | — |
| <a id="k019"></a>K019 | [/dashboard](IMPACT_ACCESS_AND_FINANCE.md#detail-019) | [X55](CROSS_SCREEN_IMPACT_REGISTER.md#x55) | [R01](REGRESSION_TEST_MATRIX.md#r01) [R12](REGRESSION_TEST_MATRIX.md#r12) | Platform | Not Run | — |
| <a id="k020"></a>K020 | [/AccountSetting](IMPACT_ACCESS_AND_FINANCE.md#detail-020) | [X56](CROSS_SCREEN_IMPACT_REGISTER.md#x56) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k021"></a>K021 | [/Journal](IMPACT_ACCESS_AND_FINANCE.md#detail-021) | [X57](CROSS_SCREEN_IMPACT_REGISTER.md#x57) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Not Run | — |
| <a id="k022"></a>K022 | [/FinancialReportSettings](IMPACT_ACCESS_AND_FINANCE.md#detail-022) | [X58](CROSS_SCREEN_IMPACT_REGISTER.md#x58) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k023"></a>K023 | [/CurrencyRevaluation](IMPACT_ACCESS_AND_FINANCE.md#detail-023) | [X59](CROSS_SCREEN_IMPACT_REGISTER.md#x59) | [R03](REGRESSION_TEST_MATRIX.md#r03) | Finance | Not Run | — |
| <a id="k024"></a>K024 | [/CashFlowStatement](IMPACT_ACCESS_AND_FINANCE.md#detail-024) | [X60](CROSS_SCREEN_IMPACT_REGISTER.md#x60) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k025"></a>K025 | [/BalanceSheet](IMPACT_ACCESS_AND_FINANCE.md#detail-025) | [X61](CROSS_SCREEN_IMPACT_REGISTER.md#x61) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k026"></a>K026 | [/BalanceSheetMonthWise](IMPACT_ACCESS_AND_FINANCE.md#detail-026) | [X62](CROSS_SCREEN_IMPACT_REGISTER.md#x62) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k027"></a>K027 | [/IncomeStatement](IMPACT_ACCESS_AND_FINANCE.md#detail-027) | [X63](CROSS_SCREEN_IMPACT_REGISTER.md#x63) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k028"></a>K028 | [/VehicleIncomeStatement](IMPACT_ACCESS_AND_FINANCE.md#detail-028) | [X64](CROSS_SCREEN_IMPACT_REGISTER.md#x64) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Not Run | — |
| <a id="k029"></a>K029 | [/IncomeComparison](IMPACT_ACCESS_AND_FINANCE.md#detail-029) | [X65](CROSS_SCREEN_IMPACT_REGISTER.md#x65) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k030"></a>K030 | [/IncomeStatement2](IMPACT_ACCESS_AND_FINANCE.md#detail-030) | [X66](CROSS_SCREEN_IMPACT_REGISTER.md#x66) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k031"></a>K031 | [/IncomeStatementYtd](IMPACT_ACCESS_AND_FINANCE.md#detail-031) | [X67](CROSS_SCREEN_IMPACT_REGISTER.md#x67) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k032"></a>K032 | [/IncomeStatementYtd2](IMPACT_ACCESS_AND_FINANCE.md#detail-032) | [X68](CROSS_SCREEN_IMPACT_REGISTER.md#x68) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k033"></a>K033 | [/IncomeStatementFy](IMPACT_ACCESS_AND_FINANCE.md#detail-033) | [X69](CROSS_SCREEN_IMPACT_REGISTER.md#x69) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k034"></a>K034 | [/IncomeStatementFy2](IMPACT_ACCESS_AND_FINANCE.md#detail-034) | [X70](CROSS_SCREEN_IMPACT_REGISTER.md#x70) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k035"></a>K035 | [/FiscalYear](IMPACT_ACCESS_AND_FINANCE.md#detail-035) | [X71](CROSS_SCREEN_IMPACT_REGISTER.md#x71) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k036"></a>K036 | [/MonthClose](IMPACT_ACCESS_AND_FINANCE.md#detail-036) | [X72](CROSS_SCREEN_IMPACT_REGISTER.md#x72) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k037"></a>K037 | [/openingBalances](IMPACT_ACCESS_AND_FINANCE.md#detail-037) | [X73](CROSS_SCREEN_IMPACT_REGISTER.md#x73) | [R03](REGRESSION_TEST_MATRIX.md#r03) | Finance | Not Run | — |
| <a id="k038"></a>K038 | [/Budget](IMPACT_ACCESS_AND_FINANCE.md#detail-038) | [X74](CROSS_SCREEN_IMPACT_REGISTER.md#x74) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k039"></a>K039 | [/BudgetVariance](IMPACT_ACCESS_AND_FINANCE.md#detail-039) | [X75](CROSS_SCREEN_IMPACT_REGISTER.md#x75) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k040"></a>K040 | [/BillingInvoice](IMPACT_ACCESS_AND_FINANCE.md#detail-040) | [X76](CROSS_SCREEN_IMPACT_REGISTER.md#x76) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Not Run | — |
| <a id="k041"></a>K041 | [/BillSettings](IMPACT_ACCESS_AND_FINANCE.md#detail-041) | [X77](CROSS_SCREEN_IMPACT_REGISTER.md#x77) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k042"></a>K042 | [/DataEntryCorrection](IMPACT_ACCESS_AND_FINANCE.md#detail-042) | [X78](CROSS_SCREEN_IMPACT_REGISTER.md#x78) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R09](REGRESSION_TEST_MATRIX.md#r09) | Finance | Not Run | — |
| <a id="k043"></a>K043 | [/DataEntryCorrectionModel](IMPACT_ACCESS_AND_FINANCE.md#detail-043) | [X79](CROSS_SCREEN_IMPACT_REGISTER.md#x79) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |

### Fleet and operations · K044–K096

| Variant | Action and expected result | Impact | Packs | Proposed lead | Status | Attempts |
| --- | --- | --- | --- | --- | --- | --- |
| <a id="k044"></a>K044 | [/DeliveryNote](IMPACT_FLEET_AND_OPERATIONS.md#detail-044) | [X80](CROSS_SCREEN_IMPACT_REGISTER.md#x80) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k045"></a>K045 | [/Equipment](IMPACT_FLEET_AND_OPERATIONS.md#detail-045) | [X81](CROSS_SCREEN_IMPACT_REGISTER.md#x81) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R10](REGRESSION_TEST_MATRIX.md#r10) | Operations | Open | [ZR-01](#zr-01) |
| <a id="k046"></a>K046 | [/EquipmentQuotation](IMPACT_FLEET_AND_OPERATIONS.md#detail-046) | [X82](CROSS_SCREEN_IMPACT_REGISTER.md#x82) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k047"></a>K047 | [/EquipmentMasterAgreement](IMPACT_FLEET_AND_OPERATIONS.md#detail-047) | [X83](CROSS_SCREEN_IMPACT_REGISTER.md#x83) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k048"></a>K048 | [/Fleet](IMPACT_FLEET_AND_OPERATIONS.md#detail-048) | [X84](CROSS_SCREEN_IMPACT_REGISTER.md#x84) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k049"></a>K049 | [/SalesAgreement](IMPACT_FLEET_AND_OPERATIONS.md#detail-049) | [X85](CROSS_SCREEN_IMPACT_REGISTER.md#x85) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R03](REGRESSION_TEST_MATRIX.md#r03) | Rental | Not Run | — |
| <a id="k050"></a>K050 | [/DueInstallments](IMPACT_FLEET_AND_OPERATIONS.md#detail-050) | [X86](CROSS_SCREEN_IMPACT_REGISTER.md#x86) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Not Run | — |
| <a id="k051"></a>K051 | [/SalesQuotation](IMPACT_FLEET_AND_OPERATIONS.md#detail-051) | [X87](CROSS_SCREEN_IMPACT_REGISTER.md#x87) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R03](REGRESSION_TEST_MATRIX.md#r03) | Rental | Not Run | — |
| <a id="k052"></a>K052 | [/ServiceChecklistItem1](IMPACT_FLEET_AND_OPERATIONS.md#detail-052) | [X88](CROSS_SCREEN_IMPACT_REGISTER.md#x88) | [R10](REGRESSION_TEST_MATRIX.md#r10) [R09](REGRESSION_TEST_MATRIX.md#r09) | UI QA | Not Run | — |
| <a id="k053"></a>K053 | [/ServiceItem](IMPACT_FLEET_AND_OPERATIONS.md#detail-053) | [X89](CROSS_SCREEN_IMPACT_REGISTER.md#x89) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k054"></a>K054 | [/SourceCode](IMPACT_FLEET_AND_OPERATIONS.md#detail-054) | [X90](CROSS_SCREEN_IMPACT_REGISTER.md#x90) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k055"></a>K055 | [/FleetVehicle](IMPACT_FLEET_AND_OPERATIONS.md#detail-055) | [X91](CROSS_SCREEN_IMPACT_REGISTER.md#x91) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Not Run | — |
| <a id="k056"></a>K056 | [/FleetVehicleType](IMPACT_FLEET_AND_OPERATIONS.md#detail-056) | [X92](CROSS_SCREEN_IMPACT_REGISTER.md#x92) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Not Run | — |
| <a id="k057"></a>K057 | [/VehicleQRLabel](IMPACT_FLEET_AND_OPERATIONS.md#detail-057) | [X93](CROSS_SCREEN_IMPACT_REGISTER.md#x93) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R10](REGRESSION_TEST_MATRIX.md#r10) | Operations | Not Run | — |
| <a id="k058"></a>K058 | [/RepairVehicleDamages](IMPACT_FLEET_AND_OPERATIONS.md#detail-058) | [X94](CROSS_SCREEN_IMPACT_REGISTER.md#x94) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k059"></a>K059 | [/RepairedDamagesHistory](IMPACT_FLEET_AND_OPERATIONS.md#detail-059) | [X95](CROSS_SCREEN_IMPACT_REGISTER.md#x95) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Not Run | — |
| <a id="k060"></a>K060 | [/FleetVehicleService](IMPACT_FLEET_AND_OPERATIONS.md#detail-060) | [X96](CROSS_SCREEN_IMPACT_REGISTER.md#x96) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k061"></a>K061 | [/FleetAlerts](IMPACT_FLEET_AND_OPERATIONS.md#detail-061) | [X97](CROSS_SCREEN_IMPACT_REGISTER.md#x97) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Not Run | — |
| <a id="k062"></a>K062 | [/FleetServiceLog](IMPACT_FLEET_AND_OPERATIONS.md#detail-062) | [X98](CROSS_SCREEN_IMPACT_REGISTER.md#x98) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k063"></a>K063 | [/FleetServiceBookings](IMPACT_FLEET_AND_OPERATIONS.md#detail-063) | [X99](CROSS_SCREEN_IMPACT_REGISTER.md#x99) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Not Run | — |
| <a id="k064"></a>K064 | [/FleetAccidents](IMPACT_FLEET_AND_OPERATIONS.md#detail-064) | [X100](CROSS_SCREEN_IMPACT_REGISTER.md#x100) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Not Run | — |
| <a id="k065"></a>K065 | [/FleetDailyServiceLogs](IMPACT_FLEET_AND_OPERATIONS.md#detail-065) | [X101](CROSS_SCREEN_IMPACT_REGISTER.md#x101) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Not Run | — |
| <a id="k066"></a>K066 | [/FleetDownloadProcessFines](IMPACT_FLEET_AND_OPERATIONS.md#detail-066) | [X102](CROSS_SCREEN_IMPACT_REGISTER.md#x102) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k067"></a>K067 | [/FleetDownloadProcessTolls](IMPACT_FLEET_AND_OPERATIONS.md#detail-067) | [X103](CROSS_SCREEN_IMPACT_REGISTER.md#x103) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k068"></a>K068 | [/FleetDownloadProcessDarbTolls](IMPACT_FLEET_AND_OPERATIONS.md#detail-068) | [X104](CROSS_SCREEN_IMPACT_REGISTER.md#x104) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k069"></a>K069 | [/FleetVehicleTracker](IMPACT_FLEET_AND_OPERATIONS.md#detail-069) | [X105](CROSS_SCREEN_IMPACT_REGISTER.md#x105) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R10](REGRESSION_TEST_MATRIX.md#r10) | Operations | Not Run | — |
| <a id="k070"></a>K070 | [/LeaseCustomerSms](IMPACT_FLEET_AND_OPERATIONS.md#detail-070) | [X106](CROSS_SCREEN_IMPACT_REGISTER.md#x106) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R07](REGRESSION_TEST_MATRIX.md#r07) | Rental | Not Run | — |
| <a id="k071"></a>K071 | [/LeaseMasterAgreement](IMPACT_FLEET_AND_OPERATIONS.md#detail-071) | [X107](CROSS_SCREEN_IMPACT_REGISTER.md#x107) | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Not Run | — |
| <a id="k072"></a>K072 | [/LeaseClause](IMPACT_FLEET_AND_OPERATIONS.md#detail-072) | [X108](CROSS_SCREEN_IMPACT_REGISTER.md#x108) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R09](REGRESSION_TEST_MATRIX.md#r09) | Rental | Not Run | — |
| <a id="k073"></a>K073 | [/LeaseCostParameter](IMPACT_FLEET_AND_OPERATIONS.md#detail-073) | [X109](CROSS_SCREEN_IMPACT_REGISTER.md#x109) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R09](REGRESSION_TEST_MATRIX.md#r09) | Rental | Not Run | — |
| <a id="k074"></a>K074 | [/LeaseCostSetting](IMPACT_FLEET_AND_OPERATIONS.md#detail-074) | [X110](CROSS_SCREEN_IMPACT_REGISTER.md#x110) | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Not Run | — |
| <a id="k075"></a>K075 | [/LeaseTariff](IMPACT_FLEET_AND_OPERATIONS.md#detail-075) | [X111](CROSS_SCREEN_IMPACT_REGISTER.md#x111) | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Not Run | — |
| <a id="k076"></a>K076 | [/closedLeaseAgreements](IMPACT_FLEET_AND_OPERATIONS.md#detail-076) | [X112](CROSS_SCREEN_IMPACT_REGISTER.md#x112) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R12](REGRESSION_TEST_MATRIX.md#r12) | Rental | Not Run | — |
| <a id="k077"></a>K077 | [/LimoQuotation](IMPACT_FLEET_AND_OPERATIONS.md#detail-077) | [X113](CROSS_SCREEN_IMPACT_REGISTER.md#x113) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k078"></a>K078 | [/Location](IMPACT_FLEET_AND_OPERATIONS.md#detail-078) | [X114](CROSS_SCREEN_IMPACT_REGISTER.md#x114) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k079"></a>K079 | [/LimousineTariff](IMPACT_FLEET_AND_OPERATIONS.md#detail-079) | [X115](CROSS_SCREEN_IMPACT_REGISTER.md#x115) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k080"></a>K080 | [/LimousineTariffReport](IMPACT_FLEET_AND_OPERATIONS.md#detail-080) | [X116](CROSS_SCREEN_IMPACT_REGISTER.md#x116) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Open | [Z6-05](#z6-reports) |
| <a id="k081"></a>K081 | [/LimousineUtilizationReport](IMPACT_FLEET_AND_OPERATIONS.md#detail-081) | [X117](CROSS_SCREEN_IMPACT_REGISTER.md#x117) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Open | [Z6-05](#z6-reports) |
| <a id="k082"></a>K082 | [/ChauffeurForcedAllocationsReport](IMPACT_FLEET_AND_OPERATIONS.md#detail-082) | [X118](CROSS_SCREEN_IMPACT_REGISTER.md#x118) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Open | [Z6-05](#z6-reports) |
| <a id="k083"></a>K083 | [/TripType](IMPACT_FLEET_AND_OPERATIONS.md#detail-083) | [X119](CROSS_SCREEN_IMPACT_REGISTER.md#x119) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R09](REGRESSION_TEST_MATRIX.md#r09) | Operations | Not Run | — |
| <a id="k084"></a>K084 | [/TripGridCustomization](IMPACT_FLEET_AND_OPERATIONS.md#detail-084) | [X120](CROSS_SCREEN_IMPACT_REGISTER.md#x120) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R10](REGRESSION_TEST_MATRIX.md#r10) | Operations | Not Run | — |
| <a id="k085"></a>K085 | [/CustodyMovement](IMPACT_FLEET_AND_OPERATIONS.md#detail-085) | [X121](CROSS_SCREEN_IMPACT_REGISTER.md#x121) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k086"></a>K086 | [/DeliveryMovement](IMPACT_FLEET_AND_OPERATIONS.md#detail-086) | [X122](CROSS_SCREEN_IMPACT_REGISTER.md#x122) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Not Run | — |
| <a id="k087"></a>K087 | [/NRM](IMPACT_FLEET_AND_OPERATIONS.md#detail-087) | [X123](CROSS_SCREEN_IMPACT_REGISTER.md#x123) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k088"></a>K088 | [/Workshop](IMPACT_FLEET_AND_OPERATIONS.md#detail-088) | [X124](CROSS_SCREEN_IMPACT_REGISTER.md#x124) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k089"></a>K089 | [/WorkshopMovement](IMPACT_FLEET_AND_OPERATIONS.md#detail-089) | [X125](CROSS_SCREEN_IMPACT_REGISTER.md#x125) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k090"></a>K090 | [/collectionMovement](IMPACT_FLEET_AND_OPERATIONS.md#detail-090) | [X126](CROSS_SCREEN_IMPACT_REGISTER.md#x126) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R05](REGRESSION_TEST_MATRIX.md#r05) | Operations | Not Run | — |
| <a id="k091"></a>K091 | [/logsMovement](IMPACT_FLEET_AND_OPERATIONS.md#detail-091) | [X127](CROSS_SCREEN_IMPACT_REGISTER.md#x127) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R12](REGRESSION_TEST_MATRIX.md#r12) | Operations | Not Run | — |
| <a id="k092"></a>K092 | [/DriverTimeSheet](IMPACT_FLEET_AND_OPERATIONS.md#detail-092) | [X128](CROSS_SCREEN_IMPACT_REGISTER.md#x128) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R08](REGRESSION_TEST_MATRIX.md#r08) | Operations | Not Run | — |
| <a id="k093"></a>K093 | [/RentalTariff](IMPACT_FLEET_AND_OPERATIONS.md#detail-093) | [X129](CROSS_SCREEN_IMPACT_REGISTER.md#x129) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R09](REGRESSION_TEST_MATRIX.md#r09) | Rental | Not Run | — |
| <a id="k094"></a>K094 | [/RentalQuotation](IMPACT_FLEET_AND_OPERATIONS.md#detail-094) | [X130](CROSS_SCREEN_IMPACT_REGISTER.md#x130) | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Not Run | — |
| <a id="k095"></a>K095 | [/MasterAgreement](IMPACT_FLEET_AND_OPERATIONS.md#detail-095) | [X131](CROSS_SCREEN_IMPACT_REGISTER.md#x131) | [R05](REGRESSION_TEST_MATRIX.md#r05) | Rental | Not Run | — |
| <a id="k096"></a>K096 | [/RentalPlanner](IMPACT_FLEET_AND_OPERATIONS.md#detail-096) | [X132](CROSS_SCREEN_IMPACT_REGISTER.md#x132) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R07](REGRESSION_TEST_MATRIX.md#r07) | Rental | Not Run | — |

### People and supply · K097–K150

| Variant | Action and expected result | Impact | Packs | Proposed lead | Status | Attempts |
| --- | --- | --- | --- | --- | --- | --- |
| <a id="k097"></a>K097 | [/Staff](IMPACT_PEOPLE_AND_SUPPLY.md#detail-097) | [X133](CROSS_SCREEN_IMPACT_REGISTER.md#x133) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k098"></a>K098 | [/StaffBalancesSummary](IMPACT_PEOPLE_AND_SUPPLY.md#detail-098) | [X134](CROSS_SCREEN_IMPACT_REGISTER.md#x134) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | HR and payroll | Not Run | — |
| <a id="k099"></a>K099 | [/StaffOverTime](IMPACT_PEOPLE_AND_SUPPLY.md#detail-099) | [X135](CROSS_SCREEN_IMPACT_REGISTER.md#x135) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k100"></a>K100 | [/StaffDutySchedule](IMPACT_PEOPLE_AND_SUPPLY.md#detail-100) | [X136](CROSS_SCREEN_IMPACT_REGISTER.md#x136) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k101"></a>K101 | [/Designations](IMPACT_PEOPLE_AND_SUPPLY.md#detail-101) | [X137](CROSS_SCREEN_IMPACT_REGISTER.md#x137) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k102"></a>K102 | [/staffAlerts](IMPACT_PEOPLE_AND_SUPPLY.md#detail-102) | [X138](CROSS_SCREEN_IMPACT_REGISTER.md#x138) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | HR and payroll | Not Run | — |
| <a id="k103"></a>K103 | [/Alerts](IMPACT_PEOPLE_AND_SUPPLY.md#detail-103) | [X139](CROSS_SCREEN_IMPACT_REGISTER.md#x139) | [R05](REGRESSION_TEST_MATRIX.md#r05) [R12](REGRESSION_TEST_MATRIX.md#r12) | Rental | Not Run | — |
| <a id="k104"></a>K104 | [/DebtCollection](IMPACT_PEOPLE_AND_SUPPLY.md#detail-104) | [X140](CROSS_SCREEN_IMPACT_REGISTER.md#x140) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R05](REGRESSION_TEST_MATRIX.md#r05) | Treasury | Not Run | — |
| <a id="k105"></a>K105 | [/followUpReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-105) | [X141](CROSS_SCREEN_IMPACT_REGISTER.md#x141) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R12](REGRESSION_TEST_MATRIX.md#r12) | Treasury | Open | [Z6-05](#z6-reports) |
| <a id="k106"></a>K106 | [/BalancesSummary](IMPACT_PEOPLE_AND_SUPPLY.md#detail-106) | [X142](CROSS_SCREEN_IMPACT_REGISTER.md#x142) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R12](REGRESSION_TEST_MATRIX.md#r12) | Treasury | Not Run | — |
| <a id="k107"></a>K107 | [/ReceivableAgeAnalysis](IMPACT_PEOPLE_AND_SUPPLY.md#detail-107) | [X143](CROSS_SCREEN_IMPACT_REGISTER.md#x143) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R12](REGRESSION_TEST_MATRIX.md#r12) | Treasury | Not Run | — |
| <a id="k108"></a>K108 | [/StaffTimesheet](IMPACT_PEOPLE_AND_SUPPLY.md#detail-108) | [X144](CROSS_SCREEN_IMPACT_REGISTER.md#x144) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k109"></a>K109 | [/HRM/Reports](IMPACT_PEOPLE_AND_SUPPLY.md#detail-109) | [X145](CROSS_SCREEN_IMPACT_REGISTER.md#x145) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | HR and payroll | Open | [Z6-05](#z6-reports) |
| <a id="k110"></a>K110 | [/ProcessLeaveSalary](IMPACT_PEOPLE_AND_SUPPLY.md#detail-110) | [X146](CROSS_SCREEN_IMPACT_REGISTER.md#x146) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k111"></a>K111 | [/FinalSettlementProcess](IMPACT_PEOPLE_AND_SUPPLY.md#detail-111) | [X147](CROSS_SCREEN_IMPACT_REGISTER.md#x147) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k112"></a>K112 | [/PaySlips](IMPACT_PEOPLE_AND_SUPPLY.md#detail-112) | [X148](CROSS_SCREEN_IMPACT_REGISTER.md#x148) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | HR and payroll | Not Run | — |
| <a id="k113"></a>K113 | [/Attendance](IMPACT_PEOPLE_AND_SUPPLY.md#detail-113) | [X149](CROSS_SCREEN_IMPACT_REGISTER.md#x149) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k114"></a>K114 | [/Deduction](IMPACT_PEOPLE_AND_SUPPLY.md#detail-114) | [X150](CROSS_SCREEN_IMPACT_REGISTER.md#x150) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k115"></a>K115 | [/Holiday](IMPACT_PEOPLE_AND_SUPPLY.md#detail-115) | [X151](CROSS_SCREEN_IMPACT_REGISTER.md#x151) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k116"></a>K116 | [/Leave](IMPACT_PEOPLE_AND_SUPPLY.md#detail-116) | [X152](CROSS_SCREEN_IMPACT_REGISTER.md#x152) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k117"></a>K117 | [/LeaveType](IMPACT_PEOPLE_AND_SUPPLY.md#detail-117) | [X153](CROSS_SCREEN_IMPACT_REGISTER.md#x153) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k118"></a>K118 | [/Overtime](IMPACT_PEOPLE_AND_SUPPLY.md#detail-118) | [X154](CROSS_SCREEN_IMPACT_REGISTER.md#x154) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k119"></a>K119 | [/Shift](IMPACT_PEOPLE_AND_SUPPLY.md#detail-119) | [X155](CROSS_SCREEN_IMPACT_REGISTER.md#x155) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k120"></a>K120 | [/StaffTimesheets](IMPACT_PEOPLE_AND_SUPPLY.md#detail-120) | [X156](CROSS_SCREEN_IMPACT_REGISTER.md#x156) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R10](REGRESSION_TEST_MATRIX.md#r10) | HR and payroll | Not Run | — |
| <a id="k121"></a>K121 | [/Department](IMPACT_PEOPLE_AND_SUPPLY.md#detail-121) | [X157](CROSS_SCREEN_IMPACT_REGISTER.md#x157) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k122"></a>K122 | [/LeaveOpeningBalance](IMPACT_PEOPLE_AND_SUPPLY.md#detail-122) | [X158](CROSS_SCREEN_IMPACT_REGISTER.md#x158) | [R08](REGRESSION_TEST_MATRIX.md#r08) | HR and payroll | Not Run | — |
| <a id="k123"></a>K123 | [/Setting](IMPACT_PEOPLE_AND_SUPPLY.md#detail-123) | [X159](CROSS_SCREEN_IMPACT_REGISTER.md#x159) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R10](REGRESSION_TEST_MATRIX.md#r10) | HR and payroll | Open | [ZR-01](#zr-01) |
| <a id="k124"></a>K124 | [/StaffRole](IMPACT_PEOPLE_AND_SUPPLY.md#detail-124) | [X160](CROSS_SCREEN_IMPACT_REGISTER.md#x160) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | HR and payroll | Not Run | — |
| <a id="k125"></a>K125 | [/UnitsOfMeasures](IMPACT_PEOPLE_AND_SUPPLY.md#detail-125) | [X161](CROSS_SCREEN_IMPACT_REGISTER.md#x161) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R09](REGRESSION_TEST_MATRIX.md#r09) | Inventory | Not Run | — |
| <a id="k126"></a>K126 | [/ItemTypes](IMPACT_PEOPLE_AND_SUPPLY.md#detail-126) | [X162](CROSS_SCREEN_IMPACT_REGISTER.md#x162) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R09](REGRESSION_TEST_MATRIX.md#r09) | Inventory | Not Run | — |
| <a id="k127"></a>K127 | [/ItemIssueItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-127) | [X163](CROSS_SCREEN_IMPACT_REGISTER.md#x163) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k128"></a>K128 | [/ItemRequisition](IMPACT_PEOPLE_AND_SUPPLY.md#detail-128) | [X164](CROSS_SCREEN_IMPACT_REGISTER.md#x164) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k129"></a>K129 | [/ItemRequisitionItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-129) | [X165](CROSS_SCREEN_IMPACT_REGISTER.md#x165) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k130"></a>K130 | [/ItemReturnItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-130) | [X166](CROSS_SCREEN_IMPACT_REGISTER.md#x166) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k131"></a>K131 | [/StockTransferItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-131) | [X167](CROSS_SCREEN_IMPACT_REGISTER.md#x167) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R10](REGRESSION_TEST_MATRIX.md#r10) | Inventory | Open | [ZR-01](#zr-01) |
| <a id="k132"></a>K132 | [/PurchaseOrdersDetailReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-132) | [X168](CROSS_SCREEN_IMPACT_REGISTER.md#x168) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k133"></a>K133 | [/GrnPendingReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-133) | [X169](CROSS_SCREEN_IMPACT_REGISTER.md#x169) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k134"></a>K134 | [/ItemsReturnReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-134) | [X170](CROSS_SCREEN_IMPACT_REGISTER.md#x170) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k135"></a>K135 | [/DetailedStockReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-135) | [X171](CROSS_SCREEN_IMPACT_REGISTER.md#x171) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k136"></a>K136 | [/PartsMovingReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-136) | [X172](CROSS_SCREEN_IMPACT_REGISTER.md#x172) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k137"></a>K137 | [/ItemIssueReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-137) | [X173](CROSS_SCREEN_IMPACT_REGISTER.md#x173) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k138"></a>K138 | [/PurchaseDetailsReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-138) | [X174](CROSS_SCREEN_IMPACT_REGISTER.md#x174) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k139"></a>K139 | [/SupplierBalancesSummary](IMPACT_PEOPLE_AND_SUPPLY.md#detail-139) | [X175](CROSS_SCREEN_IMPACT_REGISTER.md#x175) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Treasury | Not Run | — |
| <a id="k140"></a>K140 | [/PayableAgeAnalysis](IMPACT_PEOPLE_AND_SUPPLY.md#detail-140) | [X176](CROSS_SCREEN_IMPACT_REGISTER.md#x176) | [R02](REGRESSION_TEST_MATRIX.md#r02) [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Treasury | Not Run | — |
| <a id="k141"></a>K141 | [/Transaction](IMPACT_PEOPLE_AND_SUPPLY.md#detail-141) | [X177](CROSS_SCREEN_IMPACT_REGISTER.md#x177) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k142"></a>K142 | [/TransactionItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-142) | [X178](CROSS_SCREEN_IMPACT_REGISTER.md#x178) | [R07](REGRESSION_TEST_MATRIX.md#r07) [R06](REGRESSION_TEST_MATRIX.md#r06) | Operations | Not Run | — |
| <a id="k143"></a>K143 | [/TransportationAgreementItem](IMPACT_PEOPLE_AND_SUPPLY.md#detail-143) | [X179](CROSS_SCREEN_IMPACT_REGISTER.md#x179) | [R07](REGRESSION_TEST_MATRIX.md#r07) | Operations | Not Run | — |
| <a id="k144"></a>K144 | [/JobEstimation](IMPACT_PEOPLE_AND_SUPPLY.md#detail-144) | [X180](CROSS_SCREEN_IMPACT_REGISTER.md#x180) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k145"></a>K145 | [/LubricationJob](IMPACT_PEOPLE_AND_SUPPLY.md#detail-145) | [X181](CROSS_SCREEN_IMPACT_REGISTER.md#x181) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R07](REGRESSION_TEST_MATRIX.md#r07) | Inventory | Not Run | — |
| <a id="k146"></a>K146 | [/JobCategory](IMPACT_PEOPLE_AND_SUPPLY.md#detail-146) | [X182](CROSS_SCREEN_IMPACT_REGISTER.md#x182) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R09](REGRESSION_TEST_MATRIX.md#r09) | Inventory | Not Run | — |
| <a id="k147"></a>K147 | [/LabourTariff](IMPACT_PEOPLE_AND_SUPPLY.md#detail-147) | [X183](CROSS_SCREEN_IMPACT_REGISTER.md#x183) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k148"></a>K148 | [/LabourActivities](IMPACT_PEOPLE_AND_SUPPLY.md#detail-148) | [X184](CROSS_SCREEN_IMPACT_REGISTER.md#x184) | [R06](REGRESSION_TEST_MATRIX.md#r06) | Inventory | Not Run | — |
| <a id="k149"></a>K149 | [/LabourActivitiesReport](IMPACT_PEOPLE_AND_SUPPLY.md#detail-149) | [X185](CROSS_SCREEN_IMPACT_REGISTER.md#x185) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R12](REGRESSION_TEST_MATRIX.md#r12) | Inventory | Open | [Z6-05](#z6-reports) |
| <a id="k150"></a>K150 | [/workshopVehicles](IMPACT_PEOPLE_AND_SUPPLY.md#detail-150) | [X186](CROSS_SCREEN_IMPACT_REGISTER.md#x186) | [R06](REGRESSION_TEST_MATRIX.md#r06) [R07](REGRESSION_TEST_MATRIX.md#r07) | Inventory | Not Run | — |

### Imports and controls · K151–K200

| Variant | Action and expected result | Impact | Packs | Proposed lead | Status | Attempts |
| --- | --- | --- | --- | --- | --- | --- |
| <a id="k151"></a>K151 | [/ImportVehicles](IMPACT_IMPORTS_AND_CONTROLS.md#detail-151) | [X187](CROSS_SCREEN_IMPACT_REGISTER.md#x187) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k152"></a>K152 | [/EmailTemplates](IMPACT_IMPORTS_AND_CONTROLS.md#detail-152) | [X188](CROSS_SCREEN_IMPACT_REGISTER.md#x188) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |
| <a id="k153"></a>K153 | [/CorrectVehicleStatus](IMPACT_IMPORTS_AND_CONTROLS.md#detail-153) | [X189](CROSS_SCREEN_IMPACT_REGISTER.md#x189) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k154"></a>K154 | [/ImportSalikTolls](IMPACT_IMPORTS_AND_CONTROLS.md#detail-154) | [X190](CROSS_SCREEN_IMPACT_REGISTER.md#x190) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k155"></a>K155 | [/ImportDarbTolls](IMPACT_IMPORTS_AND_CONTROLS.md#detail-155) | [X191](CROSS_SCREEN_IMPACT_REGISTER.md#x191) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k156"></a>K156 | [/ImportFines](IMPACT_IMPORTS_AND_CONTROLS.md#detail-156) | [X192](CROSS_SCREEN_IMPACT_REGISTER.md#x192) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k157"></a>K157 | [/ImportStaff](IMPACT_IMPORTS_AND_CONTROLS.md#detail-157) | [X193](CROSS_SCREEN_IMPACT_REGISTER.md#x193) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R08](REGRESSION_TEST_MATRIX.md#r08) | Data owner | Not Run | — |
| <a id="k158"></a>K158 | [/ImportSuppliers](IMPACT_IMPORTS_AND_CONTROLS.md#detail-158) | [X194](CROSS_SCREEN_IMPACT_REGISTER.md#x194) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R06](REGRESSION_TEST_MATRIX.md#r06) | Data owner | Not Run | — |
| <a id="k159"></a>K159 | [/ImportIndividualPartner](IMPACT_IMPORTS_AND_CONTROLS.md#detail-159) | [X195](CROSS_SCREEN_IMPACT_REGISTER.md#x195) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k160"></a>K160 | [/ImportCompanies](IMPACT_IMPORTS_AND_CONTROLS.md#detail-160) | [X196](CROSS_SCREEN_IMPACT_REGISTER.md#x196) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k161"></a>K161 | [/ImportCustomers](IMPACT_IMPORTS_AND_CONTROLS.md#detail-161) | [X197](CROSS_SCREEN_IMPACT_REGISTER.md#x197) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k162"></a>K162 | [/ImportAssets](IMPACT_IMPORTS_AND_CONTROLS.md#detail-162) | [X198](CROSS_SCREEN_IMPACT_REGISTER.md#x198) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R08](REGRESSION_TEST_MATRIX.md#r08) | Data owner | Not Run | — |
| <a id="k163"></a>K163 | [/ImportItems](IMPACT_IMPORTS_AND_CONTROLS.md#detail-163) | [X199](CROSS_SCREEN_IMPACT_REGISTER.md#x199) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R06](REGRESSION_TEST_MATRIX.md#r06) | Data owner | Not Run | — |
| <a id="k164"></a>K164 | [/ImportRentalAgreements](IMPACT_IMPORTS_AND_CONTROLS.md#detail-164) | [X200](CROSS_SCREEN_IMPACT_REGISTER.md#x200) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k165"></a>K165 | [/ImportClosedRentalAgreements](IMPACT_IMPORTS_AND_CONTROLS.md#detail-165) | [X201](CROSS_SCREEN_IMPACT_REGISTER.md#x201) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k166"></a>K166 | [/ImportLeaseAgreements](IMPACT_IMPORTS_AND_CONTROLS.md#detail-166) | [X202](CROSS_SCREEN_IMPACT_REGISTER.md#x202) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k167"></a>K167 | [/ImportClosedLeaseAgreements](IMPACT_IMPORTS_AND_CONTROLS.md#detail-167) | [X203](CROSS_SCREEN_IMPACT_REGISTER.md#x203) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k168"></a>K168 | [/Branch](IMPACT_IMPORTS_AND_CONTROLS.md#detail-168) | [X204](CROSS_SCREEN_IMPACT_REGISTER.md#x204) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R01](REGRESSION_TEST_MATRIX.md#r01) | Data owner | Not Run | — |
| <a id="k169"></a>K169 | [/ChecklistItem](IMPACT_IMPORTS_AND_CONTROLS.md#detail-169) | [X205](CROSS_SCREEN_IMPACT_REGISTER.md#x205) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k170"></a>K170 | [/ChangeVoucherNo](IMPACT_IMPORTS_AND_CONTROLS.md#detail-170) | [X206](CROSS_SCREEN_IMPACT_REGISTER.md#x206) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R02](REGRESSION_TEST_MATRIX.md#r02) | Data owner | Not Run | — |
| <a id="k171"></a>K171 | [/ContactGroup](IMPACT_IMPORTS_AND_CONTROLS.md#detail-171) | [X207](CROSS_SCREEN_IMPACT_REGISTER.md#x207) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R02](REGRESSION_TEST_MATRIX.md#r02) | Data owner | Not Run | — |
| <a id="k172"></a>K172 | [/CostCenter](IMPACT_IMPORTS_AND_CONTROLS.md#detail-172) | [X208](CROSS_SCREEN_IMPACT_REGISTER.md#x208) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R03](REGRESSION_TEST_MATRIX.md#r03) | Data owner | Not Run | — |
| <a id="k173"></a>K173 | [/Currency](IMPACT_IMPORTS_AND_CONTROLS.md#detail-173) | [X209](CROSS_SCREEN_IMPACT_REGISTER.md#x209) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R03](REGRESSION_TEST_MATRIX.md#r03) | Data owner | Not Run | — |
| <a id="k174"></a>K174 | [/ExchangeRate](IMPACT_IMPORTS_AND_CONTROLS.md#detail-174) | [X210](CROSS_SCREEN_IMPACT_REGISTER.md#x210) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R03](REGRESSION_TEST_MATRIX.md#r03) | Data owner | Not Run | — |
| <a id="k175"></a>K175 | [/Country](IMPACT_IMPORTS_AND_CONTROLS.md#detail-175) | [X211](CROSS_SCREEN_IMPACT_REGISTER.md#x211) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |
| <a id="k176"></a>K176 | [/SponserShip](IMPACT_IMPORTS_AND_CONTROLS.md#detail-176) | [X212](CROSS_SCREEN_IMPACT_REGISTER.md#x212) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R08](REGRESSION_TEST_MATRIX.md#r08) | Data owner | Not Run | — |
| <a id="k177"></a>K177 | [/CustomerProject](IMPACT_IMPORTS_AND_CONTROLS.md#detail-177) | [X213](CROSS_SCREEN_IMPACT_REGISTER.md#x213) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k178"></a>K178 | [/CustomerRequest](IMPACT_IMPORTS_AND_CONTROLS.md#detail-178) | [X214](CROSS_SCREEN_IMPACT_REGISTER.md#x214) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k179"></a>K179 | [/CustomLookup](IMPACT_IMPORTS_AND_CONTROLS.md#detail-179) | [X215](CROSS_SCREEN_IMPACT_REGISTER.md#x215) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |
| <a id="k180"></a>K180 | [/Industry](IMPACT_IMPORTS_AND_CONTROLS.md#detail-180) | [X216](CROSS_SCREEN_IMPACT_REGISTER.md#x216) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |
| <a id="k181"></a>K181 | [/Language](IMPACT_IMPORTS_AND_CONTROLS.md#detail-181) | [X217](CROSS_SCREEN_IMPACT_REGISTER.md#x217) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R10](REGRESSION_TEST_MATRIX.md#r10) | Data owner | Not Run | — |
| <a id="k182"></a>K182 | [/ReplacementReason](IMPACT_IMPORTS_AND_CONTROLS.md#detail-182) | [X218](CROSS_SCREEN_IMPACT_REGISTER.md#x218) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R05](REGRESSION_TEST_MATRIX.md#r05) | Data owner | Not Run | — |
| <a id="k183"></a>K183 | [/Role](IMPACT_IMPORTS_AND_CONTROLS.md#detail-183) | [X219](CROSS_SCREEN_IMPACT_REGISTER.md#x219) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R01](REGRESSION_TEST_MATRIX.md#r01) | Data owner | Not Run | — |
| <a id="k184"></a>K184 | [/SaleOrigin](IMPACT_IMPORTS_AND_CONTROLS.md#detail-184) | [X220](CROSS_SCREEN_IMPACT_REGISTER.md#x220) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k185"></a>K185 | [/User](IMPACT_IMPORTS_AND_CONTROLS.md#detail-185) | [X221](CROSS_SCREEN_IMPACT_REGISTER.md#x221) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R01](REGRESSION_TEST_MATRIX.md#r01) | Data owner | Not Run | — |
| <a id="k186"></a>K186 | [/VehicleNotReadyReason](IMPACT_IMPORTS_AND_CONTROLS.md#detail-186) | [X222](CROSS_SCREEN_IMPACT_REGISTER.md#x222) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R07](REGRESSION_TEST_MATRIX.md#r07) | Data owner | Not Run | — |
| <a id="k187"></a>K187 | [/VoucherReason](IMPACT_IMPORTS_AND_CONTROLS.md#detail-187) | [X223](CROSS_SCREEN_IMPACT_REGISTER.md#x223) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R02](REGRESSION_TEST_MATRIX.md#r02) | Data owner | Not Run | — |
| <a id="k188"></a>K188 | [/auditTrail](IMPACT_IMPORTS_AND_CONTROLS.md#detail-188) | [X224](CROSS_SCREEN_IMPACT_REGISTER.md#x224) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R12](REGRESSION_TEST_MATRIX.md#r12) | Data owner | Not Run | — |
| <a id="k189"></a>K189 | [/messageLogs](IMPACT_IMPORTS_AND_CONTROLS.md#detail-189) | [X225](CROSS_SCREEN_IMPACT_REGISTER.md#x225) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R12](REGRESSION_TEST_MATRIX.md#r12) | Data owner | Not Run | — |
| <a id="k190"></a>K190 | [/DataReset](IMPACT_IMPORTS_AND_CONTROLS.md#detail-190) | [X226](CROSS_SCREEN_IMPACT_REGISTER.md#x226) | [R09](REGRESSION_TEST_MATRIX.md#r09) | Data owner | Not Run | — |
| <a id="k191"></a>K191 | [/errorLogs](IMPACT_IMPORTS_AND_CONTROLS.md#detail-191) | [X227](CROSS_SCREEN_IMPACT_REGISTER.md#x227) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R12](REGRESSION_TEST_MATRIX.md#r12) | Data owner | Not Run | — |
| <a id="k192"></a>K192 | [/CardTransactionBankTransferDetail](IMPACT_IMPORTS_AND_CONTROLS.md#detail-192) | [X228](CROSS_SCREEN_IMPACT_REGISTER.md#x228) | [R04](REGRESSION_TEST_MATRIX.md#r04) [R10](REGRESSION_TEST_MATRIX.md#r10) | Treasury | Open | [ZR-01](#zr-01) |
| <a id="k193"></a>K193 | [/LoanEMI](IMPACT_IMPORTS_AND_CONTROLS.md#detail-193) | [X229](CROSS_SCREEN_IMPACT_REGISTER.md#x229) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k194"></a>K194 | [/Loans](IMPACT_IMPORTS_AND_CONTROLS.md#detail-194) | [X230](CROSS_SCREEN_IMPACT_REGISTER.md#x230) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k195"></a>K195 | [/LoanDetails](IMPACT_IMPORTS_AND_CONTROLS.md#detail-195) | [X231](CROSS_SCREEN_IMPACT_REGISTER.md#x231) | [R03](REGRESSION_TEST_MATRIX.md#r03) [R12](REGRESSION_TEST_MATRIX.md#r12) | Finance | Open | [Z6-05](#z6-reports) |
| <a id="k196"></a>K196 | [/assetType](IMPACT_IMPORTS_AND_CONTROLS.md#detail-196) | [X232](CROSS_SCREEN_IMPACT_REGISTER.md#x232) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R09](REGRESSION_TEST_MATRIX.md#r09) | Fixed assets | Not Run | — |
| <a id="k197"></a>K197 | [/depreciationDetail](IMPACT_IMPORTS_AND_CONTROLS.md#detail-197) | [X233](CROSS_SCREEN_IMPACT_REGISTER.md#x233) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | Fixed assets | Not Run | — |
| <a id="k198"></a>K198 | [/depreciationReportFy](IMPACT_IMPORTS_AND_CONTROLS.md#detail-198) | [X234](CROSS_SCREEN_IMPACT_REGISTER.md#x234) | [R08](REGRESSION_TEST_MATRIX.md#r08) [R12](REGRESSION_TEST_MATRIX.md#r12) | Fixed assets | Open | [Z6-05](#z6-reports) |
| <a id="k199"></a>K199 | [/SupportRequest](IMPACT_IMPORTS_AND_CONTROLS.md#detail-199) | [X235](CROSS_SCREEN_IMPACT_REGISTER.md#x235) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R12](REGRESSION_TEST_MATRIX.md#r12) | Support | Not Run | — |
| <a id="k200"></a>K200 | [/SupportSlaAgreement](IMPACT_IMPORTS_AND_CONTROLS.md#detail-200) | [X236](CROSS_SCREEN_IMPACT_REGISTER.md#x236) | [R09](REGRESSION_TEST_MATRIX.md#r09) [R12](REGRESSION_TEST_MATRIX.md#r12) | Support | Not Run | — |

<a id="scope"></a>

## Freeze the applicable operations

Follow the [single start checklist](EXECUTION_READINESS.md#start). Select [PILOT rows](#pilot), [voucher variants](VOUCHER_QA_VARIANTS.md), the [lifecycle matrix](DOCUMENT_LIFECYCLE_MATRIX.md), the [platform ledger](PLATFORM_QA_MATRIX.md) and [performance and recovery checks](PERFORMANCE_AND_RECOVERY.md) alongside the core and K definitions. Use one primary module and one stable variant ID per unique operation, actor, state, data and layout combination in the candidate. Include every applicable denial, retry and historical path. A parent definition can select several variants. Reuse the same variant ID when several selectors cover one observation. Each attempt still receives a new run ID.

| Cycle and candidate | Variant ID and primary module | Parent IDs and packs | Root, mode and action | Role, scope, fixture and state | Browser, viewport, language and theme | Expected result and reviewer | Applicability, decision and expiry | Latest status and run |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Z1-20261214-01 | VQ02 · Payment | T29, A01, R02 | Supplier draft, edit twice and approve | Branch 1, FX03, 60 on 100 | Service only | Apply 60 once, leave 40 · Codex | Local service scope | Pass · [V05](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#controls) |
| Z1-20261214-01 | VQ04-A · Payment | T29, A01 | Allocate posted payment | Branch 1, FX04, no hold | Service only | Split 60 + 40 without a new journal · Codex | Local service scope | Pass · [V06](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation) |
| Z1-20261214-01 | VQ04-B · Payment | T29, A01 | Allocate against held bill | Branch 1, FX04, 10 held | Service only | Reject all, preserve 100 · Codex | Local service scope | Pass · [V06](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation) |
| Z1-20261214-01 | VQ15 · Receipt | T15, A02, R02 | Approve competing customer drafts | Branch 1, FX03, two 60 drafts on 100 | Service only | Apply once, leave 40 · Codex | Local service scope | Pass · [V05](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#controls) |
| CYCLE-{id} | VAR-{id} and owner | T, A, I, U, K, PILOT, VQ, LC, PORT, PF, HX or RC | source and consumer | control or positive case | context or reason excluded | contract and expected delta | required or dated exclusion | Not Run · — |

Use [the dashboard](QA_PROGRESS_DASHBOARD.md) for roll-up only. Keep signed snapshots and the original failed run on retest. An unresolved fixture can block the affected variant while other operations continue.

<a id="attempts"></a>
## Attempt log

<a id="zero-runs"></a>
### Z0-20261214-01 · isolated checks

Codex ran the following checks on 14 December 2026. The [evidence and reproduction steps](PHASE_ZERO_AUDIT_RESULTS.md#tests) describe the revisions, synthetic data and test selection. Times below are UTC where recorded. The case index tracks complete operations separately.

| Run ID | Check | Result | Evidence or follow-up |
| --- | --- | --- | --- |
| Z0-01 | Source, settings and client artifacts | Partial | [Profiles](PHASE_ZERO_AUDIT_RESULTS.md#profiles) and [21 roots](PHASE_ZERO_AUDIT_RESULTS.md#intake). Five-site check blocked by ENV-02. |
| Z0-02 | Platform tests | Pass | 56/56 in six classes. |
| Z0-03 | Portal proxy and IIS configuration | Pass | 21/21 and 8/8 with controlled inputs. |
| Z0-04 | BranchAccess compilation | Blocked | CS0246 twice. [TEST-Z01](DEFECT_REGISTER.md#test-z01). |
| Z0-05 | Diagnostic build excluding the obsolete test file · 17:40 | Fail | 319/322. Three missing-table errors. [TEST-Z02](DEFECT_REGISTER.md#test-z02). |
| Z0-06 | Standard project with updated branch tests · 17:43 | Pass | 2/2. No exclusion in this or subsequent builds. |
| Z0-07 | Expanded selection on Z0-06 binary · 17:44 | Fail | 329/334. Three fiscal failures and two payment fixture failures. [TEST-Z03](DEFECT_REGISTER.md#test-z03). |
| Z0-08 | Shared Asset setup · 17:50 | Pass | 32 fiscal and 2 migration tests. Separate output folder. |
| Z0-09 | Standard output after fiscal change · 17:53 | Pass | All three affected fiscal cases and both migration tests. |
| Z0-10 | Standard output after payment change · 17:54 | Pass | 44/44 in the four affected or adjacent classes, including all five Z0-07 failures. |

<a id="runtime-runs"></a>
### Z0-20261214-02 · five-site checks

Codex · 14 December 2026 · approximately 18:00–18:13 UTC. [Candidate, fixtures, operations and results](PHASE_ZERO_AUDIT_RESULTS.md#runtime). Run IDs below are scoped to this cycle. An Open parent has unexecuted variants. Blocked refers to a named dependency for the target environment. The selected checks do not close modules or count as automated tests.

| Run | Variant | Result | Evidence |
| --- | --- | --- | --- |
| R01 | Database and service isolation | Pass locally | [SQL sessions and builds](PHASE_ZERO_AUDIT_RESULTS.md#isolation) |
| R02 | Hosted clients | 24/24 referenced files matched. Browser on 75 blocked. | [Public sites](PHASE_ZERO_AUDIT_RESULTS.md#public) |
| R03 | Public API routing | 81 redirect confirmed. Expected anonymous 401 on 10 and 74. Initial 74 interruption remains unexplained. | [Response history](PHASE_ZERO_AUDIT_RESULTS.md#public) |
| R04 | Four hosted preflights | Pass for explicit OPTIONS only | [Origins and methods](PHASE_ZERO_AUDIT_RESULTS.md#public) |
| R05–R06 | Local portal and data | Role boundary, seeded counts and sign-out passed | [Portal](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |
| R07 | Validation outage | Initial timing inconclusive. Same-session retry passed at API level. | [200, 503, 200](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |
| R08 | Entitlement | Local decision and recovery passed | [T26 and I05](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |
| R09–R11 | ERP and common settings | Login, renewal, branch isolation and read variants passed | [Remaining variants](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |
| R12 | Translation setup | Initial 503. English and Arabic retest passed. | [Catalog dependency](PHASE_ZERO_AUDIT_RESULTS.md#sessions) |
| R13 | Shutdown | All five ports released and QA identities disabled | [Retained databases](PHASE_ZERO_AUDIT_RESULTS.md#shutdown) |

<a id="hosted-runs"></a>
### Z0-20261214-03 · trial and local follow-up

Codex · 14 December 2026 · 18:18–18:32 UTC. [Targets and data boundaries](PHASE_ZERO_AUDIT_RESULTS.md#hosted). The initial blocked observations in cycle 02 remain part of the record. I05 and T26 share the earlier local R08 evidence.

| Run | Check | Result | Evidence |
| --- | --- | --- | --- |
| H01 | I01 | Pass for trial | [Deployed profiles and database separation](PHASE_ZERO_AUDIT_RESULTS.md#hosted) |
| H02–H03 | I02, I03 | Pass for trial | [Sign-in, UI and SQL counts](PHASE_ZERO_AUDIT_RESULTS.md#host-login) |
| H04–H05 | I08, I09 | Authenticated API checks passed. Browser on 75 blocked. | [Session and response times](PHASE_ZERO_AUDIT_RESULTS.md#host-login) |
| H06 | I12 | Fail · S3 proposed | [DEF-Z01](DEFECT_REGISTER.md#z0-host) |
| H07 | T20 | Pass locally | [Concurrent tabs and two users](PHASE_ZERO_AUDIT_RESULTS.md#local-followup) |
| H08 | I04 | Pass locally | [Error and recovery](PHASE_ZERO_AUDIT_RESULTS.md#local-followup) |
| H09 | I08 | Expiry passed. Manual sign-in without Web Locks open. | [Session](PHASE_ZERO_AUDIT_RESULTS.md#local-followup) |
| H10 | I07 | 16 tests passed. Two-company file comparison open. | [Report coverage](PHASE_ZERO_AUDIT_RESULTS.md#local-followup) |

<a id="close-runs"></a>
### Z0-20261214-04 · trial closure

Codex · 14 December 2026 · 18:36–19:22 UTC. [Cycle 02](#runtime-runs) and [cycle 03](#hosted-runs) supply the earlier evidence. Count each definition once.

| Run | Check | Result | Evidence |
| --- | --- | --- | --- |
| C01 | I07 | Local pass · switch accounts and compare SQL, UI and four report API responses | [Report](PHASE_ZERO_AUDIT_RESULTS.md#export-check) |
| C02 | I07 | Local pass · two downloaded workbooks had distinct models and totals of 2 and 3 | [Files and cleanup](PHASE_ZERO_AUDIT_RESULTS.md#export-check) |
| C03 | I09 | Trial pass · Edge showed 17 branches and retained scope after reload. Managed Chrome blocked. | [Routing](PHASE_ZERO_AUDIT_RESULTS.md#edge-trial) |
| C04 | I08 | Trial pass · login after expiry, original scope restored, clean sign-out. Observation gap during submit. | [Session](PHASE_ZERO_AUDIT_RESULTS.md#trial-session) |
| C05 | I12 | Owner deferred Production work. H06 remains failed. | [Decision and expiry](PHASE_ZERO_AUDIT_RESULTS.md#trial-exit) |

<a id="voucher-runs"></a>
### Z1-20261214-01 · local voucher pilot · 14 December 2026

Codex · [candidate, fixtures and recovery](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#setup). Each row groups related observations. The linked results distinguish the individual documents, attempts and controls. Shared evidence counts once. No browser or hosted run in this cycle.

| Run | Selectors | Result | Evidence and limits |
| --- | --- | --- | --- |
| V01 | R02 and adjacent tests · PILOT-07 | Fail | [50/60](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#automation) including 11 deposit availability passes. Linked ownership pending. |
| V02 | PILOT-04, PILOT-06 | Pass | [21/21 action prerequisite tests](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#automation). Interactive roles pending. |
| V03 | PILOT-01, PILOT-02, PILOT-05, PILOT-06 | Pass in service scope | [Draft, balances and allocations](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#posting). Legacy route and UI pending. |
| V04 | PILOT-02, PILOT-06 | Open | [Method account pairs](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#methods). OBS-V03 requires Treasury review. |
| V05 | PILOT-03 to PILOT-06 | Partial | [Branch, mapping retry, edits and competing drafts](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#controls). Center precedence awaits D06. |
| V06 | T29 · VQ04, VQ05 | Pass for FX04 | [Split, hold and overclaim](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation). Eligibility coverage partial. |
| V07 | PILOT-08 · A01, A03, A14 | Partial | [General entries, rejection, unapproval, closed year and Void](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#lifecycle). Settlement release pending. |
| V08 | PILOT-09 · T25, A15 | Partial | [Trial balance and ledger](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#reports). Statements, UI and outputs pending. |
| V09 | V01 diagnostic and Receipt.View control | Open | [Separate scope comparison](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#automation). [ENV-V01 and ENV-V02](DEFECT_REGISTER.md#voucher-triage) still open. |

<a id="wave-one-follow-up"></a>
### Z1-20261214-02 · 14 December 2026 · Codex

Same [candidate and SQL guard](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#setup). New case coverage is partial unless explicitly scoped. See [recovery](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#isolation-02) and [triage](DEFECT_REGISTER.md#wave-one-follow-up).

| Run | Case / selector | Result | Evidence |
| --- | --- | --- | --- |
| V10 | T29 · VQ12, VQ14 | Fail | [10/10 original failures reproduced](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-check). No double counting. |
| V11 | R02–R04 · credit and debit notes, journals, bank, reports | Fail | [181/186](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). Five new failures. |
| V12 | T37 · payroll and currency | Pass | [18/18](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-02). |
| V13a–d | U03 · Angular | Retest pass | [Setup error, 312/314, 5/5 isolated, 314/314 combined](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). UI-V01 open. |
| V14 | PILOT-01, PILOT-04, VQ05 | Diagnostic | [Branch and provider comparison](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-check). |
| V15 | T32–T33, A07–A08 | Open | [Maturity, bounce, resubmission and bank classification](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-check). D17 pending. |
| V16 | PILOT-07, VQ01, VQ03, VQ11, VQ16, VQ18, VQ20 | Partial | [Additional funding and refund runs](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#funding-check). |
| V17 | PILOT-08, T34–T35, A09–A10, VQ14, VQ23 | Partial | [Split settlement, duplicate, Void and paging](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-check). OBS-V04 pending. |
| V18 | PILOT-09, T25, A15 | Partial | [Party statement, P&L, ledger and trial balance](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#finance-check). File output pending. |
| V19 | T13, T37–T38, A12–A13 | Diagnostic | [Approval levels, payroll and advance replay](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#extended-tests). |
| V20 | VQ07, VQ19, VQ22 | Partial | [Tax, advances and approval controls](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variant-follow-up). |
| V21 | VQ10, VQ27 | Partial | [4/4 stock controls and credit note journal probes](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variant-follow-up). |
| V22 | VQ26, A16 | Partial | [Dated FX selection and posting limits](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variant-follow-up). |

<a id="wave-one-output"></a>
### Z1-20261214-03 · 14 December 2026 · Codex

| Run | Case / selector | Result | Evidence |
| --- | --- | --- | --- |
| V23 | T15, T29, VQ14, VQ21 | Partial | [SQL month boundaries, 103 documents of each type and branch controls](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#register-output) |
| V24–V25 | PILOT-01, PILOT-09, U01 | Pass for sample | [Eight register exports, failed second page, preview and receipt print hook](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#register-output) |
| V26 | PILOT-05 | Partial | [Legacy route and requested ID](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#route-layout) |
| V27 | U01, U03 | Partial | [Two viewport sizes for registers and 12 editor measurements](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#route-layout) |
| V28 | T25, A15, U06 | Partial | [Two periods, eight trial balance workbooks, 280 comparisons](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#trial-output) |
| V29 | ENV-V07, T15, T29 | Diagnostic | [Collection and refund reports by branch](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#branch-reports) |

<a id="wave-one-banking"></a>
### Z1-20261215-04 · 15 December 2026 · Codex

[Evidence and limits](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-04) · [Issues](DEFECT_REGISTER.md#banking-review) · [Recovery](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#isolation-04)

| Run | Case / selector | Result | Evidence |
| --- | --- | --- | --- |
| V30 | T32, A07, LC31 | Partial | [Single and bulk, wrong branch, closed period, return and resubmission](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates). D17 open. |
| V31 | T33, A08, LC32 | Partial | [Pending cancellation and two clearing paths](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates). In-memory, customer only. |
| V32 | T32, T33 · date boundary | Mismatch reproduced | [Four incoming, two outgoing early clearances and eight browser probes](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cheque-dates). D19 pending. |
| V33 | T15, T32, VQ24 | Open | [Two installments, direct Void and historical return](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#sale-return). Confirm link eligibility. |
| V34 | T34, A14, LC29, PILOT-08 | Partial | [Replacement and restoration conflict](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#card-replay). D18 open. |
| V35 | T34–T35, A09–A10, LC28–LC29 | Pass for sample | [Six exact matches, difference, re-use, release and cancellation](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-match). |
| V36 | T15, T34, VQ23 | Pass for gross and settlement | [Stored fee and 0% versus 5% batch tax](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#bank-match). D20 separate. |
| V37 | T29, A01, VQ06–VQ07 | Pass for sample | [Transfer, card, tax and party transitions](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#voucher-variants-04). |
| V38 | T15, T29, A01, A03, VQ08, VQ17 | Pass for sample | [General and staff lines, balances and invalid inputs](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#voucher-variants-04). |
| V39 | T29, A01, VQ05 | Pass for sample | [Eligibility, grant combinations and stale save](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#allocation-04). |
| V40 | T29, T39, A01, VQ09 | Pass for sample | [Job expense, tax, cancelled job and zero stock change](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#job-04). |
| V41 | T13, T15, T29, A14, VQ25 | Partial | [History, stale edit, rejection, unapproval, Void and period locks](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#history-04). |

<a id="wave-one-fixes"></a>
### Z1-20261215-05 · local fixes and verification

| Run | Cases | Result | Evidence |
| --- | --- | --- | --- |
| V42 | T15, T29, reports, approval and access | Pass for selection | [Backend 290/290 and browser components 334/334](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) |
| V43 | T32, T33, VQ24 | Pass for sample | [Incoming, outgoing, linked sale return and 12 dialog cases](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) |
| V44 | T34, A09, A14 | Pass for sample | [Card tax, reconciliation, source cancellation and restoration](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) |
| V45 | T38, VQ26, VQ28 | Pass for sample | [Two saved FX quotes and lost service response](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-05) |
| V46 | T39, VQ10 | Pass for sample | [Stock remained three after settlement](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) |
| V47 | T37, VQ12, VQ14 | Pass for sample | [Payroll ownership, register filters and workbooks](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) |
| V48 | T15, T29, VQ13, VQ21 | Pass for sample | [Missing grants, effective credit and padded search](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) |
| V49 | T15–T17, VQ18–VQ20 | Pass for sample | [Staff, advances, deposits and bilingual print views](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) |
| V50 | T30–T31, VQ25, VQ27 | Pass for sample | [Note posting, tax, proportional split and release](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#variants-05) |
| V51 | T19, T36, PILOT-03 | Partial | [Inactive default, required account and deferred precedence](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#centers-05) |
| V52 | Regression and reconciliation | [Review pending](QA_ACCEPTANCE_CRITERIA.md) | [Cycle 05 evidence, isolation and reviewer worksheet](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#review-05) |

<a id="wave-one-live"></a>
### Z1-20261215-06 · local browser and reporting

| Run | Cases | Result | Evidence |
| --- | --- | --- | --- |
| V53 | T15, PILOT-05 | Pass for controls tested | [Denied reads and R261 creation](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V54 | T15, T16, T29, PILOT-04, 05, 07 | Partial | [Six roles, branch and company boundaries](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V55 | PILOT-02, 06, 09 | Pass for selected movements | [R258, R260, P228 and allocation effects](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V56 | Debit Note | Pass for desktop browser viewports | [12 tab measurements](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V57 | PILOT-05, 09 | Pass for local sample | [Language, draft and print restoration](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V58 | T15, T16, T29 | Pass for compared fields | [Seven workbooks](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |
| V59 | PILOT-09 | Ledger matched, review outstanding | [Three periods and supplier exception](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-06) |

<a id="wave-one-cutoff"></a>
### Z1-20261215-07 · Supplier cutoff, workload and write conflicts

| Run | Cases | Result | Evidence |
| --- | --- | --- | --- |
| V60 | PILOT-09, A15, D21 | Pass in five local windows | [Supplier cutoff and GL](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |
| V61 | PILOT-04, 09 | Pass for local samples | [Two layouts, four files, two print captures, branch and permission](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |
| V62 | PF01–03 | Partial | [Lists, reads, approval and retries](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |
| V63 | PF04 | Partial | [Opening and turnover at volume](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |
| V64 | PF05 | Correct output, timing open | [10,000 receipts in two languages](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |
| V65 | PILOT-05, 06, PF03 | Pass for two isolated races | [Recovery and committed SQL effects](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-07) |

<a id="wave-one-recovery"></a>
### Z1-20261215-08 · Recovery and branch controls

| Run | Cases | Result | Evidence |
| --- | --- | --- | --- |
| V66 | T32, T33, A07, A08 | Pass for selected local actions | [Bank and supplier accounts, four races and two batches](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V67 | RC02–04, PILOT-03, 06 | Pass for injected conditions | [Three pre-commit stops, one lost reply and recovery](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V68 | T27, T36, A11 | Cross-branch save and approval replay passed locally | [Unique numbers and access checks](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V69 | T25, PF04, A15 | One timeout, all repeat balances matched | [Two-branch ledger](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V70 | T15, PILOT-05, RC01 | Local browser sample | [Connection loss and branch options](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V71 | T29, HX01, HX03 | Historical controls | [Prior mappings and incomplete drafts](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V72 | R02, R04, R12 | Scope recorded | [Regression checks and acceptance status](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-08) |
| V73 | A01, A02, A07, A08, A11, A15, T25 | 150 local reads matched selected controls. Finance review pending. | [V73 reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) |

<a id="wave-one-devices"></a>
### Z1-20261215-09 · Desktop and mobile, ledger timeout follow-up

[Cycle 09](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-09) · Local Chrome, guarded LocalDB copies and synthetic users. Parent journeys remain open.

| Run | Cases | Scoped result | Evidence |
| --- | --- | --- |
| V74 | T28, R10 | 226 observations across both languages, including the failures below | [Viewport log](evidence/Z1-20261215-09/observations.csv) |
| V75 | U03, U05 | Pass for eight draft retention and dialog samples | [Discard](evidence/Z1-20261215-09/rnewexit-rtl-light-320.png) |
| V76 | T28, U01, U02 | Fail · required row actions inaccessible in short landscape | [UI-V21 and UI-V22](DEFECT_REGISTER.md#retest-09) |
| V77 | T28, U06, PILOT-09 | Fail · supplier detail clipped despite matching amounts | [UI-V21 and UI-V22](DEFECT_REGISTER.md#retest-09) |
| V78 | PF04, T25 | 24/24 unchanged reads reconciled. Timeout cause open. | [Cycle 09](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-09) |

<a id="wave-one-layout"></a>
### Z1-20261215-10 · Mobile corrections, scope and performance

[Cycle 10](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) · [Findings](DEFECT_REGISTER.md#retest-10) · [Financial review](PHASE_ONE_FINANCE_REVIEW_AR.md). Local scoped retests. Parent journeys remain open.

| Run | Cases | Scoped result | Evidence |
| --- | --- | --- | --- |
| V79 | R10, branch and ledger regression | 201 backend and 65 frontend tests passed after corrections | [Results](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-10) |
| V80 | T28, U01–03, U05 | Three lists, 27 successful menu taps, 8 draft returns | [Observations](evidence/Z1-20261215-10/observations.csv) |
| V81 | U06, PILOT-09 | Supplier first row, tab, print media and Excel retest | [Controls](evidence/Z1-20261215-10/controls.txt) |
| V82 | PF04, T25 | 48 final reads reconciled. Original timeout trigger remains open. | [Timings](evidence/Z1-20261215-10/ledger.csv) |
| V83 | T25, A15, PILOT-09 | All 150 V73 checks matched | [Reconciliation](PHASE_ONE_FINANCE_RECONCILIATION.md) |

<a id="wave-one-regression"></a>
### Z1-20261215-11 · Recheck prior coverage and ledger balances

[Cycle 11](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · [Exceptions](DEFECT_REGISTER.md#retest-11) · Local working copies only.

| Run | Cases | Scoped result | Evidence |
| --- | --- | --- | --- |
| V84 | PF04, T25 | 32 reads and 1,320,000 running balance checks. Six service times above the indicative target. | [Query grants](evidence/Z1-20261215-11/grants.csv) |
| V85 | T25, A15 | Eight currency cases across one and two branches. | [Currency checks](evidence/Z1-20261215-11/currency.txt) |
| V86 | Regression, T15, T29 | Backend 513/530 including 485/485 previous cases. Angular 367/367. | [Method counts](evidence/Z1-20261215-11/backend.csv) · [Direct permission checks](evidence/Z1-20261215-11/catalog.txt) |
| V87 | PILOT-01–09 | Review of the local evidence and remaining acceptance requirements. | [Review](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-11) · [Decision pending](PHASE_ONE_FINANCE_REVIEW_AR.md) |

<a id="wave-one-catalogue"></a>
### Z1-20261215-12 · Permission retests and model ownership

[Cycle 12](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#cycle-12) · [Retests](DEFECT_REGISTER.md#retest-12) · No database reset.

| Run | Cases | Scoped result | Evidence |
| --- | --- | --- | --- |
| V88 | T29, A01, TEST-V23 and TEST-V24 | 56/56 including all 17 previously failing catalogue cases. | [Test names](evidence/Z1-20261215-12/retest.csv) · [Bill filters](evidence/Z1-20261215-12/bill-filter.txt) |
| V89 | TEST-V25 | Reset access and order 4/13 initially, 13/13 on retest. | [Test names](evidence/Z1-20261215-12/retest.csv) |
| V90 | G3, DR-01, DR-03, DR-04 | Offline preview of 52 selected stores. Data owner decisions pending. | [Register](DATA_RESET_COVERAGE.md#voucher-ownership-12) |

<a id="wave-two-01"></a>
### Z2-20261216-01 · Billing and procurement

Codex · 16 December 2026 · [Builds, expected values and limits](PHASE_TWO_BILLING_AUDIT_RESULTS.md) · [Open issues](DEFECT_REGISTER.md#wave-two-01). The [phase one decision](PHASE_ONE_FINANCE_REVIEW_AR.md) remains pending.

| Run | Selection | Outcome | Evidence |
| --- | --- | --- | --- |
| B01 | Isolated .NET billing and downstream readers | Fail · 252 passed, six failed, zero skipped | [258 cases](evidence/Z2-20261216-01/backend.csv) · B-01 through B-03 |
| B02 | Month close, invoiced intervals | Pass · all three gap and coverage variants | [Accrual rows](evidence/Z2-20261216-01/backend.csv) |
| B03 | Angular build, 65 files | Blocked · 38 type errors in five files | [Locations](evidence/Z2-20261216-01/compile.csv) · B-04 |
| B04 | Remaining 60 files | Fail · 196 passed, two failed | [Selection](evidence/Z2-20261216-01/angular.csv) · B-05 |
| B05 | Embedded order file alone | Fail · same two failures in 13 checks, already counted in B04 | [Reproduction](DEFECT_REGISTER.md#wave-two-01) |
| B06 | Billing and lease service comparisons | Pass · 25 distinct comparisons | [Expected and observed](evidence/Z2-20261216-01/billing.csv) · void and print decisions separate |

<a id="wave-two-02"></a>
### Z2-20261216-02 · Local corrections

Codex · 16 December 2026 · [Method and scope](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) · [Disposition](DEFECT_REGISTER.md#wave-two-02). Focused repeats do not add to the combined totals.

| Run | Selection | Outcome | Evidence |
| --- | --- | --- | --- |
| B07 | Original invoice report cases on SQLite | Fail · three nullable projection failures after correcting schema defaults | B-01 |
| B08 | Sales report, signed rental price and supplier targets | Pass · 11/11 | B-01 to B-03 |
| B09 | Rental void and unapproval | Pass · 2/2 after supplying scoped test authorization | B-06 behavior only |
| B10 | All original .NET selectors plus four new variants | Pass · 265/265 | [Comparison](evidence/Z2-20261216-02/backend.csv) |
| B11 | Five blocked specs and the embedded order | Pass · 47/47 after fixture and component fixes | B-04, B-05 and B-07 |
| B12 | All original 65 Angular specs | Pass · 232/232 | [Selection](evidence/Z2-20261216-02/angular.csv) |
| B13 | Angular development build and ESLint | Pass · build succeeded, eight changed files clean | [Commands and warnings](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-02) |
| B14 | Extended rental reissue, replay and credit exposure | Pass · 2/2 action checks then 3/3 including the related preview | B-06 rule pending |

<a id="wave-two-03"></a>
### Z2-20261216-03 · Rebilling and remaining scenarios

Codex · 16 December 2026 · [Case reconciliation and limits](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-03) · [Decisions and fixes](DEFECT_REGISTER.md#wave-two-03). Individual reruns overlap B20.

| Run | Selection | Outcome | Evidence |
| --- | --- | --- | --- |
| B15 | T01–T04, T07–T09 | Initial compile stopped on imports. First run 3/4. Revised selection 8/8. | T09 relational read deferred to B16. |
| B16 | T05, T06, T09, T10 | First run 3/4. T09 still failed in memory. SQLite read, contracts and conflicting inputs passed 4/4. | Generated keys replayed separately on SQLite. |
| B17 | T17, T38 | Standalone passed 1/1. Both funding routes passed in the subsequent three-case run. | Lost response simulated after service success. |
| B18 | T21 | Return and credit 1/1. Adding payment exposed an omitted explicit match and then a missing BillService in setup. Corrected journey passed. | No automatic matching. |
| B19 | T21 · pending debit note | Before correction 1/3 with both stale saves accepted. After correction 3/3 including the B18 journey. | B-08 reproduced and retested. |
| B20 | Combined backend regression | 93/93 passed, no skips | [Per-test outcomes](evidence/Z2-20261216-03/backend.csv) |
| B21 | Bill and guide consumers | 20/20 Chrome Headless. Development build and ESLint passed. | [Five specs](evidence/Z2-20261216-03/angular.csv) · [Changed files](evidence/Z2-20261216-03/files.csv) |

<a id="wave-two-04"></a>
### Z2-20261216-04 · Runtime, simultaneous writes and output

Codex · 16 December 2026 · [Fixture, attempts and limits](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-04) · [Findings](DEFECT_REGISTER.md#wave-two-04)

| Run | Selection | Outcome | Evidence |
| --- | --- | --- | --- |
| B22 | Detail and access | 8/8 backend after fixture correction, four saved reads, allowed and denied create | [Backend](evidence/Z2-20261216-04/backend.csv) |
| B23 | T21 · reserved targets | Two stale posts rejected. One link per target, 12 each | [Writes](evidence/Z2-20261216-04/writes.csv) |
| B24 | T21 · shared source | Last 18 allocated once. Due 22 | [Writes](evidence/Z2-20261216-04/writes.csv) |
| B25 | T01 · rental | Two previews, one invoice, one balanced draft. Conflict and replay rejected | [Writes](evidence/Z2-20261216-04/writes.csv) |
| B26 | U01, U02 · lists and search | 156 route observations and 32 dark searches. Empty state limits apply | [Layout](evidence/Z2-20261216-04/viewports.csv) · [Search](evidence/Z2-20261216-04/search.csv) |
| B27 | U03, U04 · editor | Footer and line samples passed. U04 moved from Not Run to Open. 47/47 component checks | [Angular](evidence/Z2-20261216-04/angular.csv) · [Files](evidence/Z2-20261216-04/files.csv) |
| B28 | T10, U06 · print | 12 PDFs, 16 pages, eight matching pairs. D03 still open | [Output](evidence/Z2-20261216-04/print.csv) |

<a id="wave-two-05"></a>
### Z2-20261216-05 · Procurement and historical corrections

Codex · 16 December 2026 · [Reproduction](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) · [B-15 and B-16](DEFECT_REGISTER.md#wave-two-05)

| Run | Selection | Outcome | Evidence |
| --- | --- | --- | --- |
| B29 | T21 · Request to receipt | Approver split and excess rejection | [Attempts](evidence/Z2-20261216-05/http.csv) |
| B30 | T21 · Payment before return | 40 fully settled, 30 separate credit | [Posting](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) |
| B31 | T21 · Credit matching | Corrected 12/18 and 30/0 | [Retests](evidence/Z2-20261216-05/backend.csv) |
| B32 | T21 · Original tax and discount | Two credits exactly cover 31.49 | [Reconciliation](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) |
| B33 | R06 · Prior data | 7 saved reads, cutoff and two restored broken references | [History](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-05) |
| B34 | U01 · Five populated lists | 10 local views | [Lists](evidence/Z2-20261216-05/lists.csv) |
| B35 | Goods credit display | 12 views, 4 targeted specs | [Dimensions](evidence/Z2-20261216-05/returns.csv) · [Files](evidence/Z2-20261216-05/files.csv) |
| B36 | Earlier phases and history | 90 trial records corrected, 108 effective journals balanced. 5/5 independent branch tests. | [Register](DATA_CORRECTION_REGISTER.md#batch-05) · [Tests](evidence/Z2-20261216-05/branches.csv) |

<a id="wave-two-06"></a>
### Z2-20261216-06 · Advance invoices and legacy review

Codex · 16 December 2026 · [Reproduction](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) · [B-17 to B-19](DEFECT_REGISTER.md#wave-two-06)

| Attempt | Scope | Observed result | Evidence |
| --- | --- | --- | --- |
| B37 | T17 · Receipt reservation | Stale amount rejected, release once on draft cancellation | [HTTP 1–37](evidence/Z2-20261216-06/http.csv) |
| B38 | T17 · Collection | 40 + 60 then 70, excess 31 blocked, reversal restored 100 | [Reconciliation](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) |
| B39 | T38 · Concurrent writes and retry | One winner per constrained balance. Same reference replayed, distinct 50 + 50 references settled twice. | [HTTP 38–134](evidence/Z2-20261216-06/http.csv) |
| B40 | T03 · Tax output subset | Four payloads matched. 1.67 returned to 5 on cancellation. | [Report](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-06) |
| B41 | U01 · Navigation | Six stale views reproduced. Twelve final views and invalid ID recovery passed. | [Screen checks](evidence/Z2-20261216-06/views.csv) |
| B42 | U04 · Output | Four clipped descriptions corrected and rechecked | [A4](evidence/Z2-20261216-06/print.csv) |
| B43 | Regression | 97 initial and 23 focused backend passes with overlap. Angular 234 passed. | [Backend](evidence/Z2-20261216-06/backend.csv) · [Angular](evidence/Z2-20261216-06/angular.csv) · [Sources](evidence/Z2-20261216-06/files.csv) |
| B44 | R06 · Hosted review | 12 missing invoice branches classified. 18 journal headers reviewed. No edits. | [Pending exceptions](DATA_CORRECTION_REGISTER.md#review-06) |

<a id="wave-two-07"></a>
### Z2-20261216-07 · Local run complete, external acceptance open

Codex · 16 December 2026 · [Results](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) · [B-20 to B-22](DEFECT_REGISTER.md#wave-two-07) · [Outstanding approvals](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

| Attempt | Scope | Observed result | Evidence |
| --- | --- | --- | --- |
| B45 | T21 · Net receipt | Ordered 10, received 7, pending 3 | [Requests](evidence/Z2-20261216-07/http.csv) |
| B46 | T21 · Stock | Opening 4, ending 11 at 12.50, value 137.50 | [Calculation](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-07) |
| B47 | U01 · Return selection | 12 initial and 12 corrected views | [Navigation](evidence/Z2-20261216-07/views.csv) |
| B48 | U04 · GRN pending | Two A4 and two XLSX checks | [Output](evidence/Z2-20261216-07/output.csv) |
| B49 | Demo sources | No hosted data changes | [Review](DATA_CORRECTION_REGISTER.md#review-07) |
| B50 | T03, T06, T07 | Posted split 168 and 68. Net periods 90 and 93 | [Regression](evidence/Z2-20261216-07/backend.csv) |
| B51 | T17, T38 | Closed month blocked reversal, reopening restored 100 | [Tests](evidence/Z2-20261216-07/backend.csv) |
| B52 | T10 and regression | D03 confirmed. 89/89 backend and 5/5 Angular | [Files](evidence/Z2-20261216-07/files.csv) |
| B53 | Hosted trial | Limousine and advance verified. Bill 11 failed on host only | [GET](evidence/Z2-20261216-07/hosted.csv) · [Statement](evidence/Z2-20261216-07/statement.csv) |

<a id="wave-two-08"></a>
### Z2-20261216-08 · Hosted retest

Codex · 16 December 2026 · [Results](PHASE_TWO_BILLING_AUDIT_RESULTS.md#cycle-08) · [B-09](DEFECT_REGISTER.md#wave-two-08) · [Outstanding approvals](PHASE_TWO_EXTERNAL_REVIEW_AR.md)

| Attempt | Scope | Observed result | Evidence |
| --- | --- | --- | --- |
| B54 | Trial 74 and 75 | Two packages published, 14 entry assets matched | [Assets](evidence/Z2-20261216-08/assets.csv) |
| B55 | T21 · Bill 11 | Both detail routes 200. Debit and credit 1000 each. No available allocation | [API](evidence/Z2-20261216-08/bill11.csv) |
| B56 | Hosted Chrome | Detail and total visible at both widths | [Views](evidence/Z2-20261216-08/views.csv) |

<a id="wave-three-01"></a>
### Z3-20261216-01 · Operations · 16–17 December 2026

| Attempt | Scope | Outcome | Evidence |
| --- | --- | --- | --- |
| O01 | T11 · D04 | Partial. Confirmed rent and blacklist decision tested separately | [Rules](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#policy) |
| O02 | T12 · D05 | Partial. Draft, file gates and input binding. Hosted upload and physical print pending | [Checks](evidence/Z3-20261216-01/README.md) |
| O03 | T22 and T41 · R05 | Partial. Regression selection. Full transaction chain remains open | [Results](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#checks) |
| O04 | Trial records and settings | Read only. Sample identified. Historical exceptions isolated for review | [Data](DATA_CORRECTION_REGISTER.md#trial-three) · [51 entries](PHASE_THREE_SCREEN_SETTINGS.md) |
| O05 | R05 · scoped reruns | .NET 551/551, then overlapping final subset 46/46. Angular 918/918 and ESLint clean | [Totals](evidence/Z3-20261216-01/backend-suites.csv) · [Scope](evidence/Z3-20261216-01/README.md) |

<a id="wave-three-02"></a>
### Z3-20261217-02 · Local operations and hosted review · 17 December 2026

[Execution evidence and limits](evidence/Z3-20261217-02/README.md) · [Remaining variants](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-02)

| Attempt | Case | Outcome |
| --- | --- | --- |
| O06 | T11 | Fail then pass locally. Corrected ownership of new rental pricing records. Allowed and denied branches checked. |
| O07–O08 | T11 and T12 | Partial. Two document checks, competing handovers, confirmed and new prices. |
| O09–O10 | T22 | Partial. Posted invoice, allocation, concurrent early return and credit. [Amounts](evidence/Z3-20261217-02/postings.csv) |
| O11–O12 | T41 | Partial. Lease generation and close on SQL Server. Source change and preserved schedule tested separately in memory. |
| O13 | Print and access | Sample passed in desktop and mobile emulation. Physical checks pending. Scoped .NET 39/39 and Angular 158/158. |
| O14 | Historical data | [Read-only reconciliation](DATA_CORRECTION_REGISTER.md#trial-three-02). Outstanding conflicts retained. |

<a id="wave-three-03"></a>
### Z3-20261217-03 · Lease and historical checks · 17 December 2026

| Attempt | Case | Status and evidence |
| --- | --- | --- |
| O15–O16 | T41 | Date-to-date and tax case passed locally, including approval, closing and duplicate rejection. [Evidence](evidence/Z3-20261217-03/README.md) |
| O17 | T12 | Reordered checklists passed. Rental file read passed after fixture correction. Interruption recovery remains open. |
| O18 | T11, T22 | Positive rental extension passed. Other variants remain open. |
| O19 | T41, print | Corrected sample matched across viewport sizes. Physical acceptance pending. |
| O20 | Historical | [Twelve leases](DATA_CORRECTION_REGISTER.md#trial-three-03) under review, no hosted writes. |

[Execution and remaining checks](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-03)

<a id="wave-three-04"></a>
### Z3-20261217-04 · Operations and attachments · 17 December 2026

| Attempt | Case | Status and evidence |
| --- | --- | --- |
| O21–O22 | T12 | Private previews, interrupted file copy and invalid second upload passed locally. [Evidence](evidence/Z3-20261217-04/README.md) |
| O23 | T11 | Quote warning rendered. Booking API rejected the blocked customer. |
| O24 | T22 | Customer ledger matched. Closed-month settlement prevented in SQLite. |
| O25–O26 | T41 | Accepted fixture through handover, source edit, posting, close and February ledger passed. Manual quote entry and approval remain open. |

[Execution and remaining checks](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-04)

<a id="wave-three-05"></a>
### Z3-20261217-05 · Quotation workflow and pricing · 17 December 2026

| Attempt | Case | Local result |
| --- | --- | --- |
| O27–O28 | T41, T12 | Inquiry, quotation, both approvals, master, documents and lease handover through Chrome passed. |
| O29–O30 | T41 | Two invoices generated and separately approved from the UI. Posted totals matched the customer ledger. |
| O31–O32 | T41 | Quota and invoice list rechecked after fixes. Early return recorded once. No more periods due through March. |
| O33–O34 | T11 | Confirmed pricing, card expiry, discount precedence and duration-dependent extras passed scoped tests. |

[Evidence and retests](evidence/Z3-20261217-05/README.md) · [Acceptance limits](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-05)

<a id="wave-three-06"></a>
### Z3-20261217-06 · Regression and overdue lease review · 17 December 2026

| Attempt | Case | Result |
| --- | --- | --- |
| O35 | T11, T12, T22, T41 | Default spec type check, lint and 529 selected ChromeHeadless tests passed after repairing the five fixtures. |
| O36 | T12 | Local HTTP disconnect after the replacement save. The client observed cancellation and the server retained only the newly linked bytes. |
| O37 | T41 | Read-only review reconciled 24 overdue leases and checked 20 related tables. The receipt on lease 45 and the multiple rent lines need original supporting documents. |
| O38 | T11 | Verified two blocked customer decisions and a potential demo vehicle. Recheck any proposed booking in its actual branch and date range. |
| O39 | T41 | Zero, seven and 66 selected rents each blocked direct source selection. Search warned and returned both unaffected contracts. No invoice items appeared. |

[Scope and counts](evidence/Z3-20261217-06/README.md) · [Outstanding evidence](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-06)

<a id="wave-three-07"></a>
### Z3-20261217-07 · Demonstration leases · 17 December 2026

| Attempt | Scope | Result |
| --- | --- | --- |
| O40 | T41 | Encrypted row snapshots, staged rehearsal, exact restore and independent verification passed. |
| O41 | T41 | 24 leases, 23 returns, one active agreement. Deposit usage and two posted journals unchanged. |
| O42 | T41 | All 24 details and 38 invoice periods reconciled. Branch isolation passed on the read probe. |
| O43 | T41 | Hosted trial login succeeded after two 503 responses. List, two details and due periods returned 200. |
| O44 | T41 | 58 backend and 136 Angular tests passed, including archived charges, year-end allocation and retry. |

[Evidence](evidence/Z3-20261217-07/README.md) · [Demo scope and recovery](DATA_CORRECTION_REGISTER.md#trial-three-07)

<a id="wave-three-08"></a>
### Z3-20261217-08 · Subscription resilience and lease VAT · 17 December 2026

| Attempt | Scope | Result |
| --- | --- | --- |
| O45 | Security and subscriptions | 37/37 passed, including real Identity validation with a simulated transient response, wrong tenant and sustained failure. Cold hosted check pending. |
| O46 | Login and workspace | 190/190 Angular tests and scoped lint passed. Temporary error feedback, manual retry and session retention verified. |
| O47 | T41 | Discount 25 reconciled at 918.75 with either a new or a previously saved first period. Journal construction balanced without posting. |
| O48 | T41 | All 24 trial details, five pages, 38 periods and zero out-of-scope rows matched using local services against trial SQL. |
| O49 | Lease and rental | 151/151 passed. Angular development build passed. [Regression coverage and build notes](evidence/Z3-20261217-08/README.md#regression) |

[Evidence](evidence/Z3-20261217-08/README.md) · [Phase status](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-08) · [Open checks](DEFECT_REGISTER.md#wave-three-08)

<a id="wave-three-09"></a>
### Z3-20261218-09 · Hosted trial publication · 18 December 2026

| Attempt | Scope | Result |
| --- | --- | --- |
| O50 | Integration | Merged Backend 21, Angular 44 and book 3. Compared merge trees with reviewed heads. |
| O51 | Five trial sites | Published 81, 10, 74, 75 and 14. Both main bundles matched the local builds by SHA-256. |
| O52 | Login and list | First direct login and list succeeded in 13.402 s and 27.204 s. Subsequent requests took 0.979 s and 0.654 s. |
| O53 | T41 | 24 agreements, two detail reads and both billing cutoffs matched the trial baseline. |
| O54 | Browser | Chromium rendered 3 current-month rows and all 24 demo rows at both 1440 and 390 pixels. See [coverage and limitations](evidence/Z3-20261218-09/README.md#browser). |

[Release evidence](evidence/Z3-20261218-09/README.md) · [Defect follow-up](DEFECT_REGISTER.md#wave-three-09) · [Remaining approvals](PHASE_THREE_OPERATIONS_AUDIT_RESULTS.md#cycle-09)

<a id="startup-01"></a>

### Phase 3.5 · 18 December 2026

| Attempt | Surface | Observation |
| --- | --- | --- |
| ST01 | Hosted release, PF08–09 | First ERP OPTIONS took 26.279 s before the 2.855 s list. Both trial logins and reads succeeded. No confirmed recycle. |
| ST02 | Isolated processes, PF08 | Three runs per version. Trial service start returned in 2.44–2.89 ms while preparation continued. In-process HTTP checks covered trial and production profiles. |
| ST03 | Local Angular, PF07 | Sign-in opened without a workspace download. Verified root, login, protected link and return destination. |
| ST04 | Local UI with deployed services, PF09 | Dashboard and 24 filtered contracts rendered at both widths with startup requests blocked. |
| ST05 | Regression | 6 branch and warm-up tests, 41 platform tests and 181 client tests passed. |

<a id="startup-hosted"></a>

### Phase 3.5 · Hosted trial on 18 December 2026

| Attempt | Surface | Outcome |
| --- | --- | --- |
| ST06 | Release | Pass. All five trial sites published, served main bundles matched. |
| ST07 | Immediately after release | Fail. One 503 on login. Separate desktop retry succeeded with both lists. |
| ST08 | Desktop after 5 h 59 min | Fail. Login succeeded, ERP read failed, no dashboard snapshot. |
| ST09 | Mobile after 25 min | Functional pass. Slow access lookup. Both reads rendered all 24 rows. |
| ST10 | Immediate desktop retry | Functional pass. Both lists rendered all 24 rows. |
| ST11 | Desktop after 36 min | Functional pass. Both lists rendered all 24 rows. |
| ST12 | Active services | Pass. Two direct login and read pairs returned 200. |

[Deployment and browser observations](evidence/Z35-20261218-02/README.md) · [Open issues](DEFECT_REGISTER.md#startup-hosted)

[Report](PHASE_THREE_HALF_STARTUP_RESULTS.md) · [Evidence and constraints](evidence/Z35-20261218-01/README.md)

<a id="startup-retest"></a>

### Phase 3.5 · Startup fixes and follow-up deployment

| Attempt | Scope | Outcome |
| --- | --- | --- |
| ST13 | Scoped regression | Pass. 222 client, 41 platform and 61 ERP cases. ESLint clean on seven changed files. |
| ST14 | Five sites and first visit | Pass. Login returned 200 with one POST and both searches showed 24 rows. Access took 11.069 s. |
| ST15 | Mobile after 44 minutes | Functional pass. Self-access 265 ms. Dashboard 27.292 s, including concurrent slow branch and language reads. |
| ST16 | Desktop after 25 minutes | Functional pass. Self-access 308 ms. Dashboard 11.909 s, 24 rows twice. |
| ST17 | Browser transport loss | Pass. First access and first snapshot reads deliberately reset. Each recovered with a single login for the session. |

[Hosted measurements](evidence/Z35-20261218-03/README.md) · [Phase report](PHASE_THREE_HALF_STARTUP_RESULTS.md)

<a id="startup-branch-language"></a>

### Phase 3.5 · Branch and language loading

| Attempt | Scope | Outcome |
| --- | --- | --- |
| ST18 | Middleware and permissions | Pass. 76/76 scoped backend cases including action, verb, fallback language and write behavior. |
| ST19 | Five hosted packages and first desktop | Pass. First login 4.352 s, access 2.703 s, visible dashboard 10.752 s. |
| ST20 | Mobile after 25 min 16 s | Pass. Both branch reads 236 ms, language 657 ms, dashboard 6.125 s. |
| ST21 | Desktop after another 25 min 16 s | Pass. Branch reads 248 and 261 ms, language 1648 ms, dashboard 5.858 s. |
| ST22 | Separate desktop recovery | Pass. Two simulated resets recovered with one sign-in. Eight valid tables across ST19–ST22. |
| ST23 | Committed trial release | Pass. All five deployments, desktop and warm mobile sign-in, two dashboards and four 24-row tables. |

[Hosted measurements](evidence/Z35-20261218-04/README.md) · [Phase report](PHASE_THREE_HALF_STARTUP_RESULTS.md). Observation continues for 503 and first-use latency. No change to independent approval.

<a id="date-range-layout"></a>

### Phase 3.6 · Range visibility

| Attempt | Scope | Outcome |
| --- | --- | --- |
| DR01 | U02 reproduction | Confirmed clipped dates despite no page overflow. |
| DR02 | List and report fixtures | First run measured hidden report controls. Both tests passed after opening the test disclosure. Angular build and scoped ESLint passed. |
| DR03 | Desktop, mobile widths and sidebar states | [680 measurements on 17 routes](evidence/Z36-20261218-01/README.md) passed locally, 340 per direction. Hosted follow-up below. |
| DR04 | Five-site trial rollout and hosted date filters | [174 checks](evidence/Z36-20261218-01/hosted.csv) passed across Job, SalesAgreement and VehicleExpenseType. Physical display verification remains open. |

<a id="currency-settlement"></a>
### Phase 3.7 · Currency revaluation and settlement

[Execution record](PHASE_THREE_SEVEN_CURRENCY.md) · [K023](#k023) · [T05](END_TO_END_TEST_SCENARIOS.md#t05) · [D02](BUSINESS_RULES_DECISION_REGISTER.md#d02). Remains open for financial and external acceptance.

| ID | Scope | Observed | Remaining |
| --- | --- | --- | --- |
| FX01 | Source evidence | SQLite selected the latest eligible rate over the master value and a future rate. A closed month blocked posting. | Broader branch and tenant isolation. |
| FX02 | Revaluation | Balanced 2000 adjustment, unchanged original snapshots, rollback, retry at zero, reversal and replay. | Reconcile combined journals with the ledger. |
| FX03 | Customer collection | [Two consecutive slices](PHASE_THREE_SEVEN_CURRENCY.md#settlement-posting), equal values without an FX journal and revaluation of only the open balance. | Customer 618 matched across eight entries and seven cutoffs after [bank settlement](PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md#bank-review). [Review](PHASE_THREE_SEVEN_FINANCE_REVIEW_AR.md) pending. |
| FX04 | Supplier payment | Bill and payment posting, loss reversal and separate disposal cost tested. | Supplier 426 matched six entries and seven cutoffs after bank settlement. Independent sign-off pending. |
| FX05 | Precision and residuals | Zero, two, three and six decimal places. Consumed and residual slices retain original accounts. Duplicate contributions rejected. | Cross-currency agreement and ledger precision limits. |
| FX06 | Bank and cash | Receipt cash, bank weighted cost, zero residual, deficit and prior funding protection after settlement. Transfer arithmetic passed. [Cash revaluation and bank disposal](PHASE_THREE_SEVEN_CURRENCY.md#cash-retest) tested locally. Hosted cash valuation 2 and journal 251 reversed. [Bank 13](PHASE_THREE_SEVEN_CURRENCY.md#bank-disposal-hosted) consumed valuation 3 in settlement 6 and closed at zero. | Fees, posted transfers and independent review. |
| FX07 | Stale requests and concurrency | SQL Express produced one success, one conflict and two idempotent retries. Changed rate, stale token, wrong reversal order, rollback and [repeat previews after matching](PHASE_THREE_SEVEN_CURRENCY.md#fx-pair-repeat) tested. Two simultaneous hosted retries with one operation ID returned one valuation. | Sustained hosted load and competing writes. |
| FX08 | UI | [Dedicated route](PHASE_THREE_SEVEN_CURRENCY.md#settlement-page), access, calculator, projected journal, history and output. 24 Chrome checks with intercepted HTTP, including cash scope. [Hosted cash cards](PHASE_THREE_SEVEN_CURRENCY.md#cash-cards-hosted) passed at 390, 1366 and 1440. [Cold-start alert FX-H11](PHASE_THREE_HALF_STARTUP_RESULTS.md#fx-recheck-19) remains open after warm probes. | Native print preview after fix, actual downloads and devices. |
| FX09 | History | Unproven allocations and broken valuation lineage blocked. [Trial inventory](DATA_CORRECTION_REGISTER.md#fx-storage) recorded the baseline. | No historical rates reconstructed. |
| FX10 | Financial and external acceptance | Open. | Independent reconciliation of accounts, statements and close. |
| FX11 | Document approval | [Source tests and trial](PHASE_THREE_SEVEN_CURRENCY.md#foreign-approval). Initial 50/50, then 58/58 with SQL Express. VAT and approval registration fixed and retested on 74. [Reversal and reports](PHASE_THREE_SEVEN_CURRENCY.md#reports-retest). [FX-H12](PHASE_THREE_SEVEN_CURRENCY.md#bank-disposal-hosted) returned the correct 409 for rounding on 74. Bill 14 approved with a balanced quote. | Recheck linked sources before expanding scope. |

<a id="vehicle-display-run"></a>
### Z4-20261220-34 · Hosted trial vehicle display

[Vehicle data correction](DATA_CORRECTION_REGISTER.md#vehicle-display-repair) covered 70 of 78 non-deleted vehicles and two QR labels. Two independent reads matched the planned values. All three rental invoice lines retained matching plates. Branch conflicts, unassigned labels, UI search, print and export remain open. [Phase 4 closure review](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#vehicle-display-review) keeps the 78-entry audit open.

<a id="operations-run-35"></a>
### Z4-20261220-35 · Operating cycles and SQL retries

[Local runs](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#operations-35) cover T42–T45, selected sales, administration and support paths. The [route comparison](evidence/Z4-20261220-35/phase4-roots.csv) covers the 78 entry points structurally. The [trial data review](DATA_CORRECTION_REGISTER.md#operations-history-35) includes a reversible class and daily tariff label change. Historical trip discrepancies, end-to-end roles, device tests, D26 and independent acceptance remain open.

<a id="route-run-36"></a>
### Z4-20261220-36 · Fleet and trip display, date state and entry requirements

[Hosted observations and local tests](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#fleet-and-trips-36) include 78 route-registry checks, 84 vehicle, QR, workshop and CSV tests, plus 14 trip tests. Twelve trip checks repeat the earlier selection. Do not sum them as new acceptance variants. [Four demo trips](DATA_CORRECTION_REGISTER.md#four-new-trips-36) were rechecked through the hosted list. The [date restoration fix](DEFECT_REGISTER.md#z4-ui04) is local.

<a id="hosted-37"></a>
### Z4-20261220-37 · Hosted menu intake and workshop vehicle correction

[Observations](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-grid-37) cover one path for each of the 71 menu-linked roots. [Seven unvisited roots](evidence/Z4-20261220-37/hosted-entries.csv) had no menu link in the baseline. No operation status changed. Local regression passed 39 server and 39 browser component cases, including a new SQL Express regression. The [fleet repair](DATA_CORRECTION_REGISTER.md#fleet-37) was applied to hosted trial data. The list correction and guide are local. Retest one row per vehicle after deployment and retain all prior visits in history.

<a id="hosted-38"></a>
### Z4-20261220-38 · Hosted vehicle number normalization

[Trial data correction](DATA_CORRECTION_REGISTER.md#vehicle-number-normalization) replaced 47 random `VEHICLE-*` values and five null `Vehicle.No` values with deterministic `VEH-####` values for the 78 non-deleted vehicles of subscription 1007. The guarded SQL transaction changed 52 rows, preserved plates, fleet numbers, vehicle relationships, QR labels and financial documents, and verified 78 distinct normalized values on an independent read. The hosted dashboard login and FleetVehicle route loaded successfully. This closes the vehicle-number data sub-gate only. D25, D26, hosted write/approval, print/device and independent financial/external acceptance remain open.

<a id="phase-four-final-gate"></a>
### Z4-20261220-43 · Final phase-four gate

The demo data and evidenced operating paths are complete. Vehicle numbering is normalized for all 78 live vehicles. Hosted T39 quantity/reversal and matched job-price valuation passed, hosted T40 save/approval/reversal passed, local regression passed 118/118 backend and 193/193 Angular cases, and the 390×844 report layout passed. D25 remains a demo-only assumption that negative issues stay blocked. D26 remains a demo-only weighted-moving-average proposal. Print/download artifact evidence, physical device proof, stock-to-ledger reconciliation and independent financial/external acceptance remain open, so the phase is technically complete for demo preparation but not formally accepted.

<a id="stock-costing"></a>
### Phase 4.2.1 · Stock quantities and costing

[Stock test plan](PHASE_FOUR_STOCK_COSTING_PLAN.md) · [Z4-11 local runs](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-11) · [Z4-12 receipt retest](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) · [Z4-13 supplier posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) · [Trial history and rollback](DATA_CORRECTION_REGISTER.md#sc12-rehearsal). Original screen inventory and financial acceptance remain separate.

[Z4-14 independent replay](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#cost-model) · SC06–SC11 · 54/54 model checks, 143 movement rows. Includes synthetic freight, tax treatment, pack conversion, separate companies, late billing, transfer propagation, returns and reversal guards. These are comparison results only. Retain the application statuses below pending [D26](BUSINESS_RULES_DECISION_REGISTER.md#d26), implementation and runtime reconciliation.

| ID | Case | Status |
| --- | --- | --- |
| SC01 | Available quantity, split lines and exact depletion | Partial · SQL shortage, split lines, exact depletion and replay. SQL stock batch Z4-20261219-06 passed 15/15. [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) permitted reducing a consumed opening to exactly zero available |
| SC02 | Direct and generated issues, branch and user access | Partial · [Branch access](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#access-retest) and [generated issue](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) passed including edits, approval retry and source links. [One-sided report access](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#sql-boundaries) passed. [Z4-28](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) rejected inactive, unknown and view-only branches for new openings. Interactive user cycle pending |
| SC03 | Concurrent approval against a shared balance | Partial · [Fresh-context replay and audit](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#replay) passed for competing issues and issue vs transfer. [SQL rollback, lost HTTP response and Angular recovery](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#sql-boundaries) passed locally. [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) serialized opening reduction against issue approval. Hosted user workflow pending |
| SC04 | Transfer, consumption and reversal | Partial · [Receipt cancellation and reapproval](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit), linked draft cancellation, unlinked shortage, transfer and return guards passed locally. [Dated return and issue cancellation](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-dates) checked. [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) blocked removal after use and permitted removing unused opening stock. [Z4-28](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) prevented stock in another branch from covering an unsafe reduction. [Z4-30](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) separated receipt unapproval from dated void after consumption and replenishment. Hosted workflow pending |
| SC05 | Missing policy setting and configuration paths | Partial · [General flag and document choice](SETTINGS_MASTER_MATRIX.md#stock-policy) traced separately. No shortage override found. [SQL persistence and Angular controls](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) verified. The receipt choice controlled draft creation in all four combinations. [Create-only preference](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-preference) connected in the local editor. Live settings-to-receipt cycle and user acceptance pending |
| SC06 | Weighted cost and opening quantities | Partial · [Linked receipt and bill](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) held quantity at five. Posted net stock debit 65 vs report value zero. [Z4-25](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) excluded future opening journals from dated unit cost and stock value. [Z4-27](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-replacement) reconciled a branch opening change to the ledger and trial balance. [Z4-28](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-branches) added explicit branch selection and reconciled the recreated branch 11 opening to 300 in stock and ledger. [Z4-32](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-demo-rehearsal) reconciled three bills to 3325 of inventory debits while the report still valued 21 units at zero without an opening. D26 remains open |
| SC07 | Discounts, landed costs, tax and precision | Partial · [Discount allocation, supplier VAT and exemption](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation), [unit mismatch](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#grn-edit) and [fractional cost](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#fractional-return) covered. [Z4-33](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-demo-catalog) verified Each and Set for 14 demo items and flagged historical filter lines recorded in distance units. Freight, nonrecoverable VAT and pack conversion unresolved |
| SC08 | Returns after a cost change | Partial · [Workshop return](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#fractional-return) and [supplier split credits](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) tested. Rounding reconciled to the original bill. [Z4-20](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-dates) checks return coverage by day. [Z4-21 source eligibility](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-source) and [19 independent allocation examples](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source) checked. [Z4-22](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-source-links) added saved line allocations. [Z4-23](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-ui) checked the editor, source contention and recovery after reversal. [Z4-24](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-legacy) checked individual limits, shared capacity and reversal with unlinked historical returns. [Z4-32](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#demo-return-cost) compared original cost 125 with current average 135 after a transfer. The linked return posted only once. Inventory return valuation awaits D26 |
| SC09 | Transfer between branches with different average costs | Partial · [125 to 100 transfer](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#transfer-valuation) kept company totals constant but branch values fell by 75 in aggregate. Reversal restored both. [Two-company SQL isolation and single-branch report effects](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#sql-boundaries) passed. [Z4-32](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-demo-rehearsal) moved three units into an empty branch and preserved company quantity 20 before the return. D26 remains open |
| SC10 | Zero balance, backdating and recalculation | Partial · [Daily quantities](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#period-retest) and [closed-month supplier posting guard](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#bill-reconciliation) passed. [Month and year close](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) did not reconcile stock automatically. [Z4-25](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#opening-cutoff) checked a repeat read, end-day and midnight opening journals, branch and company totals, and undated output. [Z4-26](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#period-workbook) verified two dates in Arabic and English workbooks, blocked incomplete output and retried successfully with intercepted HTTP. [Z4-29](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) prevented past day-end deficits on opening changes and checked dated voids. [D26 sensitivity](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#reversal-sensitivity) showed a 50 valuation difference at equal quantities. [Z4-30](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) checked intraday shortfalls and simultaneous timestamps for opening edits and receipt unapproval. [Hosted replay](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-intraday) found no further intraday company deficit hidden by a positive or zero close. Operational period policy and value restatement remain open |
| SC11 | Workshop cost, vehicle and ledger reconciliation | Partial · [Job and vehicle](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-cycle) retained net parts charge 150 vs receipt price 125. [Pricing preferences and quality gate](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#settings-sql) exercised in two cycles. Job price unchanged. [Z4-18 posting](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#job-posting) used a service-created invoice, tested missing, inactive and active revenue centres, approved the journal and released the vehicle. Zero units with a 250 stock debit. [Z4-19](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-close) reconciled the stock ledger and trial balance, closed the period and corrected workshop vehicle attribution. [Two possible costs for one return](PHASE_FOUR_MOVING_AVERAGE_DESIGN.md#return-source) confirm the need for line allocation. [Z4-24](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#workshop-return-legacy) verified two source lines under one issue in both report modes. Cost recognition and profitability remain open |
| SC12 | Historical inventory and [corrections](DATA_CORRECTION_REGISTER.md#stock-history) | Partial · [20 effective lines](DATA_CORRECTION_REGISTER.md#sc12-dec19) rechecked. [Local rollback](DATA_CORRECTION_REGISTER.md#sc12-rehearsal) reproduced 15 closed-period lines and three open-period exceptions. [Z4-29](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-opening-history) exercised six synthetic historical cases in tempdb. [Z4-30](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#stock-intraday) used isolated intraday movements. [Z4-31](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#hosted-intraday) matched 20 hosted lines at 15 item timestamps. Three ties were within single documents. No cross-document ties were found. Closed periods, unassigned branches and unmatched returns remain open. [Z4-32](DATA_CORRECTION_REGISTER.md#sc12-demo-rehearsal) rejected all seven open-period branch assignment combinations in local rollback tests. [Z4-33](DATA_CORRECTION_REGISTER.md#sc12-catalog-repair) corrected 14 unlinked hosted trial items. Seven still lack a base unit. All 20 historical movements were preserved. Account-level checks pending |

### Template for subsequent runs

Attach the [historical data check](DATA_CORRECTION_REGISTER.md#gate) to every run, including earlier phases affected by changed data.

Copy the following schema rows for each run. Join all records by run ID. Do not edit the original failed attempt during retest.

| Run ID | Case and variant | Revision and environment | Screen or API and operation | Role, company and branch | Fixture and initial state | Steps and expected outcome |
| --- | --- | --- | --- | --- | --- | --- |
| RUN-{number} | cycle, VAR ID, case and pack | build, profile, time | route, mode and action | synthetic scope | IDs, amounts, status | inputs, expected state and totals |

| Run ID | Actual and difference | Status | Severity and defect | Redacted evidence | Reviewer and date | Retest or blocker |
| --- | --- | --- | --- | --- | --- | --- |
| RUN-{number} | observed state and totals | one status | S1–S4 and DEF ID if failed | trace, output, image or report | name and UTC | prior run or dependency and next action |

Use Not Run before execution, Blocked for an unavailable dependency, Fail for a reproduced mismatch, and Pass only with expected and observed results plus evidence. A failed variant keeps its parent open. A parent with incomplete variants cannot pass. Exclusions require a separate documented decision. Distinguish technical faults from unresolved business decisions.

## Review evidence by operation

| Operation key | Owner and contract | Inputs and state axes | Reader or write path | Settings and impact | Data decision | Required variants | Evidence and acceptance |
| --- | --- | --- | --- | --- | --- | --- | --- |
| root / mode / action | source, rule and reviewer | preconditions, transitions and denied cases | UI → API → store → output | field IDs, X IDs and precedence | DR IDs or read-only owner | case IDs and contexts | attempt IDs and G0–G6 |

For each operation record source findings independently from observed behavior. Include inherited handlers and overrides, screen guide, output parity, performance evidence and rollback boundaries. Summarize with [the counting rules](QA_ACCEPTANCE_CRITERIA.md) at the screen, module and release levels.

<a id="remaining-hosted-checks"></a>
19 December 2026 · Hosted completion retest. Five site probes, a 35-second idle login, the first filtered dashboard read and the warm dashboard read are recorded in [PF09](PHASE_THREE_HALF_STARTUP_RESULTS.md#pf09-cold-retest-19). Statement of Account loaded on site 75 with two rows and balanced totals. Print was invoked but native preview could not be certified by automation. The Excel click did not yield an observable file within 30 seconds. Device, printer, download and external financial acceptance remain open.

<a id="fx-workbook-test"></a>
19 December 2026 · [FX08 workbook retest](PHASE_THREE_SEVEN_CURRENCY.md#fx-workbook-19) passed both generated workbooks and blocked stale output after filter and access changes. ChromeHeadless passed 37/37 including 24 currency cases. Server retests passed 25/25 and 29/29 in separate filters. [PF09 browser follow-up](PHASE_THREE_HALF_STARTUP_RESULTS.md#pf09-browser-19) reached the dashboard at both widths in one session. Hosted disk download, printer, restricted hosted role, independent review and intermittent startup timing remain open.

<a id="hosted-39"></a>
### Z4-20261220-39 · Phase 4 closure gate review

| Check | Result | Evidence / blocker |
| --- | --- | --- |
| Vehicle number normalization | Pass | 78/78 unique `VEH-####`, 0 random, 0 blank, rollback retained |
| Hosted dashboard and workshop vehicle list | Pass | Site 75 login, dashboard and 15-row workshop list loaded |
| Backend Phase 4 focused regression | Pass | 118/118 local SQL Express tests |
| Backend solution build | Pass with warnings | 0 errors, 4 existing NuGet vulnerability warnings |
| Customer Portal build | Pass | Development Angular build completed |
| Customer Portal focused browser tests | Blocked | Vitest browser provider package is not installed in this environment |
| Hosted T39 workshop write/approval | Open | Hosted write evidence not yet captured |
| Hosted T40 branch transfer/ reversal | Open | Hosted write evidence not yet captured |
| Print, physical devices and financial/external acceptance | Open | Independent evidence required |

**Phase status:** operational sub-gates passed where evidenced. Final Phase 4 closure remains open until all rows marked Open have dated evidence and the financial reviewer signs off.

- [Z4-42](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-42) أعاد تشغيل مجموعات الورشة والمخزون في الواجهة بنتيجة 193/193، ونجح بناء التطوير. تحذير NG0912 موجود لكنه لم يسبب فشلًا. تبقى مخرجات الموقع المستضاف والطابعة/الجهاز والقبول المالي والخارجي خارج هذا التشغيل.

<a id="z4-output-45"></a>
### Z4-44 وZ4-45 · إعادة اختبار مخرجات المخزون

| الحالة | النتيجة المثبتة | المتبقي |
|---|---|---|
| بيانات المركبات | نجح فحص 78 مركبة وعلاقة الموديل بالماركة. | إعادة اختبار Z4-UI05 على النسخة المنشورة. |
| التصدير | نجح تنزيل وقراءة 16 ملف Excel من أربعة تقارير بلغتين ومقاسين في Chrome بعد التصحيح. | باقي مسارات المرحلة خارج هذه العينة. |
| الطباعة | تم تكرار قص آخر عمود ومعالجته محليًا. نجح فحص 16 ملف PDF بقاعدة التنسيق المحلية. | النشر والحوار الأصلي والطابعة والجهاز الفعليان. |
| بطاقات الأصناف | نجحت المحاكاة والحفظ واسترجاع تجريبي وقراءتان مستقلتان. لم تتغير الأرصدة. | ثلاث وحدات متعارضة والعجز السابق والفروع. |
| حساب المخزون | تطابق الصفر لحساب 111 في الأستاذ وميزان المراجعة دون فرع. | لا توجد حركة مالية فعالة تثبت D26. |

راجع [التنفيذ](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-45) و[ورقة المراجعة](PHASE_FOUR_FINANCE_REVIEW_AR.md). تستمر حالات SC01–SC12 الجزئية دون تغيير الحكم التاريخي أو إضافة مداخل مقبولة.

<a id="posting-46"></a>
### Z4-46 · الاعتماد والأستاذ وتسوية المعدات

نجحت [المجموعة النهائية](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-46) في 25 من 25 حالة تشمل ست حالات SQL محلية. اكتمل اختبار الحجز والإنهاء وعدم الحضور في T42، وتكرار توليد فترة النقل بعد الاعتماد في T43، وإدخال ساعات المعدات واعتمادها وفوترتها وإرجاع المعدة وتخصيص سند موجود والإقفال وإعادة الفتح في T44، ومطابقة الإهلاك وعزل الفروع في T45. وثّقنا [المحاولات وأسباب إعادة التشغيل](evidence/Z4-20261220-46/checks.txt). لم نعدّ العينات المتكررة حالات إضافية.

تبقى الصفوف الأربعة مفتوحة للتحقق من واجهات النسخة المنشورة والصلاحيات والطباعة والاعتماد المستقل. [فحص SC12](DATA_CORRECTION_REGISTER.md#catalog-46) للقراءة فقط. لم تتغير الأرصدة التاريخية ولا نتيجة تقييم المخزون.

<a id="screen-47"></a>
### Z4-47 · شاشات التشغيل والإهلاك على الاستضافة

فُحصت 11 شاشة على موقعي 1366×768 و390×844. نجحت طلبات الدخول والتحميل دون HTTP 4xx/5xx أو أخطاء صفحة، وكان overflow الأفقي صفرًا. ظهرت بيانات الرحلات والرحلات المجدولة واتفاقية المعدات، ونجح تنزيل 8 ملفات Excel بنفس الصفوف والأعمدة والمحتوى بين المقاسين. نجحت دورة الطباعة المعترَض عليها للرحلات والرحلات المجدولة وعاد الزر متاحًا. تقارير الإهلاك كانت خالية، فبقي الإخراج معطلاً حسب التصميم.

عند إجراء Z4-47 لم يكن هناك أصل حي أو قيد إهلاك. عولج نقص العينة في [Z4-48](#hosted-48).

<a id="hosted-48"></a>
### Z4-48 · إعادة اختبار T45 وSC12 على الاستضافة

نجحت [مطابقة الأصل 37](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-48) بتكلفة 36,000 وإهلاك 1,000 وصافي 35,000. نجحت 18 قراءة للأستاذ والميزان عبر ثلاثة نطاقات. بعد [تصحيح الديمو](DATA_CORRECTION_REGISTER.md#demo-48) تطابقت كميات 29 صنفًا مع التقريرين، و17 مرجع وحدة مع البطاقات، واختفت الأرصدة السالبة من تسلسل الحركات الفعالة.

شمل [فحص المخرجات](evidence/Z4-20261220-48/checks.txt) ثماني شاشات على مقاسين و18 تصديرًا، منها اختيار سنة 2026 في تقرير الإهلاك. استُدعي أمر الطباعة دون إرسال ورق. تبقى [مراجعة التقييم](PHASE_FOUR_FINANCE_REVIEW_AR.md) واختبار الجهاز والطابعة والصلاحيات المقيدة على نسخة القبول والاعتماد الخارجي مفتوحة.

<a id="valuation-49"></a>
### Z4-49 · تكلفة الوارد وتحويل الفروع

نجحت [12 حالة SQL محلية](evidence/Z4-20261220-49/tests.csv) دون تخطٍّ، منها ثلاث حالات جديدة. ظلّت كمية الشركة وقيمتها ثابتتين بينما تغيّر مجموع قيم الفروع بمقدار −375 أو −75 أو صفر أو +75 بحسب افتتاحية الوجهة. عادت القيم مع العكس. أعيدت قراءة [مصادر التجربة](DATA_CORRECTION_REGISTER.md#cost-49) دون كتابة. [التفاصيل وحدود الاختبارات](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-49) · [مراجعة D26](PHASE_FOUR_FINANCE_REVIEW_AR.md#valuation-49). تبقى ملاحظات التقييم مفتوحة.

<a id="moving-50"></a>
### Z4-50 · المتوسط المتحرك حسب الفرع والصنف

اعتمد المالك [قاعدة تقييم التقارير](BUSINESS_RULES_DECISION_REGISTER.md#d26). نجحت [29 حالة محلية](evidence/Z4-20261220-50/tests.csv) تشمل 26 حالة SQL معزولة. استقرت قيمة التحويل عند 1,450 وجاءت قيمة التسع قطع 900 في إعادة إنشاء عينة الديمو. [نتائج التنفيذ](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-50) تحل محل خط أساس Z4-49 للتقريرين محليًا. تظل نسخة الاستضافة وإعادة فحص التصدير والصلاحيات والطباعة والأداء على سجل كبير ومطابقة الأستاذ والاعتماد المستقل مفتوحة.

<a id="z4-51-performance"></a>
### Z4-51 · قياس أداء خوارزمية تقييم المخزون

| النطاق | النتيجة | الدليل | الحالة |
|---|---|---|---|
| MovingAverageReplay في الذاكرة | ثلاث تشغيلات على 10,000 حركة، 44.9 و48.1 و49.9 مللي ثانية، مع 10,000 وحدة وقيمة 1,000,000 في كل تشغيل | [checks.txt](evidence/Z4-20261220-50/checks.txt) | Pass للاستدلال المحلي فقط |
| SQL وAPI والمتصفح والاستضافة | لم تُقَس في هذا التشغيل | [حدود Z4-50](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-50) | Open |
| التصدير والطباعة والجهاز الفعلي | لم تُختبر على النسخة الجديدة | [حدود Z4-50](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-50) | Open |

لا تُستخدم نتيجة الذاكرة وحدها لإغلاق معيار الأداء أو المرحلة. الاعتماد المالي والخارجي يظل مفتوحًا.

<a id="z4-52-performance"></a>
### Z4-52 · قياس SQL والاستضافة بعد النشر

| الاختبار | النتيجة | الحالة | الدليل |
|---|---|---|---|
| 10,000 حركة على SQL Express معزول | الملخص 1.61 ثانية، التفصيلي 5.12 ثانية، والقيم مطابقة | Pass محلي | [tests.csv](evidence/Z4-20261220-52/tests.csv) |
| قراءة الاستضافة الأولى بعد النشر | تكررت 503 في الملخص والتفصيلي، ثم سجل التفصيلي 37.25 ثانية قبل الاستقرار | Open | [checks.txt](evidence/Z4-20261220-52/checks.txt) |
| قراءة الاستضافة بعد خمول 35 ثانية | الدخول 9.62 ثانية، الملخص 1.21 ثانية، التفصيلي 1.39 ثانية | Pass مع خطر أداء | [checks.txt](evidence/Z4-20261220-52/checks.txt) |
| واجهة الكمبيوتر والهاتف | ظهرت لوحة التحكم والتقريران، ولم يظهر overflow أفقي في العينة | Pass للعينة | [browser.md](evidence/Z4-20261220-52/browser.md) |

تظل مطابقة p95 وسجلات الخادم والصلاحيات والتصدير والطباعة الفعلية والاعتماد المالي والخارجي مفتوحة. لا نغلق المرحلة بنتيجة القراءة المحلية أو بعينة الاستضافة وحدها.

<a id="z4-53-503"></a>
### Z4-53 · 20 ديسمبر 2026 · إعادة اختبار 503 بعد المعالجة

- **النطاق** · نشر المواقع الخمسة، دخول حساب الديمو، وقراءة `StockReports/GetStockSummary` على Site 74 عبر HTTP التجريبي.
- **المعالجة** · إعادة محاولة واحدة للحالات المؤقتة في `ErpPlanAccess` ورفع مهلة العميل إلى 10 ثوانٍ مع تسجيل المحاولة.
- **النتيجة** · 5/5 قراءات متتالية بعد النشر أعادت 200، ثم دورة بعد خمول 35 ثانية أعادت الدخول 200 والتقرير 200. أول قراءة استغرقت 32.578 ثانية، ثم استقرت القراءات بين 0.631 و0.853 ثانية. دورة الخمول استغرقت 0.881 ثانية للدخول و0.682 ثانية للتقرير.
- **الحالة** · Pass للعينة بعد الإصلاح، مع إبقاء أداء الإقلاع البارد والتتبع التشغيلي وp95 مفتوحًا. لا تغيير في حالة الاعتماد المالي أو الخارجي.

الدليل [Z4-53](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-53).

<a id="z4-54-503"></a>
### Z4-54 · إعادة النشر النهائي · 20 ديسمبر 2026

أُعيد نشر الـcommit النهائي على المواقع الخمسة. نجح الدخول و3 قراءات تقرير متتالية دون 503. القراءة الباردة الأولى 30.977 ثانية، ثم 0.780 و0.705 ثانية. الحالة Pass للعينة، مع إبقاء متابعة الإقلاع البارد وp95 والاعتماد المالي والخارجي مفتوحة.

الدليل [Z4-54](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#z4-54).

<a id="z5-01"></a>
### المرحلة الخامسة · Z5-20261220-01 · 20 ديسمبر 2026

نفّذ Codex [الفحص المحلي](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-01) ضمن R08. نجح 220 من 230 اختبار خلفية و120 من 162 اختبار واجهة. نجحت ثلاث حالات رفض ضمن D07 وفشلت حالة الحفاظ على الإعدادات في T14. لم تُحسب محاولة تشغيل الفحص الإضافي الناقصة الاعتماديات ضمن النتائج. [الأدلة](evidence/Z5-20261220-01/README.md) · [العيوب](DEFECT_REGISTER.md#z5-01).

تبقى T18 وT37 وA12 مفتوحة للصرف والقيد والإلغاء والمطابقة. لم تُعتمد أي شاشة من المداخل الـ24، ولم تتغير حالة [المرحلة الرابعة](PHASE_FOUR_OPERATIONS_AUDIT_RESULTS.md#handoff-5).

### Z5-02 - متابعة إعدادات الرواتب

أُعيد فحص T14 محليًا ونجحت 6 حالات محرر و4 فحوص إضافية تشمل ثلاث حالات D07. ما زال T18/T37 مفتوحًا للصرف الفعلي والقيود على SQL Server والاعتماد المالي والخارجي.

### Z5-03 · A12 صرف الرواتب

نجح اختبار SQL Server المعزول للصرف الجزئي والتكرار والإلغاء ومطابقة القيد: 1/1. الاعتماد المالي والخارجي وتجربة الاستضافة ما زالت مفتوحة.

<a id="z5-04"></a>
### المرحلة الخامسة · Z5-04 · 20 ديسمبر 2026

راجع [تقرير الفحص](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) و[الأدلة](evidence/Z5-20261220-04/README.md). اختُبرت القسائم والمسيرات والإجازات في 12 مشاهدة محلية مع خدمات التجربة. تطابقت 12 ورقة Excel عبر المقاسين وظهر كل رقم قسيمة في تقارير A4 الأربعة. طُبعت القسيمة الفردية أربع مرات. بقيت [بيانات تاريخية](DATA_CORRECTION_REGISTER.md#z5-04) تحتاج تصحيحًا. لم تُرفع النسخة ولم تُغلق المرحلة.

<a id="z5-05"></a>
### Z5-05 · 20 ديسمبر 2026 · مسار الإجازات والخصومات وT37

نجحت [23 حالة](evidence/Z5-20261220-05/tests.csv) منها التنافس على الإجازة وأثر الغياب والأقساط على صافي الراتب. [أُعيد تجهيز الديمو](DATA_CORRECTION_REGISTER.md#z5-05) وتحقّقنا من نتيجة الرجوع دون تثبيته. طابقنا 12 كشفًا مع الأستاذ و[17 زوجًا من Excel](evidence/Z5-20261220-05/exports.csv) على المقاسين. ظهر رقم المراجعة الجديدة ضمن [تقارير القسائم](evidence/Z5-20261220-05/print.csv). تظل [بقية المرحلة](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05) مفتوحة.

<a id="z5-06"></a>
### Z5-06 · 20 ديسمبر 2026 · تسوية نهاية الخدمة وT37

نجحت [26 حالة خلفية](evidence/Z5-20261220-06/tests.csv) و10 اختبارات Angular. شملت حالات SQL المحاسبة والصرف والإلغاء بعد إقفال الفترة والتعارض مع راتب لاحق. في [المتصفح](evidence/Z5-20261220-06/browser.csv) اختبرنا الحساب على الاستضافة وقفل النسخة والتصدير بمحاكاة منفصلة بالعربية والإنجليزية على مقاسين. [التفاصيل](PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06) و[حدود التحقق](evidence/Z5-20261220-06/README.md). لم تُسجّل تسوية مستضافة. بقي التحقق بعد النشر والاعتماد مفتوحين.

<a id="z5-07"></a>
### Z5-07 · دورة الراتب المتصلة

نجح اختبار SQL المعزول للاحتساب والاعتماد والصرف، ونجحت الواجهة المحلية في دورة الشهر من الاحتساب للحفظ والاعتماد والدفع. أصلحنا صيغة شهر المسير وارتفاع نافذة الدفع. لا تُعد هذه نتيجة نشر أو اعتماد.

<a id="z5-08"></a>
### Z5-08 · تصحيح بيانات الديمو

نجح التحقق بعد التصحيح لـ10 حركات إضافي و3 خصومات، مع صفر مسيرات في نافذة التصحيح. الأدلة [هنا](evidence/Z5-20261220-08/checks.csv).

اختبار حدود الصلاحيات المحلي لمسير الرواتب في Z5-08: 9/9 ناجح. التحقق من مستخدم محدود على الاستضافة لم يُنفذ بعد.

<a id="z5-09"></a>
### Z5-09 · فحص توافر الاستضافة

نجحت فحوص القراءة للمواقع الخمسة. أثبت الموقع 74 Swagger وstartup وتحدي المصادقة. لا تزال إعادة التحقق بعد النشر والصلاحيات المحدودة والأجهزة والاعتماد مفتوحة.

حزمة جاهزية النشر Z5-09 محفوظة ببصمة البناء والفروع الحالية. الرفع واختبار الحساب المحدود يحتاجان تنفيذًا خارجيًا منفصلًا.

## Z5-20261220-10 — hosted post-deployment verification

- Deployment: passed for sites 81, 10, 74, 75, and 14.
- Authenticated demo smoke test: passed for login, access restoration, workspace, companies, and branches.
- Responsive smoke test: passed at 1366×768 and 390×844 with no browser console errors.
- Pending: restricted-role hosted account verification and independent financial/external approval.

- Hosted HRM route smoke test passed for `/ProcessPayroll`, `/PaySlips`, and `/FinalSettlementProcess` using the demo admin session. No save or payment mutation was performed.

- Permission boundary evidence recorded for hosted `test` / `Test` role. Effective permissions are limited to two IndividualPartner keys. Login under that role and denial of Payroll Process access were verified successfully.

- Restricted-user hosted test completed successfully. Available navigation was limited to Customers and Administration, and direct Payroll Process access was denied as expected.


- Z5-20261220-11 automated hosted financial reconciliation passed for payroll run 4. Twelve payroll lines and twelve payment journals matched AED 33,600.00, with balanced debit/credit totals and zero outstanding. Human financial and physical printer approval remain open.

## Z5 closeout / Z6 start

أُغلقت المرحلة الخامسة تقنيًا بعد اكتمال اختبارات الاستضافة والحساب المحدود والمطابقة المالية الآلية. الاعتماد المالي والخارجي والطباعة الفعلية ما زالت ملاحظات مفتوحة ولا تُعد فشلًا في الاختبارات التقنية.

بدأت المرحلة السادسة بخطة جاهزية الإصدار والإعدادات والأمان والنسخ الاحتياطي والأداء. راجع `PHASE_FIVE_CLOSEOUT.md` و`PHASE_SIX_PLAN.md`.

- Z6-20261220-01 passed Web Deploy profile validation and 5/5 repeated Security login checks without 503. Sites 74 and 75 remain HTTP-only because their hosted TLS negotiation fails. SSL activation is an external hosting action.

<a id="z6-20261220-02"></a>
### Z6-20261220-02 · 21 December 2026 · phase six execution follow-up

نجح بناء Backend Release دون أخطاء وبناء Angular المستضاف. أعادت 15 عينة عامة عبر ثلاث جولات HTTP 200، منها جولة أولى بطيئة نسبيًا ثم جولتان أسرع بعد فاصل خمول 35 ثانية، ولم يظهر 503. نجحت إعادة تشغيل Platform Tests بنتيجة 226 من 226 بعد تسجيل `SubscriptionAccessClient` في حاوية الاختبار. فحص Angular lint استنفد ذاكرة Node، وتوقفت مجموعة Branch Access الطويلة بعد إخفاقات متكررة في تجهيز Currency وترجمة استعلام مرفقات InMemory، لذلك لم تُحسب ناجحة. أُنشئت نسختا Security وSubscription، بينما تعذر Backup لقاعدة Operations والتحقق من Restore بصلاحية الاستضافة الحالية. فحوص الجاهزية جزئية والمرحلة السادسة مفتوحة لمطابقة التقارير مع بقاء بوابات SSL والاستعادة والاختبارات المفتوحة والطابعة والاعتماد المالي والخارجي.

[الأدلة](evidence/Z6-20261220-02/README.md) · [متابعة الإغلاق](PHASE_SIX_CLOSEOUT.md)


<a id="z6-20261220-03"></a>
### Z6-20261220-03 · 21 December 2026 · focused regression closure

أُصلحت تجهيزات Currency ونطاق الفرع في الاختبارات، وجُعل فحص ملكية مرفقات التصحيح متوافقًا مع مزود InMemory مع إبقاء مسار SQL العلاقي كما هو. نجحت شريحة الاختبارات المركزة 71/71، منها 14/14 لتقرير استغلال المركبات، ونجح بناء Backend Release دون أخطاء. تُغلق هذه الشريحة فقط، بينما يظل تشغيل Branch Access الشامل ومسارات SQL الخاصة به بوابة مستقلة.

[الأدلة](evidence/Z6-20261220-03/README.md)

<a id="z6-reports"></a>
### Z6-20261221-05 · التقارير والمطابقة

بدأ فحص 32 مدخلًا حسب عمود المرحلة في سجل الشاشات. انتقل 28 سجلًا من Not Run إلى Open. تضم المجموعة أيضًا الأستاذ وملخص المخزون والتسوية البنكية ومجموعة التقارير التي تضم 59 رابطًا فريدًا. لا تتكرر المجموعة في عدد المداخل. تغطي الجولة T25 وT28 وA15 وR12 جزئيًا، وتبقى فترة التجربة والاعتماد المالي والطابعة منفصلة.

راجع [المصفوفة](evidence/Z6-20261221-05/REPORT_MATRIX.md) و[مطابقة الأرقام](evidence/Z6-20261221-05/README.md). لا تغيّر فحوص الجاهزية السابقة نتيجة التقرير إذا لم يُنفذ البحث أو لم تتوافر بيانات للمقارنة.

اكتمل فتح المسارات على المقاسين. سجلت الجولة 63 ملف Excel و54 ملف PDF لكل مقاس. قورنت عينات الميزان والأستاذ والدخل والميزانية والتدفقات والتمويل والمخزون والورشة. راجع [إعادة الإخفاقات](evidence/Z6-20261220-04/README.md) و[تغطية SC01 إلى SC12](evidence/Z6-20261221-05/STOCK.md). تظل حالات K قيد المراجعة إلى أن تتوافر أدلة كافية لتغيير حالة كل منها.

<a id="z6-release"></a>
### Z6-20261221-06 · تحقق ما بعد النشر

أُعيدت اختبارات البحث والتصدير على الديمو. نجحت مخرجات 22 محاولة في أول نشر، وأعادت محاولتان عيب الفترة اليدوية. نجحت المخرجات العشرة لخمس شاشات بالمقاسين على آخر حزمة. لا تُجمع المحاولات كشاشات جديدة. أضيفت مطابقات رواتب ديسمبر والمشتريات وإهلاك الأصل ومصادر القيود الثلاثة. راجع [الأدلة](evidence/Z6-20261221-06/README.md) و[الملاحظات](DEFECT_REGISTER.md#z6-published). لم يُغلق الاعتماد المالي أو المادي.

اكتمل [التشغيل الشامل](evidence/Z6-20261221-06/branch-access.csv) للمشروع بمعدل 3486/3486 مع تفعيل SQL، بينها 90 حالة مخزون. أُعيد فحص الرواتب والمخزون بعد انتهاء الحمل، وتبقى [ملاحظة الدخول](evidence/Z6-20261221-06/startup.json) مفتوحة.

<a id="z65-startup"></a>
## Z65-20261221-01 · أداء الدخول

راجع [تقرير المرحلة 6.5](PHASE_SIX_HALF_STARTUP.md) و[سجل كل محاولة](evidence/Z65-20261221-01/runs.csv). نجح 114 اختبارًا محددًا في الواجهة. نُشر f08ea401 على الموقع 75 وحده. تمت مقارنة ظهور البيانات قبل وبعد على المقاسين مع شبكة محدودة وإعادة فلترة. نجح تبديل العربية وفتح المسميات الوظيفية والأستاذ وإعادة التحميل والخروج وحفظ وجهة الرجوع. لا تُضاف مدخلات لشاشات المرحلة السادسة. تظل ملاحظة الأداء المتقطع مرتبطة [بسجل العيوب](DEFECT_REGISTER.md#z65-startup).

<a id="zr-01"></a>
## المرحلة R · جولة ZR-01 في 21 ديسمبر

انتقلت إدخالات التحويل الـ11 إلى Open. نجح [التحقق المحلي من الوجهات والصلاحيات](PHASE_R_REDIRECTS.md) مع 97 اختبارًا و64 فحص متصفح وحالتين للرجوع من مسودة. نجحت [الإعادة على 75](PHASE_R_REDIRECTS.md#hosted) للـ64 حالة وحالتَي المسودة. بقيت سجلات K مفتوحة للاعتماد الشامل. لا تشمل النتيجة كل عمليات شاشات الوجهة.

<a id="zg-01"></a>
## القبول الشامل · ZG-01

بدأ T23 وT24 في 21 ديسمبر. [النتيجة الجزئية](FINAL_ACCEPTANCE_REVIEW.md) تفصل فحص مقارنة السجل عن معاينة الخدمة وفحص ملكية الصفوف. تم اختبار 406 شروط ملكية على شركتين افتراضيتين. لا يوجد تنفيذ مسح. يظل D09 مفتوحًا.

<a id="zg-03"></a>
## القبول الشامل · ZG-03 · جلسة ERP

[تغيير سياسة الخمول واختباراتها](FINAL_ACCEPTANCE_REVIEW.md#zg03-session) في 21 ديسمبر 2026. نجح 19 اختبارًا للخلفية و93 للواجهة محليًا. نتائج الدورة صفر تخص سياسة الجلسة السابقة. تُعاد I08 على الديمو بعد نشر الواجهة وServerAPI.

### ZG-03 · جاهزية حزم الجلسة

نجح [بناء الديمو المعزول وفحص الحزم](FINAL_ACCEPTANCE_REVIEW.md#zg03-packages) محليًا للموقعين 74 و75. تكرار الاختبارات الـ19 على المصدر المعزول لا يضاف إلى تعداد الحالات السابقة. لم يتغير اعتماد I08.

<a id="zg03-real-idle"></a>
### ZG-03 · خمول الاستضافة الفعلي · 21 ديسمبر 2026

أُعيد اختبار I08 بعد نشر 0368a933 و808fc12e على موقعي الديمو. استمر التبويبان 60 دقيقة دون إدخال، مع تجديدين عبر 81 HTTPS، ثم ظهر التحذير في الدقيقتين 55:02 تقريبًا على المقاسين. ظهر زر الاستمرار داخل الشاشة بالعربية والإنجليزية، ثم خرج التبويبان عند 60:08 واختفت بيانات الاعتماد واللوحة. لا توجد حوادث أو أخطاء مسجلة. [الدليل المنقح](evidence/ZG-20261221-03/real-idle.json). هذه نتيجة بيئة تجريبية ومحاكاة هاتف، وتبقى المراجعة المالية والخارجية والجهاز الفعلي مفتوحة.

<a id="z6-20261221-07"></a>
### Z6-20261221-07 · اعتماد آلي مستضاف للتقارير

نجحت إعادة فحص ثمانية تقارير بالإنجليزية وثمانية بالعربية على النسخة المنشورة. رجعت طلبات تسجيل الدخول والقراءة والتصدير بحالة 200 ولم يظهر 503. نجح Excel وPDF لكل مسار، ولم يظهر تمرير أفقي أو أخطاء واجهة. طابقت مطابقة آلية القيم الرقمية الظاهرة ومعادلات المخزون، وسجلت 43 صف أستاذ وفرق تدفقات يساوي صفرًا. راجع [الدليل](evidence/Z6-20261221-07/README.md) و[البيانات المنقحة](evidence/Z6-20261221-07/acceptance.json).

هذه نتيجة تقنية مستضافة ولا تغلق توقيع المراجع المالي أو الطباعة على جهاز فعلي أو الاعتماد الخارجي.

<a id="phase-seven-start"></a>
### بدء المرحلة السابعة · جاهزية الإصدار والاعتماد الخارجي

أُغلقت المرحلة السادسة تقنيًا بعد Z6-07، ونُقلت الملاحظات البشرية والخارجية إلى [خطة المرحلة السابعة](PHASE_SEVEN_RELEASE_READINESS.md). لا تغيير في الكود أو قواعد Production عند فتح المرحلة.

<a id="z7-20261221-01"></a>
### Z7-20261221-01 · فحص جاهزية الإصدار

نجحت فحوص Swagger وOpenAPI وبصمة الواجهة على الديمو. بقي HTTPS للموقعين 74 و75 مفتوحًا لدى مزود الاستضافة. لم تُجرَ تغييرات بيانات أو اختبارات حساب محدود لغياب حساب مصرح به. [الدليل](evidence/Z7-20261221-01/README.md).

<a id="z7-20261221-02"></a>
### Z7-20261221-02 · الصلاحيات والعزل

نجحت 142 من 142 حالة محلية محددة للصلاحيات وعزل الفروع دون فشل أو تخطٍّ. لا تزال إعادة الاختبار بحساب محدود على الاستضافة مفتوحة. [الدليل](evidence/Z7-20261221-02/README.md).

<a id="phase-eight-start"></a>
### بدء المرحلة الثامنة · الاعتماد النهائي وقرار الإصدار

أُغلقت المرحلة السابعة تقنيًا مع إبقاء بوابات الاعتماد الخارجي كملاحظات. بدأت [المرحلة الثامنة](PHASE_EIGHT_FINAL_ACCEPTANCE.md) لجمع الأدلة النهائية وإصدار قرار Go أو No-Go.

<a id="z8-20261221-01"></a>
### Z8-20261221-01 · Final Acceptance Preflight

نجحت فحوص القراءة والبصمة للمواقع الخمسة مع حادث 503 متقطع على الموقع 10 تعافى في الإعادات. القرار No-Go مؤقتًا حتى الاعتمادات الخارجية ومتابعة 503. [الدليل](evidence/Z8-20261221-01/README.md).

<a id="z8-20261221-02"></a>
### Z8-20261221-02 · متابعة تعافي الاشتراكات

عاد الموقع 10 إلى 302 في خمس جولات متتالية بعد حادث 503 السابق. الحالة متعافية مع مراقبة، وليست إغلاقًا لبوابة دخول البوابة. [الدليل](evidence/Z8-20261221-02/README.md).

<a id="z8-20261221-03"></a>
### Z8-20261221-03 · متابعة 503 ودخول البوابة

أعاد الموقع 10 حالة 302 للجذر و200 لـSwagger في خمس جولات متتالية. نجح دخول بوابة الموقع 14 وتحميل لوحة التحكم وتحديث المؤشرات دون خطأ، من غير تعديل بيانات. [الدليل](evidence/Z8-20261221-03/README.md). يبقى 503 مصنفًا كحادث متعافٍ مع مراقبة، ولا تغلق هذه النتيجة بوابات الاعتماد الخارجي.

<a id="z8-20261221-04"></a>
### Z8-20261221-04 · مراجعة نواقص الاعتماد النهائي

أكدت ثلاث جولات أن TLS للموقعين 74 و75 لم يكتمل، مع بقاء 74 على تحويل HTTP و75 متاحًا عبر HTTP. أُغلقت المتابعة التقنية المتاحة لموقع 10 والبوابة في Z8-03. بقيت ست بوابات خارجية أو مالكية مفتوحة، وهي الاعتماد المالي والطباعة وSSL وBackup وRestore والحساب محدود الصلاحيات وقرار Go أو No-Go. [الدليل](evidence/Z8-20261221-04/README.md).

<a id="z8-20261221-05"></a>
### Z8-20261221-05 · إغلاق البوابات التقنية

نجحت ثلاث جولات قراءة للمواقع 10 و81 و14 و75، وثبت تحويل 74 عبر HTTP. أُغلقت عناصر المتابعة التقنية الممكنة من الديمو، وبقيت الاعتمادات المالية والطباعة وSSL وBackup وRestore والحساب المحدود وقرار المالك مفتوحة. [الدليل](evidence/Z8-20261221-05/README.md).

<a id="z8-close"></a>
### إغلاق المرحلة الثامنة · 22 ديسمبر 2026

أُغلقت دورة التدقيق استنادًا إلى Z8-01 حتى Z8-05. رُحلت ستة بنود إلى [سجل المتابعة](PHASE_EIGHT_FINAL_ACCEPTANCE.md#z8-close) مع المسؤول ودليل القبول لكل بند. صُححت صياغة [ملف الفجوات](evidence/Z8-20261221-04/phase-eight-gaps.json) دون تغيير نتائج الجولات. لم يُنفذ اختبار تشغيل جديد. القرار الحالي للإنتاج No-Go.
