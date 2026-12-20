# Z5-20261220-07 · Connected monthly payroll cycle

All data and journal writes used an isolated SQL Express tempdb fixture. No trial-host payroll write was made. The fixture used one synthetic staff member, one absence, two overtime records, and one three-installment loan. The calculation produced gross 3000, normal overtime 40, holiday overtime 50, deductions 160, and net 2930. The service test saved, approved, created the accrual and payment journals, and reconciled the pay slip.

The browser used the local Angular build from exit7, real trial APIs for read-only shell data, and a file bridge to the same isolated SQL fixture for PayrollRuns. It completed month selection, calculate, save, approval, payment and journal inspection. The shared payment dialog received a definite height and its fields were visible. The month field displayed 11/2026 after the date-picker fix.

The browser run was authenticated with the trial account and wrote only to the temporary fixture through the bridge. This is a test harness, not a hosted deployment. See browser.csv, checks.csv, and the phase report.
