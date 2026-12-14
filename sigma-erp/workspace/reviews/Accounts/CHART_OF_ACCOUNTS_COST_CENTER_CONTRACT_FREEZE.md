# Chart of Accounts | Cost centers and detail selection

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

## Owner decisions, 2026-12-13

An editable posting account with transactions may enable Cost Center Required and choose a mandatory default, or change that default. Only previously unassigned journal lines receive the selected center. Keep assigned centers, amounts and posting state. Preserve the existing prohibition on removing a required default on used accounts. Improve both selection speed and visibility in the hierarchy.

| Concern | Reference and owner | Contract |
|---|---|---|
| Account edit | UI1 hierarchy workspace, UI9, UI16, Account details, ConfirmationDialogService | Keep fixed roots, grouping and write permissions. Confirm the account and selected center before filling history. Cancel keeps the draft. Ordinary edits never request a fill. |
| Update | BE8, BE14/15, AccountValidator, AccountService, JournalVoucherService | Use Account.Update and the existing PUT with explicit confirmation and original center on a historical change. Reject stale or unconfirmed changes. Serialize with account and journal writers. No migration. |
| Historical scope | AccountService.DetailAsync, JournalVoucherDetail, SiGmaDbContext | Include current subscription, exact account and nondeleted voucher and line with null center, including generated and posted lines. No child accounts, source documents or opening balance breakdown edits. Retain branch, currency and concurrency checks. Advance affected voucher versions. Abort the whole update on denial. |
| Inspection | UI1, UI22, Account tree and details | Preserve selection, edit guards and keyboard navigation. Never show the previous account as the new selection. Preserve current-session checks and company-wide usage flags. |

The Speed 2026-10-28 Accounts chapter, 01-chart-of-accounts.md and C0481 createOrEditModal identify the editor and save flow. They do not define historical reassignment. The explicit owner decisions and Sigma rules above resolve this change. No Odoo fallback needed.

## Verification and handoff

- The account tree now indexes nodes by key. Selecting the same account does not reload it. A new selection cancels its predecessor. The saved summary refreshes after a successful update. The read path changed from three detail queries plus separate lookup requests to one composed detail query and one HTTP request per selection. Account types and cost centers load only for editing or creating. Names use the saved type and its linked group and subgroup, with localized labels where available.
- The existing mapper still owns account fields. The service fills read-only names and usage flags. The update uses the previous default and an explicit fill flag. The existing transaction, branch checks, journal version and currency checks remain in force. Line changes are tracked in a single save. This loads affected lines and headers, so measure large-account performance before a bulk rollout. No schema, index, posting value, source record or deletion change.
- Angular component compilation passed. Scoped Karma tests passed 9/9 across the account list, details and access specifications. ESLint passed on all changed HTML and TypeScript files. The bilingual screen guide is in accounts-guide.ts.
- The scoped .NET build and six selected tests passed with an isolated output directory. The build excluded RequiredExecutionBranchMigrationTests.cs through a temporary target because its unrelated updateauth migration type is missing. The in-memory tests cover tenant scope, deleted rows, preservation, required defaults, stale confirmation, branch denial and saved label reads. They do not exercise SQL Server locks, SQL latency or generated row versions.
- On a matching UI and API build, check rapid account changes, saved center names, cancellation and the affected count for a posted voucher with a mix of filled and empty centers. Verify branch denial and the distribution in a historical report. Live verification and performance measurements remain pending. No live database updates, deployment, commits or server restarts.

Suggested commits

- Frontend — Show saved account details on selection and confirm missing cost center assignments
- Backend — Fill unassigned journal centers atomically and project chart account details
- Documentation — Record chart account center and selection contracts
