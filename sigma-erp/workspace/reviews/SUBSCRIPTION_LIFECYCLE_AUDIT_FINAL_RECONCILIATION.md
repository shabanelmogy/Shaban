# Subscription Lifecycle Audit Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Committed transitions on existing subscriptions and the platform audit guide |

The frozen subscription lifecycle already stores per-record history. The platform evolution plan and the existing company activation event establish the platform audit separately as an Administrator read of committed operation metadata. This slice makes suspension, restore, cancellation, free renewal and expiry discoverable there. Start-trial creates a new record and continues to use its existing subscription history. No new route, permission, billing change or schema migration is needed.

`SubscriptionLifecycleService` stages the audit row with the existing subscription, tenant status and history write in the same save and transaction. It stores the subscription and company IDs, action, UTC time, and old and new values from the same transition used by history. The portal actor is resolved from the existing authenticated portal identity helper. Automated and service-only changes carry no portal operator ID. Free-form reasons stay in the protected per-subscription history. Validation failures and stale requests create no event. The bilingual platform guide explains lookup by action and subscription ID.

| Check | Result |
|---|---|
| Scoped .NET build | `dotnet build SiGma.SubscriptionAPI/SiGma.SubscriptionAPI.csproj --artifacts-path ../.codex-build/portal-subscription --no-restore -v minimal` passed with zero warnings and errors. |
| Affected tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to SubscriptionLifecycleTests, PortalAuditTests, PortalAuthorizationTests and LegacySubscriptionServiceAccessTests passed 25 tests. Renewal and expiry had no platform events before the change. The tests cover all five actions, failed and stale commands, actor evidence from a mixed principal, scheduled expiry without an actor, and the scoped audit lookup. A SQLite trigger rejects the audit insert and verifies that subscription status, company status and history roll back. |
| Portal build and lint | `npm run build` and ESLint on both changed audit vocabulary files passed. The .NET file-scoped whitespace formatter reported existing initializer formatting outside the modified sections. |
| Source review | Inspected the touched C# files and both portal vocabulary files directly. The two C# files are currently untracked in the backend worktree, and the standalone portal has no Git root. |

IIS and SQL Server acceptance remains pending. In an approved environment, perform an administrative transition, find it using the subscription ID in the Administrator audit view, and confirm automated expiry produces a service event. No browser, deployment, live Sigma database, Git mutations or subagents were used.

Suggested backend commit message `Record committed subscription lifecycle actions in platform audit`.

Suggested portal message if placed under version control `Explain how to find subscription events in the audit log`.

Suggested documentation commit message `Record subscription lifecycle audit and transaction checks`.
