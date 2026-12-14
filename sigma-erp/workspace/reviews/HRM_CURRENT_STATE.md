| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

# HRM current state

The [authorized correction](HRM_CURRENT_FEATURE_REVIEW.md#authorized-correction--contract-and-implementation-order) follows the [entry-to-close review](HRM_CURRENT_FEATURE_REVIEW.md#stored-data-and-implementation-coverage).

**Calculation and accounting.** General and Leave Salary payroll allocate each item across its effective intervals. Valid part-month calculation can be saved. Dated absence and unpaid leave use the gross effective on the day. The new snapshot records covered salary segments and final components. Overtime rates alone do not create expense. Work amounts use the normal and holiday account slots. Final settlement posts its prorated salary and reviewed leave salary, ticket and gratuity through the corresponding expense slots. Its separately frozen mid-period salary-change guard still applies.

**Reports and slips.** New payroll snapshots write the root Overtime array required by the report contract. A valid empty array displays zero hours. Slip status is based on the employee line's active allocations, including partial payments and voids. The payroll report waits for a successful lookup retry. Settlement uses the shared payroll request methods, and the three attendance list wrappers were simplified. The in-app HRM guide was updated in both languages.

**Experimental data.** The approved October 2026 payroll still requires a corrected new revision and fresh approval before it can pay. Its 12 preserved lines lack required accounting components. The one-line November leave-salary snapshot has the same issue and is unapproved. Six incomplete leave requests and eight daily overtime rows require source reconciliation. The October–December periods were open when inspected. No write, approval, payment, void, close or migration ran against subscription 1007 in this implementation.

**Acceptance.** Verify first payment journals by item, partial payment and void in the running deployment, then confirm the period close boundary. Finance owns decisions on zero-net accrual and any payroll-specific close prerequisite.

**Frozen contracts.** [Calculation](HRM_PAYROLL_CALCULATION_CONTRACT_FREEZE.md), [disbursement](HRM_PAYROLL_DISBURSEMENT_CONTRACT_FREEZE.md), [leave salary](LEAVE_SALARY_PAYROLL_PROCESS_FRONTEND_BACKEND_CONTRACT_FREEZE.md), [settlement and slips](PAYROLL_FINAL_SETTLEMENT_PAY_SLIPS_CONTRACT_FREEZE.md), [business cycle](HRM_BUSINESS_CYCLE_CONTRACT.md).

Earlier draft evidence by topic — [business logic](HRM_BUSINESS_LOGIC_FULL_STACK_REVIEW.md),
[frontend](HRM_FRONTEND_COMPREHENSIVE_FEATURE_REVIEW.md) and
[overrides](HRM_OVERRIDE_AND_FORWARDER_REVIEW.md). Check the current review
and frozen decisions above before carrying a finding forward.
