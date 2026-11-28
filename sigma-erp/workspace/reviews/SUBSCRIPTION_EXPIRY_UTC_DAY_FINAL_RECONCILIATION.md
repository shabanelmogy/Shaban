# Subscription Expiry UTC Day Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_LIFECYCLE_PORTAL_CONTRACT_FREEZE.md |

The frozen lifecycle contract uses the UTC calendar end day as an exclusive boundary. The expiry command already treated any time on that day as due. Its batch candidate query and sibling term aggregation formerly compared full timestamps with the start of that day. A term ending at 14:00 UTC today could be skipped by the worker and keep a company Active or Trial after its last live term was cancelled. The usage read already excludes ends earlier than the next UTC day.

`SubscriptionLifecycleService` now compares candidate and sibling term dates with the exclusive start of the next UTC day using a strict comparison. The transition recheck uses the same boundary. This preserves the effective date for trials, the 100-record batch and ordering, the existing serializable transaction and optimistic guards, and one history event per successful transition. Sibling term aggregation computes effective status without writing sibling rows. Routes, UI, grants, financial totals and database schema require no changes for this correction.

| Check | Result |
|---|---|
| Target build | `dotnet build SiGma.SubscriptionAPI/SiGma.SubscriptionAPI.csproj --artifacts-path ../.codex-build/portal-subscription --no-restore -v minimal` passed with zero warnings and errors. |
| Scoped tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to SubscriptionLifecycleTests, LiveTenantUsageTests, LegacySubscriptionServiceAccessTests and PortalOperationsOverviewTests passed 19 tests. The six new cases failed against the previous predicates. Relational SQLite cases cover Active, Suspended and Trial including null trial-end fallback, the next-day boundary and sweep replay. The aggregate cases check active and trial siblings without updating them. |
| Source and formatting | Reviewed the two touched C# files. Scoped `dotnet format whitespace --no-restore --verify-no-changes --include` reported existing multi-property initializer formatting in the same files outside the changed sections. Changed sections were checked separately for whitespace and conflict markers. |

No schema migration was needed. Runtime acceptance still needs the enabled worker on an approved SQL Server environment to check expiry of a same-day timed end and the resulting company status and history. No browser, hosted service, deployed scheduler or Sigma database was used for verification. No subagents were used.

Suggested backend commit message `Apply the UTC term end day consistently in subscription expiry`.

Suggested documentation commit message `Record subscription expiry boundary and regression results`.
