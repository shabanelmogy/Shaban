# Subscription Portal Theme and Refresh Reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Theme and refresh](SUBSCRIPTION_PORTAL_REFRESH_THEME_CONTRACT_FREEZE.md) |

- Removed the authenticated shell color overrides and restored the shared portal palette for both display modes. The existing sidebar and content layout remain the shared owners.
- The original memory-only session disappeared during bootstrapping after refresh. The session owner now restores the opaque token, original expiry and recognized display grants from the current tab's sessionStorage, and removes them on sign-out, expiry or a matching 401. The existing pending-write and safe return behavior remains in place. The new behavior applies after a sign-in made with this build.
- The previous local SubscriptionAPI binary did not contain the overview plan distribution type. The current binary does, and the rebuilt API started on local port 7142. The selected LocalDB database contained zero companies, subscriptions and quotes, and two plans. The overview now includes an actionable zero-data state beside the real counts.
- The owner identified hosted data as experimental. Read-only checks on the configured hosted Security and ERP databases found none of the five SubscriptionAPI tables checked. No hosted SubscriptionAPI connection is configured. No database was mutated during this repair.

| Verification | Result |
| --- | --- |
| Portal Angular | Production build passed. The scoped session, operator-entry and registration routes run passed 38 tests in three files. Seven changed TypeScript and template files passed ESLint. |
| SubscriptionAPI | Current local build finished with zero warnings or errors. The focused PortalOperationsOverviewTests case passed. The rebuilt process listened on port 7142. |
| Scope | Inspected scoped portal files directly because the standalone portal has no Git root. No API shape, authorization, schema, mapping, financial calculation or query count change. Browser and hosted SubscriptionAPI acceptance remain pending. |

Suggested portal change message: `Restore portal colors and retain the operator session across refresh`. Suggested documentation commit: `Record portal refresh and dashboard recovery`.
