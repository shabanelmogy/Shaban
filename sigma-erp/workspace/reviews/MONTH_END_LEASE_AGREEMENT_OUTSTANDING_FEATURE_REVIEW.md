# Month End Lease Agreement Outstanding Report

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-21 |
| Scope | Read-only Report 07 and backend Pattern 5, authorization, route, outputs and bilingual guide |

## Evidence and decisions

The owner requested review and correction from c.PNG, then delegated the choice of supported financial meanings on 2026-11-21. The sidebar pointed to the Lease Agreement list. There was no dedicated Sigma report route or API. The sidebar file and other integration files already contained unrelated working-tree changes.

| Evidence | Accepted coverage |
|---|---|
| Speed Analysis Guide 2026-10-27 §§6, 11, 12, 16 and S225 | Lease invoicing, allocation and toll concepts. No report-specific formula. |
| Speed 2026-10-28 Reports screen 64, R0530, C1020 and service proxy 852 | The current month is the default and Search uses its last calendar day. The captured client invokes a single report endpoint and exports the resulting table. Its server implementation was unavailable. |
| c.PNG | As of Date, Search, Print, Export to Excel; Code, Name, Email, Agreement No, Beginning, Lease and Salik. The empty capture gives no row-definition, finance, permission or totals evidence. |
| Pinned Odoo 19.0 2026-11-02, accounting Payments | Linked payments settle invoice debt. Unlinked customer credit is distinct. No lease-specific Salik mapping or column formula. |

## Report contract

The read-only route is `/Reports/MonthEndLeaseAgreementOutstanding`. One required calendar month is transported as `yyyy-MM`, initially the local current month. Search is explicit. The API normalizes the date window to the first day and the exclusive first day of the following month. December 9999 is outside the supported range. Print and Excel use the applied month and the complete result. The report has no lookups and uses the shared report request state and branch/session lifecycle. No CRUD, footer totals or schema changes are required.

| Column and Angular property | API row property | Frozen source |
|---|---|---|
| Code · customerCode | CustomerCode | Current visible customer number |
| Name · customerName | CustomerName | Current visible customer display name |
| Email · email | Email | Current visible customer email, nullable |
| Agreement No · agreementNo | AgreementNo | Individual lease agreement matched by agreement number and customer |
| Beginning · beginning | Beginning | Unpaid balance immediately before month start on earlier eligible lease invoices |
| Lease · lease | Lease | Unpaid balance at month end on eligible invoices issued during the month |
| Salik · salik | Salik | Null. The saved Salik event has a RentalAgreement FK. Lease additional charges support generic toll types without Salik authority or a confirmed receivable allocation. Preserve the column and explain the blank value. |

Reviewer decision under Master2 and the owner's instruction: use the existing posted lease invoice receivable and effective settlement evidence. Use currently live approved, posted, non-void invoices and their same-currency settlements. A settlement is in scope once its recorded allocation date and both journal dates are strictly before the relevant boundary. This is a dated view of current ledger records. Reports cannot reconstruct allocations that were later removed, and live approval/void eligibility is evaluated at read time. Include one row per agreement/customer only when an eligible invoice still has a balance at month end. The columns are not additive to closing debt. Contract rate estimates, unallocated credits, opening-balance imports and generic toll charges cannot stand in for the supported invoice balances. Money is returned as exact base-currency decimal text.

The API follows the existing protected whole-document report pattern. `MonthEndLeaseOutstandingReports.Read` allows Search; Print and Export each also require their named operation. Queries use `QueryReport<T>()` and the current customer's read-branch scope. The existing settlement evidence guard rejects a balance when a linked effective allocation is hidden by branch filters. No changes to other routes or grants are required.

| Owner | Source reference | Adoption |
|---|---|---|
| UI17, UI20, UI21, UI22, UI26, UI28 | Statement Of Account, report shell, shared report state and print session | Month picker, shared title/filter/actions/grid, inline feedback, complete print and export, current-access gating. |
| BE9, BE17 | AgreementOutstandingInvoiceReportService and WhereLedgerEffective | Reuse the posted invoice, current currency and allocation owners. The dated report has a separate projection and leaves the sibling report's current-balance behavior intact. |

SQL timing and query plans require representative data. The read has no per-agreement lookups or writes. Browser acceptance remains with the owner.

## Source reconciliation

- The original menu entry now resolves to the lazy report route, under the same title. The API exposes Read, Print and Export on the new report resource and uses the same request and date contract for all outputs.
- The row projection uses a bounded set of ledger queries and in-memory grouping over the matching invoices and allocations. There are no per-row requests, persistent report state, or schema changes. The row count is the complete response length.
- The Reports guide includes a bilingual topic covering the month picker, the two calculated columns, Salik availability, branch scope, and output permissions.
- The test fixture covers a leap-year month, invoices before and at the cutoff, an allocation during the month on an older invoice, a backdated allocation with a future matching journal, a rental invoice outside scope, malformed months and the maximum supported year. The Angular menu fixture covers read and output-only grants.
- For owner acceptance, search a month with known lease invoice and settlement entries, reconcile the opening and current-month values, and verify complete print and Excel output under their respective grants. Check the separate Salik source when lease toll billing becomes available.

### Executed checks

- The application projects through `SiGma.ServerAPI` built with the .NET test command using a separate artifacts directory. The normal shared test compilation hit missing types in the concurrent Debitor Reconciliation and Expense Report By Account test files. The retry used the compiled application outputs and a temporary MSBuild target excluding those unrelated specs. All 26 tests selected by `dotnet test --filter FullyQualifiedName~AgreementOutstandingInvoiceReportTests` passed.
- Angular ahead-of-time compilation passed for the new report component and template using `ngc -p angular-scope.json`. The application bundle was paused under host memory pressure. The focused unit-test bundle built using `ng test --watch=false --browsers=ChromeHeadless --include=src/app/layout/components/sidebar/sidebar-menu/menu-catalog-access.spec.ts` with a temporary scoped TypeScript config. All 3 menu specs passed.
- ESLint passed on the changed Angular files and the report template. The scoped Git diffs passed the whitespace check with Windows end-of-line configured.
- The in-app session, representative SQL Server data and query timing remain pending owner verification.

### Suggested commit messages

- Frontend `feat(reports): add the month-end lease outstanding screen`
- Backend `feat(reports): calculate month-end lease invoice balances`
- Documentation `docs(reports): record month-end lease outstanding rules`
