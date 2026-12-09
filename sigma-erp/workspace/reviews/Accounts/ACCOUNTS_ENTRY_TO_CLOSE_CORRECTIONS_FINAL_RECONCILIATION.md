# Accounts entry-to-close corrections reconciliation

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-06 |

The implementation follows the [owner-approved contract](ACCOUNTS_ENTRY_TO_CLOSE_CORRECTIONS_CONTRACT_FREEZE.md) and the source and development evidence in the [review](ACCOUNTS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md). The existing grid and editor shapes, API contracts, route permissions and AutoMapper profile continue to serve the Fiscal Year and Opening Balances screens. The closing journal uses the existing generated journal subtype and number sequence. The keyless branch-scope query reads existing tables. No schema migration is required.

| Review outcome | Reconciliation and acceptance |
|---|---|
| Close on an open or missing month | FiscalYearService checks the same set of months at preflight and inside the serializable final transition. Individual missing, deleted, foreign-year or foreign-tenant records cannot satisfy the month requirement. Closed year month reads display persisted records. |
| Fiscal-year boundary and filtered action | Add and edit validate the first and last day of whole months in the existing closeable year range. The editor uses the same rule and submits normalized local days. Grid columns remain Actions, Start Date, End Date and Status. The row contract remains Id, StartDate, EndDate, Status and CanClose. CanClose comes from the unfiltered company-wide oldest open fiscal year. |
| Closing journal | FiscalYearService groups eligible residual P&L balances by account, branch and cost center, balances each dimension to retained earnings, then stages the generated journal before the status update. JournalVoucherResolver applies number, currency, account, reference, amount and balance checks. Its annual staging path uses the verified fiscal year and preserves the dimensions. Both the branch ownership SQL projection and write scope recognise the generated journal. |
| Opening writes | All eight source collections still use versioned replacement. The shared period guard runs before inserting, editing or removing derived ledger rows, including the empty replacement. Batch re-dating checks source and destination dates before any re-dating. Tab state and bilingual error messages expose the accounting-period lock. The source write uses a business-validation response so the existing concurrency dialog continues to represent stale versions. |
| Daily and fiscal reports | Journal and the four dated income reports include the whole final day. Both YTD reports use a next-month boundary. Budget Variance limits actuals to exact dates and the selected year. Eight income variants and Budget Variance exclude the annual transfer. Trial Balance and Ledger include that journal. Balance Sheet retains its posted-plus-residual computation and Cash Flow its exclusion of closing journal movements. |
| Accrual readiness | Month Close merges invoice coverage logically over earned dates. The sorted coverage check accepts overlapping and contiguous periods and surfaces gaps. Existing run, eligibility and advance-billing rules remain in force. The prior banking-integrity edits were preserved. |
| Shared overrides and guide | Four redundant editor access checks were simplified while row-confirmation remains effective. Eight inherited GET list methods replace equivalent opening source controller overrides. The bilingual Accounts guide explains period locks, whole months, year-end transfer and the current settings order. |

The closing aggregation runs in SQL grouped by account and dimensions. Month eligibility uses one distinct-month count. The latest close decision and journal checks remain transactional. A source period check adds reads proportional to distinct dates for opening replacement or batch sync. Database timing and index changes are outside the measured evidence in this round.

## Development data

Ran read-only checks on the previously verified hosted development catalog `SQL5106 / db_a82a9c_sigmaoperations1`, subscription 1007. No live fiscal year has partial-month boundaries. The historical 23 open-month records inside closed years remain evidence of the previous workflow. Creating approval history or changing saved closure states is not justified by their current values.

The posted/unapproved January 2026 journal is linked to one live Tax Advance Invoice and three live allocation rows. It has no matching live approval run or decision. The current writer stages the invoice journal as a draft and the approval path requires source-specific authority and posting. The stored month record creation timestamp predates that journal and invoice, but it does not prove when the month status changed. The persisted journal and allocation state require an owner-directed correction with actual approval evidence. No development data was changed.

## Verification

Verify a completed year with nonzero revenue and expenses in the authenticated application. Compare dimension-level balance, reopened-month denial and the closing journal in Journal, Ledger, Trial Balance and the financial statements. The hosted catalog was queried read-only.

| Check | Outcome |
|---|---|
| Backend build and tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -p:OutputPath=bin/AccountsVerification/ --filter <Accounts test classes>` built the affected projects and passed 100 tests. The filter selects FiscalYearDateBoundaryTests, FiscalYearAdministratorAuthorizationTests, MonthCloseAdministratorTests including accrual coverage, MonthCloseEndpointAuthorizationTests, OpeningBalancePeriodLockTests, OpeningBalanceControllerInheritanceTests and AccountReportClosingBoundaryTests. The relational fixture persisted a numbered, balanced generated journal with its branch and cost-center dimensions and proved that a repeated close leaves only one such journal. |
| Angular application compilation | `node --max-old-space-size=6144 node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p tsconfig.app.json --noEmit` passed. |
| Angular focused tests | `ng test --ts-config=<temporary accounts config> --watch=false --browsers=ChromeHeadless` with FiscalYears and openingBalances spec paths passed all 74 tests. The temporary config restricts TypeScript discovery to these specs. The standard spec configuration also discovered other modules and failed on pre-existing fixture type errors. |
| Angular lint | ESLint on the 12 changed TypeScript and template files passed. |
| Scoped diffs | Whitespace checks passed for backend, frontend and documentation with the repository's existing CRLF line endings accounted for. New files were checked separately. All eight package drift checks passed. |

Root owned the shared contract, fiscal year, journal staging, branch ownership, guide, resource keys and integration. Three bounded agents owned opening balances, reporting and the accrual-gap correction respectively. These files were separate at delegation and the final review was integrated by root.

Suggested commit messages

- Backend `fix(accounts): enforce month closure and post annual earnings transfer`
- Frontend `fix(accounts): validate fiscal periods and explain opening locks`
- Documentation `docs(accounts): reconcile entry-to-close corrections`
