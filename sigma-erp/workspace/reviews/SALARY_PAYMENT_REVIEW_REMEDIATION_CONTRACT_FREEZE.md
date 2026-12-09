# Salary Payment review remediation

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Salary Payment entry, HRM payout dialog, and generated Payment reads |

The owner authorized implementation of the [review findings](SALARY_PAYMENT_SCREEN_FEATURE_REVIEW.md).
The source workflow and disbursement accounting contracts remain the write authority.

- Payment Create shows the Salary Payment choice and existing Processed Payrolls handoff. It hides draft date, branch, documents and save controls for this choice. A change from another type retains the existing discard workflow.
- The payout dialog filters the existing method options by branch and invalidates incompatible selections. Shared modal feedback owns operational reads. Show authoritative run/paid/outstanding totals and exact preview of the submitted total and amount in words using the base currency. PayrollRuns.Get gates an inline saved-run preview and verifies the returned run and revision against payout context before displaying it.
- The normal Payment list and detail may display a read-only payroll status and type derived from the payroll relationship and journal. This is a page-bounded enrichment with a protected journal reference, not a persisted Purpose, ordinary approval state, or new filter. Ordinary writes remain unavailable.
- Attachment and Save and Print depend on a decision about batch versus individual-voucher output and which source owns attachments. The separate Net Salary heading requires a confirmed definition. Neither changes the approved payout request or ledger lifecycle in this slice.

The routed payment editor uses UI08. The HRM payout retains the UI09 shared editor dialog, UI14 rows and totals, UI19 exact preview, UI22 local read feedback, UI26 grant checks and UI28 stale-read protection. No schema change is required.
