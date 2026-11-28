# Sigma Legacy Administration Access Contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | CustomerMVC administrator login and SubscriptionAPI legacy HTTP boundaries |

| Decision | Contract and evidence |
|---|---|
| Legacy administrator identity | CustomerMVC currently mints a full administrator cookie from a shared local username and password, with built-in fallback credentials. Replace that login with Security's approved platform administrator identity. Legacy MVC exposes generic management beyond the portal's restricted role workspaces, so require the explicit Administrator grant. A combination of restricted roles does not grant legacy administration. |
| Session validation | The MVC cookie expires with its Security session. Revalidate the administrator grant using the existing HTTPS internal credential and versioned validator. Replace the prior cookie name to invalidate credentials minted by the old login. Public MVC pages remain independent of admin authentication. |
| API boundary | Require the existing service credential on generic legacy resources. The published plans, comparison and public quote submission actions remain explicitly public. MVC preserves its public trial request form by submitting it over the protected server-to-server path. |
| Persistence and runtime | No schema changes. CustomerMVC needs the HTTPS Security address configured as PlatformIdentity:BaseUrl and the existing PlatformIntegration service key. Security and MVC must run matched builds. |
