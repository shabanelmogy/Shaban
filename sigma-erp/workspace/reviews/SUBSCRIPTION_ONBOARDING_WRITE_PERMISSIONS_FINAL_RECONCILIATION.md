# Onboarding Write Permissions Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_CUSTOMER_PORTAL_OPERATOR_CONTRACT_FREEZE.md and SUBSCRIPTION_PLATFORM_ROLE_CONTRACT_FREEZE.md |

The portal's create and resume policies were distinct, but both actions called the same writer, which could create a new record or pick up an existing one. The shared writer now receives the operation's allowed scope. The decision follows Master4 authorization and BE8 conditional write checks.

| Portal operation | Rule |
|---|---|
| Create with only the create grant | Reserve a new request. An encountered request with the same reference returns 403 before the lease or remote provisioning calls. If a competing insert succeeds first and the loser reloads its row after a uniqueness error, the same check applies. |
| Create with both grants | Preserve the current same-reference replay and fingerprint checks. |
| Resume | Require the route and payload IDs to match. A missing saved request returns 404. An active direct request returns its saved result without repeating provisioning. The existing fingerprint, plan and lease checks govern incomplete requests. |
| Quote and MVC service paths | Quote onboarding retains its existing combined policies and reference validation. The service-authenticated MVC path retains its create-or-resume behavior. |

Existing endpoint paths and JSON types stay in use. There is no new schema or configuration. The completed resume returns the registration write result. Plan display names remain available through the existing status read. The UI already uses the status read after a successful resume. The controller's preliminary read is replaced by the service's write-path lookup. No live query timing or concurrent SQL Server run was performed.

| Check | Result |
|---|---|
| Build | `dotnet build SiGma.SubscriptionAPI/SiGma.SubscriptionAPI.csproj --artifacts-path ../.codex-build/portal-subscription --no-restore -v minimal` passed with zero warnings and errors. |
| Tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to RegistrationPlanEligibilityTests, PortalTenantRegistrationControllerTests, PortalOnboardingQueueTests, PortalAuthorizationTests, QuoteWorkflowTests and MvcRegistrationTimeoutTests passed 29 tests. The regression previously completed a saved registration through the create action. The SQLite fixture checks missing resume, create with a partial outcome, refusal of a create-only repeat before a second Identity call, authorized resume and active replay. |
| Source and formatting | Reviewed the scoped backend diff and the untracked controller and test files. `git diff --check` passed on the tracked files. File-scoped `dotnet format whitespace --verify-no-changes` reported existing initializer formatting outside the changed sections. |

Approved IIS, Security and SQL Server acceptance is pending, including same-reference concurrent submission on SQL Server. The checks ran without a Sigma database, browser or deployed services. No Git mutations, deployment or subagents were used.

Suggested backend commit message `Enforce separate create and resume scope in the onboarding writer`.

Suggested documentation commit message `Record onboarding write permission reconciliation`.
