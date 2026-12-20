# Z5-20261220-08 · Demo data correction

The trial-only correction covered Overtime IDs 2, 3, 4, 5, 6, 7, 8, 9 and 10 plus Deduction IDs 1, 3 and 4. A serializable SQL transaction was guarded by a query proving there were no payroll runs in the correction window. CSV snapshots are kept outside the repository in the local AuditRollback folder.

The former overtime rows had contradictory totals, blank rates and zero amounts. Mixed rows were normalized to one clear normal or holiday rate and the total was recalculated. The zero-hour row was marked inactive. The three exhausted deductions were marked Completed. No journals, payroll runs or closed-period postings were changed.

Verify the after-state with checks.csv. Reverse using the local before snapshots only after checking for later changes.
