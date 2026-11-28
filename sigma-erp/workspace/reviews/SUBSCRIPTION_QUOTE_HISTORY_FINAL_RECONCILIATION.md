# Quote Status History Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_QUOTE_HISTORY_CONTRACT_FREEZE.md |

| Concern | Verified outcome |
|---|---|
| Write ownership | QuoteRequestService stages QuoteStatusChanged with each allowed review transition and conversion. The event has the quote ID, old and new statuses, UTC time and the current platform identity when available. It shares the quote's SaveChanges and existing optimistic guard. Failed saves detach staged changes. A successful replay returns the previous link without adding an event. |
| Read ownership | The quote policy guards /api/portal/quotes/{id}/history. The endpoint validates quote existence, filters by entity, ID and action, and returns a no-store page. The typed columns are Date and time → OccurredAt, Previous status → From, New status → To, Changed by → Actor. Id owns row identity. Contact data, notes and amounts are excluded. |
| Angular scope | The history disclosure starts the GET on demand and reuses the portal pager, workspace table and feedback owners. It refreshes after a saved action and closes when the route changes to another quote. Quote detail reads and history requests cancel when their target changes. Existing statuses bind as named scalar values after the isolated test exposed an undefined enum object in its template path. |
| Guide and workflow | The bilingual /admin/guide explains where to find the history. Legacy MVC and service-authenticated generic audit reads retain their routes. No price, onboarding or quote eligibility rules changed. |
| Query and mapping | On-demand no-tracking read issues a quote existence check, filtered count and bounded 20-row projection. Sort is timestamp then ID, newest first. Existing audit storage is reused. No new migration, AutoMapper rule, history backfill, retention job or domain calculation. Verify SQL Server execution plans and index need against production-scale counts before sourcing a schema change. |

Speed's analysis guide and dated R0372 identify the quote workflow. The pinned Odoo Sales quotation documentation informed the separation between approval and invoicing. The Sigma subscription history and UI7/03 informed the sibling portal's inline read-only decision history. No screenshot was supplied. Phases 0–2, 4–6 apply. Phase 3 adds no editor or independent audit write workflow.

| Check | Result |
|---|---|
| Regression before source change | The protected route was absent, conversion appended no history, and the failing-audit fixture left no audit command to fail. |
| Backend scoped tests | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs filtered to QuoteHistoryAuditTests, QuoteWorkflowTests, QuoteRequestServiceTests and LegacyFinancialRoutesTests passed 11. TestServer verified authentication, roles, record isolation, UTC and redaction. SQLite forced audit failure and verified that the quote transition rolled back. |
| MVC build | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc succeeded with zero warnings and errors. |
| Angular build and tests | npm run build succeeded without warnings. npm test -- --watch=false scoped to quote history routes, quote service, operator entry and registration queue passed 16 tests. Covered on-demand loading, refresh after save and reset across quote routes. ESLint passed on changed sources. |
| Ingress and source | Two focused proxy tests passed. The backend and review artifacts were checked in their owning repositories. Portal files were reviewed directly because the sibling workspace has no Git root. All eight recipe packets passed drift. |

For acceptance on an authorized environment, sign in as a sales operator, review a test quote, open history and compare the before/after statuses and acting user. Check the Arabic RTL layout and confirm history cannot be opened with a finance-only account. Browser, linked services and live database timing remain pending. No subagents, full suites, browser execution, commits, pushes or deployment were used.

Suggested backend commit message: `Persist and expose quote status history atomically`.

Suggested portal message if placed under version control: `Show protected quote status history on demand`.

Suggested documentation commit message: `Record quote history contract and verification`.
