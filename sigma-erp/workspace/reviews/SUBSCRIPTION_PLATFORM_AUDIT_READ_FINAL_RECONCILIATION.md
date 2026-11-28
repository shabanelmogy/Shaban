# Platform Audit Log Read Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PLATFORM_AUDIT_READ_CONTRACT_FREEZE.md |

| Concern | Result |
|---|---|
| Access and integration | Security grants `platform-audit.read` through its existing Administrator assignment. The API policy, Angular route guard, home and navigation, guide and GET-only proxy route consume the grant. A finance or other restricted role cannot read the list. No new assignable role or interactive write. |
| Grid contract | Event time (`PerformedAt`), action (`Action`), record type (`EntityName`), record ID (`EntityId`) and operator ID (`PerformedByUserId`) match `PortalAuditRow`. The internal row ID is only used to track rows. The response has no before/after values, notes or tenant/subscription references. IDs are presented as persisted, with missing values labelled. |
| Filters and paging | `search` matches stored action and entity type. `recordId` accepts a positive 32-bit integer, including normalized Arabic digits at the portal. `page` is bounded and defaults to one. The API accepts these keys at most once and rejects other keys. Filters apply before count, UTC time/ID ordering and the 20-row page. |
| UI conformance | The sibling portal's list pattern adopts the title-in-panel, typed search/reset and separate row scroll area from UI1, UI3–6 and the Workshop Job list reference. It uses the portal's existing feature title, pager, response wrapper, workspace styles and numeric normalization. Loading, retry and empty feedback share one result area. The audit section at `/admin/guide` links to the workspace in both languages. |
| Backend ownership | The extracted SubscriptionAuditService preserves its existing internal writer and generic protected reader. The new portal method is a no-tracking projection from the audit table with the existing soft-delete scope. Quote status history and subscription history retain their existing record-specific routes. There is no data backfill, migration, mapping or domain calculation change. |
| Performance | One filtered count and one bounded projection per read, without joins, response caching or per-row queries. Create, edit and delete do not apply. SQL Server collation, execution plan and timing on representative audit volume remain pending. No index is proposed from fixture data. |

Discovery, freeze, grid implementation, route integration and reconciliation apply. Editor, mutation, export and ledger phases are out of scope. No screenshot was supplied. Speed's audit list and the pinned Odoo record-history notes inform presentation. Sigma's persisted fields and existing Administrator scope govern server behavior.

| Check | Result |
|---|---|
| Backend build and tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to PortalAuditTests, PlatformPortalSessionTests, PortalAuthorizationTests, QuoteHistoryAuditTests, LegacyFinancialRoutesTests and PortalFinanceTests built Security, SubscriptionAPI, CustomerMVC and the test project. All 19 selected tests passed. The audit HTTP test uses SQLite and a stub Identity validator. The Security session test verifies the actual grant resolution. |
| Portal build and tests | `npm run build` succeeded. `npm test -- --watch=false` restricted to the operator-entry, platform-session, finance-routes and quote-history-routes specs passed all 14 selected tests. This covers navigation, denied links, retry, localized record-ID input and a saved search. Angular RouterTestingHarness provides DOM tests. |
| Lint and proxy | Changed-file ESLint passed. `node --test proxy.conf.spec.cjs` passed all 14 proxy checks. The browser proxy routes only the exact audit GET and continues blocking legacy audit access. |
| Source | The scoped backend and documentation diffs and the standalone portal files were reviewed. All eight generated packets passed their read-only drift check. No agents were used. |

Owner acceptance remains pending for browser appearance, Arabic/English and keyboard behavior against a live approved environment, the configured ingress, and SQL Server. Compare a known quote transition with the recorded time and actor in the viewer, then sign in as a finance reader and verify both the menu and direct link. No full test suites, live database writes, browser execution, deployment, commits or pushes were used.

Suggested backend commit message: `Expose scoped platform audit metadata to administrators`.

Suggested portal message if placed under version control: `Add the administrator audit log workspace`.

Suggested documentation commit message: `Record the platform audit read contract and verification`.
