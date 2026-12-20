| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

# HRM current state

The [authorized correction](HRM_CURRENT_FEATURE_REVIEW.md#authorized-correction--contract-and-implementation-order) follows the [entry-to-close review](HRM_CURRENT_FEATURE_REVIEW.md#stored-data-and-implementation-coverage).

**Calculation and accounting.** General and Leave Salary payroll allocate each item across its effective intervals. Valid part-month calculation can be saved. Dated absence and unpaid leave use the gross effective on the day. The new snapshot records covered salary segments and final components. Overtime rates alone do not create expense. Work amounts use the normal and holiday account slots. Final settlement posts its prorated salary and reviewed leave salary, ticket and gratuity through the corresponding expense slots. Its separately frozen mid-period salary-change guard still applies.

**Final settlement.** The [20 December local checks](SystemAudit/PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06) cover a backdated exit when the current revision of a later monthly or leave salary includes the employee. Recalculation detects the conflict and the stale save fails. Voiding a payment reopens the amount due while the remaining accrual keeps the payroll revision locked. The settlement editor retains this lock when returning from history. The trial database had no saved settlements. Verify the deployed workflow separately.

**Reports and slips.** New payroll snapshots write the root Overtime array required by the report contract. A valid empty array displays zero hours. Slip status is based on the employee line's active allocations, including partial payments and voids. The payroll report waits for a successful lookup retry. Settlement uses the shared payroll request methods, and the three attendance list wrappers were simplified. The in-app HRM guide was updated in both languages.

**Experimental data.** [Trial read on 20 December 2026](SystemAudit/PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-04) supersedes the earlier October snapshot. October revision 2 has components and awaits approval. November monthly payroll is paid with 13 balanced journals. December is approved and unpaid. [Trial corrections](SystemAudit/DATA_CORRECTION_REGISTER.md#z5-05) saved leave salary revision 2 with components and unchanged net pay of 2,600. It remains unapproved and unpaid. All seven leave requests now have dates. Z5-08 corrected the old July and December 2025 overtime rows and marked the three exhausted demo deductions completed. No payroll run or journal was linked to the correction window. Subsequent hosted verification remains open. [Staff statements and the ledger](SystemAudit/PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05) reconciled for all twelve employees in the paid run.

**Printing.** The local PaySlips build uses shared footer actions on narrow screens and releases grid scrolling during report print. Arabic and English A4 output matched all 37 exported slips on both tested widths. Served release and physical checks remain open.

**Acceptance.** Verify first payment journals by item, partial payment and void in the running deployment, then confirm the period close boundary. Finance owns decisions on zero-net accrual and any payroll-specific close prerequisite.

**Frozen contracts.** [Calculation](HRM_PAYROLL_CALCULATION_CONTRACT_FREEZE.md), [disbursement](HRM_PAYROLL_DISBURSEMENT_CONTRACT_FREEZE.md), [leave salary](LEAVE_SALARY_PAYROLL_PROCESS_FRONTEND_BACKEND_CONTRACT_FREEZE.md), [settlement and slips](PAYROLL_FINAL_SETTLEMENT_PAY_SLIPS_CONTRACT_FREEZE.md), [business cycle](HRM_BUSINESS_CYCLE_CONTRACT.md).

Earlier draft evidence by topic — [business logic](HRM_BUSINESS_LOGIC_FULL_STACK_REVIEW.md),
[frontend](HRM_FRONTEND_COMPREHENSIVE_FEATURE_REVIEW.md) and
[overrides](HRM_OVERRIDE_AND_FORWARDER_REVIEW.md). Check the current review
and frozen decisions above before carrying a finding forward.
