# Company Registration Activation Audit Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Committed company registration activation and existing audit guide |

The platform evolution plan calls for attributable events at the owning write boundary. The platform audit read contract keeps cross-company audit access with the existing Administrator grant. The quote history contract supplies the precedent for an authenticated platform actor, same-save consistency and replay behavior.

`TenantRegistrationService` adds one `TenantRegistrationActivated` audit entry when its existing lease consumes the registration and commits the company and subscription activation. It records the company and subscription IDs, prior and current company states, UTC time and the operator ID from the authenticated portal identity. The company ID is the record ID shown in the audit list. Quote and direct portal registration share this writer. The MVC service call has no attributed portal operator. Failed and incomplete attempts continue to use the saved registration status and diagnostic logs. Requests that return an already active registration never append another event.

The event uses the existing `SubscriptionAuditLog` table and transaction. The audit uses the same portal identity extraction as quote history. No request bodies, credentials or contact details enter the event. The bilingual guide in `/admin/guide` describes how an Administrator can find the event by action and the company ID from the registration tracker. Audit readers, grants, projections and database schema stay on their existing contracts.

| Check | Result |
|---|---|
| .NET build | `dotnet build SiGma.SubscriptionAPI/SiGma.SubscriptionAPI.csproj --artifacts-path ../.codex-build/portal-subscription --no-restore -v minimal` passed with zero warnings and errors. |
| Scoped tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to RegistrationPlanEligibilityTests, PortalAuditTests, QuoteHistoryAuditTests, PortalTenantRegistrationControllerTests and PortalAuthorizationTests passed 24 tests. The registration regression had no audit rows before implementation. The SQLite fixtures exercise a failed partial attempt, attribution to the operator who resumed it, a competing identity in the same principal, unattributed service completion and a replay without new events. |
| Angular and lint | `npm run build` passed and ESLint passed for both audit vocabulary files. The file-scoped .NET whitespace formatter reported existing formatting outside this change. The touched source and documentation were inspected, and `git diff --check` passed for the tracked registration writer. The standalone portal has no Git root. |

IIS and SQL Server acceptance remains pending for a real operator activation, audit search and replay. No live database, browser, migration, deployments or Git mutations were used. No subagents were used.

Suggested backend commit message `Audit committed company registration activations`.

Suggested portal message if placed under version control `Show how to find company activation events`.

Suggested documentation commit message `Record company activation audit reconciliation`.
