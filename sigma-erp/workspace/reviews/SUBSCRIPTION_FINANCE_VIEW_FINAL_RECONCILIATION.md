# Subscription Finance Viewer Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_FINANCE_VIEW_CONTRACT_FREEZE.md |

| Concern | Verified source outcome |
|---|---|
| Screen and scope | Tier M. The sibling Angular portal adds a read-only invoice list and routed detail, using the existing feature title, workspace table, pager, session interceptor and guard. The Workshop Job source supplied the list and routed detail pattern. The guide is bilingual at /admin/guide. |
| Grid and DTO | Invoice number → InvoiceNumber, Company → Company, Issue date → IssueDate, Due date → DueDate, Status → Status, Total → TotalAmount. Id is used for navigation. Search and page are in the URL and restored from details. A lapsed or invalid session uses the existing sign-in flow. |
| Authority | FinanceReader receives only platform-finance.read. Administrator includes that permission. Security still excludes tenant or ERP principals and rechecks grants on API calls. Both finance URLs require that policy, and ingress allows only GET. Existing MVC and service-authenticated finance entry points retain their paths and mapping. |
| Detail and financial values | SQL projects the invoice, lines, payments and each payment's refunds without transaction payloads, references or reasons. Stored decimals cross the wire as strings and the display applies no calculation or rounding. Calendar dates are preserved. Currency is unavailable in the invoice model and the screen states that. |
| Queries and feedback | Operational uncached reads. Filter before count and page, cap at 20 rows and order by decreasing ID. Detail queries are split to avoid multiplying invoice lines by payments. Existing invoice and foreign-key indexes are retained. Substring search may scan matching scope and split reads are not a transactional snapshot. Live SQL Server timings remain pending. Obsolete route reads are cancelled. Loading, alerts, retry, empty and missing states are provided. |
| Mapping and data | The existing InvoiceService owns both read surfaces after extraction from SubscriptionPlatformServices.cs. Portal reads use explicit typed projections. Legacy AutoMapper configuration is unchanged. Schema and financial data are untouched. No migration, calculator, accounting command or write operation applies. |

Discovery referenced Speed C0651 and the existing finance model and legacy billing freeze. The pinned Odoo payment and reconciliation references informed the read/settlement boundary. No screenshot was supplied. Phases 0, 1, 2, read-only 3, 5 and 6 apply. Phase 4, editor writes, and deployment are outside the finance viewer contract. No shared UI code was extracted.

| Check | Result |
|---|---|
| Backend focused verification | dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --filter for PortalFinanceTests, LegacyFinancialRoutesTests, PlatformPortalSessionTests and PortalAuthorizationTests. Built Security and SubscriptionAPI and passed all 16 tests. Finance reads used ASP.NET TestServer and SQLite in memory. The new endpoint test failed with 404 before implementation. |
| MVC | dotnet build SiGma.CustomerMVC/SiGma.CustomerMVC.csproj --artifacts-path ../.codex-build/portal-mvc. Zero warnings or errors. |
| Angular | npm run build succeeded without warnings. npm test -- --watch=false with finance.routes.spec.ts and platform-session.service.spec.ts passed 4 tests. The finance route test checked the rendered amount and return to the previous search and page. ESLint succeeded for changed portal files. |
| Ingress | node --test --test-name-pattern finance proxy.conf.spec.cjs passed. |
| Source | Checked scoped backend and documentation diff and reviewed the sibling portal files directly because it has no Git root. Eight generated recipe packets passed drift check during discovery. |

In an authorized environment, sign in with an approved FinanceReader account and verify that only the finance workspace and guide are offered. Search for a known invoice, inspect its lines, payments and refunds and return to the prior search. Verify that a SubscriptionManager account cannot open the same invoice. Browser/visual acceptance, SQL Server runtime and deployment remain pending. The work used no subagents, full suite, live database mutation, commit or push.

The full platform still depends on approved issuer and currency/tax policy, a price snapshot and billing cycle, authoritative settlement evidence, refund approval and accounting ownership. Plan limits remain advisory until enforcement contracts and their race-safe write boundaries are approved.

Suggested backend commit message: `Add guarded subscription finance reads`.

Suggested documentation commit message: `Record the subscription finance viewer contract and evidence`.

Suggested portal message if placed under version control: `Show subscription invoices and recorded payments for finance operators`.
