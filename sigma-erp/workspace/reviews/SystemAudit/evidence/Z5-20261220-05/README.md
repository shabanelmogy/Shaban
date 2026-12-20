# Z5-20261220-05 · Leave, deductions and payroll reconciliation

20 December 2026. Trial subscription 1007 only. [Change register](../../DATA_CORRECTION_REGISTER.md#z5-05) and [results](../../PHASE_FIVE_HRM_AUDIT_RESULTS.md#z5-05). Private recovery material, employee data, raw reports and browser sessions stay outside this archive.

## SQL and service checks

1. Run the [earlier source inventory](../Z5-20261220-04/demo-read.sql) and [current checks](recheck.sql) separately on the verified trial target. The payable reconciliation is specific to run 4 and account 168. [Aggregate observations](checks.csv) keep unavailable comparisons blank. The July amount excludes missing values in the baseline. Zero rates still need review.
2. The existing leave-salary draft was read and previewed before saving via PayrollRuns with the expected calculation version. A second calculation showed a saved revision. Only the draft pointer, new revision, line and recalculation log differed from the protected baseline. A separate transaction tested the inverse and rolled back. No approval or disbursement was requested.
3. Direct corrections used a serializable transaction with checks for tenant, active staff, branch, open months, holidays, other requests, rates and affected counts. Rehearsal applied the patch and its inverse, compared the previous values except generated row versions and rolled back. The actual pass required the original snapshot and unchanged script. Fresh connections verified the saved snapshot, tested the inverse with rollback and verified again. Keep the HR and payroll recovery sets together. Reverse HR before the draft if ever needed. Later changes require a new review. Rehearsal may consume identity values.

## Test reproduction

Use the backend test project with SIGMA_OPERATIONS_SQL_TEST=1 and SIGMA_PAYROLL_SQL_TEST=1 for the test process. Run the following filter after rebuilding the test assembly.

```text
FullyQualifiedName~LeaveDeductionPayrollSqlTests|FullyQualifiedName~PayrollDisbursementSqlTests|FullyQualifiedName~LeaveDeductionHistoricalBranchTests|FullyQualifiedName~PayrollOperationBoundaryTests
```

[23 passed](tests.csv), none skipped. Duration 95 seconds. The build had 30 warnings and no errors. Two tests use isolated SQL Express tempdb tables. The leave fixture supplies a test decision authorizer limited to Leave and ManageApproval, two contexts, a synthetic salary and an enabled attendance deduction setting. The hosted setting remains disabled. The provider fixture now reads the computed attendance columns from the EF mapping. A missing computed date and missing request authorization service initially blocked this test. The other tests include in-memory checks. This selection overlaps earlier runs.

## Browser and accounting

Headless Chrome 159, English, Windows, 1366×768 and 390×844. Local Angular build from [round 04](../Z5-20261220-04/README.md) served over a route override with the real trial APIs. No new deployment. The test role had complete access. Login used site 81 over HTTPS. Sites 74 and 75 used the authorized HTTP trial configuration.

Use [these ranges](exports.csv) and the daily Overtime tab. Open Leave detail from the mobile row menu. Check the dashboard as of 31 January 2027. Compare each Excel worksheet cell by cell across widths. Exactly 17 distinct pairs passed. The restored leave-salary slip has a new revision number. [Reprinted the slips](print.csv) in Arabic and English after the revision change. All four two-page reports contained the 37 current IDs. Each individual slip included seven amounts and its net pay. The six A4 page pairs matched at 90 dpi after rendering with pdftoppm, despite the narrow print viewport reporting 37 constrained table cells. The print rerun includes its own Excel controls and repeats the English PaySlips pair.

For the November run, use December posting dates. Match the 24 account lines from the Ledger response by journal detail ID and amount against the twelve Staff Statement responses, then compare the exported voucher numbers and debit/credit pairs as multisets. Only 24 dated rows count in Ledger, excluding five summary rows. The first pass inspected seven staff workbooks. Waiting for the dropdown options to render resolved the remaining five. The repeated Ledger pair is counted once. No physical device, printer, production, live bank or independent finance review was involved.
