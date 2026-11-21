# Debitor Reconciliation Report — implementation plan

| Status | Frozen |
| --- | --- |
| Owner verification pending | yes |

## Current state and impact

| Area | Current source | Decision and dependency |
| --- | --- | --- |
| Navigation | The report's sidebar item links to `/Account`. No matching route or API exists. | Replace only this link and add a lazy Reports route. No accounting-screen changes. |
| Accounting | `CustomerService.GetCustomerStatementAsync` resolves receivable accounts from current customer-group links and reads posted journal details. The opening-balance workflow also creates journal details. | Keep the ledger owners. Add a read-only aggregate over the same receivables source. Do not join allocations or copy balances from source documents. |
| Access | Sigma classifies ledger-based customer statements and balances as effect reads, and report outputs as separately assignable operations. | Extend existing permission and branch registries for the report. No role grants or changes to existing resources. |
| UI and output | Screen 07 and backend pattern 5 fit the screenshot. Statement of Account and Trial Balance provide the canonical shared report owners. | Reuse the date picker, report page/actions, typed tables and output lifecycle. Add a bilingual guide topic to Reports. |

## Options and decisions

The Speed client confirms an inclusive calendar range, Search and full Excel output. The screenshot confirms that the view contains opening and closing balances, movement sections, totals and Print. The Speed server formula and populated group names remain unavailable. The pinned Odoo customer invoices documentation confirms the partner-ledger concept without defining this report's groups. Use the posted Sigma customer receivable ledger and group in-period entries by their recorded voucher type. Reusing an ageing or allocation query would omit movements and produce a different reconciliation. Avoid a new ledger store or calculation in the browser.

## Ordered implementation and verification

1. Freeze the date, query, authorization, display and output contracts in `DEBITOR_RECONCILIATION_FULL_STACK_CONTRACT_FREEZE.md`.
2. Exercise ledger cutoffs, effective movements, account and tenant exclusions, zero-activity output and output grants with the report test class. Implement the read-only endpoint and backend aggregate.
3. Connect the Reports route, sidebar, route access and bilingual guide. Render server-owned amounts in shared report tables and use the applied period for both output actions.
4. Compile affected Angular and .NET projects, run affected specs and changed-file lint, and reconcile scoped diffs. Leave seeded SQL Server, browser print/Excel and visual acceptance pending.

No migration, compatibility path or backfill is required. Rollback is removal of the added read path and restoration of the previous navigation entry. Ledger data and posting workflows are independent of this report.
