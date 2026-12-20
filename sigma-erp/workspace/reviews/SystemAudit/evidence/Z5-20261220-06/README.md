| Field | Value |
|---|---|
| Status | Draft |
| Owner verification pending | yes |

# Z5-20261220-06 · Final settlement and payroll cutoffs

20 December 2026, Windows. [Results](../../PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-06) · [defects](../../DEFECT_REGISTER.md#z5-06) · [trial data](../../DATA_CORRECTION_REGISTER.md#z5-06). Local work based on backend `0c6df91f` and frontend `57108fec`. No deployment or payroll writes on the trial system. Company policy values used here are synthetic.

## Service checks

Rebuild SiGma.Business and SiGma.BranchAccess.Tests. Verify the test directory contains the current business assembly. Enable `SIGMA_OPERATIONS_SQL_TEST=1` and `SIGMA_PAYROLL_SQL_TEST=1` in the test process with isolated SQL Express tempdb tables. Use this VSTest filter.

```text
FullyQualifiedName~LeaveDeductionPayrollSqlTests|FullyQualifiedName~PayrollDisbursementSqlTests|FullyQualifiedName~LeaveDeductionHistoricalBranchTests|FullyQualifiedName~PayrollOperationBoundaryTests
```

[26 passed](tests.csv) in 81 seconds, none skipped. Five used SQL Express. The selection overlaps round 05. The local business build reported one existing CS0114 warning in BillService and the test build reported 30 warnings. Neither build had errors. The payroll approval fixture authorizes only PayrollRuns / ManageApproval. It cannot establish deployed access rights.

- Reproduce a November exit preview followed by a December salary save. The old preview must fail on save. Check the refreshed conflict and repeat with a current leave salary. Exclude superseded, deleted and other-company lines.
- Follow revisions through approval, the first payment and its cancellation. [Expected amounts and observations](checks.csv) include zero additional benefits on the first draft, four expenses on the second, rejection in closed periods and the remaining liability. Compare both journals before cancellation and the retained accrual afterwards. Confirm the locked revision cannot be overwritten.
- Two backend regression cases failed before the fix. Run the Payroll Angular specs in Chrome Headless with `ng test --watch=false --browsers=ChromeHeadless --progress=false --include="src/app/modules/HRM/Payroll/**/*.spec.ts"`. One failed before the editor fix. All ten passed afterwards. ESLint passed on the editor, spec and HRM guide. The production,hosted-development build completed in 177.595 seconds with seven size warnings.

## Browser and data boundaries

[Aggregate SQL](hosted-read.sql) on trial company 1007 found no settlement roots. No employee was marked as leaving. The authenticated browser used the local Angular build on the site 75 origin, trial login via HTTPS on 81 and the authorized trial HTTP API on 74. Payroll traffic was restricted to GET and the calculation POST. Keep session data, individual records and workbooks outside the repository.

[Eight observations](browser.csv) in Chrome Headless 159 cover English and Arabic RTL at 1366×768 and 390×844. Blank cells indicate checks outside the row's scope. Each language used a single calculation followed by resizing.

1. In FinalSettlementProcess select an eligible demo employee. Enter 15/01/2027 with separators and a 30-day basis. Use two leave days, one ticket per year at 300 and 100 percent, and ten gratuity days. Confirm the hosted response has no row issues, the sum of four components equals the net, the divisor is 30 and export is unavailable for the unsaved preview. An earlier automated entry without date separators stopped at the day and submitted nothing.
2. Use the preview to simulate a saved, approved current revision with an accrual and no active payment. Intercept only the synthetic run and revision-list reads. Open the direct edit link. Confirm seven disabled detail inputs, disabled calculation and save buttons, and an available Excel export. Compare all cells across widths within each language and check the net and final payable columns against the preview. Each pair also matched byte for byte. No page overflow was observed. These simulated responses do not verify the deployed save or void path.
3. A background realtime negotiation failed during the English pass. The Arabic rerun received HTTP 200 and WebSocket frames. Leaving the dashboard cancelled its snapshot request. Neither event blocked the settlement checks. Track recurrence separately.

## Remaining verification

Retest the deployed changes with a restricted account, actual payment and cancellation, physical devices and printer. Finance and external acceptance remain open. Review the [earlier data exceptions](../../DATA_CORRECTION_REGISTER.md#z5-05) separately.

Suggested commits for review only

- Backend · Guard backdated settlements and lock accrued payroll after payment cancellation
- Frontend · Keep posted settlements read-only when navigating revisions
- Documentation · Record final settlement checks and distinguish trial previews from simulated revisions
